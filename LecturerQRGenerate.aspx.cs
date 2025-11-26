using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Drawing;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Microsoft.AspNet.Identity;
using QRCoder;

public partial class LecturerQRGenerate : Page
{
    private string connectionString = "Data Source=NITRO-V\\SQLEXPRESS03;Initial Catalog=student_enrollment_system;Integrated Security=True;Encrypt=False;TrustServerCertificate=True";

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadCourses();
            // Set the minimum date to today
            txtClassDate.Attributes["min"] = DateTime.Now.ToString("yyyy-MM-dd");
        }
    }

    private void LoadCourses()
    {
        int lecturerId = GetCurrentLecturerId();
        if (lecturerId == 0)
        {
            lblMessage.Text = "Lecturer ID is not available. Please log in again.";
            lblMessage.Visible = true;
            return;
        }

        using (SqlConnection conn = new SqlConnection(connectionString))
        {
            string query = @"
                SELECT c.course_id, c.course_name, c.course_day
                FROM course c
                INNER JOIN lecturer l ON c.course_id = l.course_id
                WHERE l.lecturer_id = @lecturerId";

            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@lecturerId", lecturerId);
                conn.Open();
                SqlDataReader reader = cmd.ExecuteReader();

                ddlCourses.DataSource = reader;
                ddlCourses.DataTextField = "course_name";
                ddlCourses.DataValueField = "course_id";
                ddlCourses.DataBind();
            }
        }
    }
    private string GetClassTime(string courseId)
    {
        using (SqlConnection conn = new SqlConnection(connectionString))
        {
            string query = "SELECT course_start FROM course WHERE course_id = @courseId";
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@courseId", courseId);
                conn.Open();
                object result = cmd.ExecuteScalar();
                if (result != null && result != DBNull.Value)
                {
                    try
                    {
                        TimeSpan startTime = ConvertTo24HourFormat(result.ToString());
                        return startTime.ToString(@"HH\:mm");
                    }
                    catch (FormatException)
                    {
                        return "00:00"; // Default time if parsing fails
                    }
                }
                return "00:00";
            }
        }
    }

    private TimeSpan ConvertTo24HourFormat(string timeString)
    {
        timeString = timeString.Trim().ToLower();
        string hourStr = timeString.Replace("am", "").Replace("pm", "");
        bool isPM = timeString.Contains("pm");

        if (int.TryParse(hourStr, out int hour))
        {
            if (isPM && hour != 12)
            {
                hour += 12;
            }
            else if (!isPM && hour == 12)
            {
                hour = 0;
            }

            return new TimeSpan(hour, 0, 0);
        }

        throw new FormatException($"Could not parse time string: {timeString}");
    }
    private bool IsClassScheduledForDate(string courseId, DateTime selectedDate)
    {
        using (SqlConnection conn = new SqlConnection(connectionString))
        {
            string query = "SELECT course_day FROM course WHERE course_id = @courseId";

            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@courseId", courseId);
                conn.Open();
                string scheduleDay = cmd.ExecuteScalar()?.ToString();

                if (string.IsNullOrEmpty(scheduleDay))
                {
                    ShowPopup("Course schedule not found.");
                    return false;
                }

                string selectedDayOfWeek = selectedDate.DayOfWeek.ToString();

                // Check if the selected date matches the scheduled day
                if (!string.Equals(scheduleDay, selectedDayOfWeek, StringComparison.OrdinalIgnoreCase))
                {
                    ShowPopup($"This course is scheduled for {scheduleDay}s only.");
                    return false;
                }

                // Check if the selected date is not in the past
                if (selectedDate.Date < DateTime.Now.Date)
                {
                    ShowPopup("Cannot generate QR code for past dates.");
                    return false;
                }

                return true;
            }
        }
    }


    protected void btnGenerateQR_Click(object sender, EventArgs e)
    {
        string courseId = ddlCourses.SelectedValue;

        // Validate date selection
        if (string.IsNullOrEmpty(txtClassDate.Text))
        {
            ShowPopup("Please select a date.");
            imgQRCode.Visible = false;
            return;
        }

        DateTime selectedDate;
        if (!DateTime.TryParse(txtClassDate.Text, out selectedDate))
        {
            ShowPopup("Invalid date format.");
            imgQRCode.Visible = false;
            return;
        }

        if (!IsClassScheduledForDate(courseId, selectedDate))
        {
            imgQRCode.Visible = false;
            return;
        }

        // Create QR code data with lecturer ID, course ID, and selected date
        string lecturerId = GetCurrentLecturerId().ToString();
        string dateString = selectedDate.ToString("yyyyMMdd");
        string qrData = $"{lecturerId}_{courseId}_{dateString}";

        QRCodeGenerator qrGenerator = new QRCodeGenerator();
        QRCodeData qrCodeData = qrGenerator.CreateQrCode(qrData, QRCodeGenerator.ECCLevel.Q);
        QRCode qrCode = new QRCode(qrCodeData);

        using (Bitmap bitmap = qrCode.GetGraphic(20))
        using (MemoryStream ms = new MemoryStream())
        {
            bitmap.Save(ms, System.Drawing.Imaging.ImageFormat.Png);
            byte[] byteImage = ms.ToArray();
            imgQRCode.ImageUrl = "data:image/png;base64," + Convert.ToBase64String(byteImage);
            imgQRCode.Visible = true;
            ShowPopup($"QR code generated successfully for class on {selectedDate.ToShortDateString()}");
        }
    }

    private void ShowPopup(string message)
    {
        string script = $"alert('{message.Replace("'", "\\'")}');";
        ClientScript.RegisterStartupScript(this.GetType(), "PopupMessage", script, true);
    }


    protected void ProcessScannedQR(string qrData)
    {
        string[] parts = qrData.Split('_');
        if (parts.Length != 3)
        {
            lblMessage.Text = "Invalid QR code format.";
            lblMessage.Visible = true;
            return;
        }

        string lecturerId = parts[0];
        string courseId = parts[1];
        string date = parts[2];

        int studentId = GetCurrentStudentId();
        if (studentId == 0 || !IsValidStudentId(studentId))
        {
            lblMessage.Text = "Invalid student ID. Attendance not recorded.";
            lblMessage.Visible = true;
            return;
        }

        using (SqlConnection conn = new SqlConnection(connectionString))
        {
            string query = @"
            INSERT INTO attendance (student_id, course_id, date, lecturer_id)
            VALUES (@studentId, @courseId, @date, @lecturerId)";
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@studentId", studentId);
                cmd.Parameters.AddWithValue("@courseId", courseId);
                cmd.Parameters.AddWithValue("@date", DateTime.ParseExact(date, "yyyyMMdd", null));
                cmd.Parameters.AddWithValue("@lecturerId", lecturerId);
                conn.Open();
                cmd.ExecuteNonQuery();
            }
        }

        lblMessage.Text = "Attendance recorded successfully.";
        lblMessage.Visible = true;
    }

    private int GetCurrentStudentId()
    {
        if (Session["StudentID"] != null && int.TryParse(Session["StudentID"].ToString(), out int studentId))
        {
            return studentId; // Valid student_id
        }

        // Log or show an error message if the student_id is missing or invalid
        lblMessage.Text = "Student ID not found or invalid. Please log in again.";
        return 0; // Return 0 to indicate an error
    }
    private bool IsValidStudentId(int studentId)
    {
        using (SqlConnection conn = new SqlConnection(connectionString))
        {
            string query = "SELECT COUNT(*) FROM student WHERE student_id = @studentId";
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@studentId", studentId);
                conn.Open();
                int count = (int)cmd.ExecuteScalar();
                return count > 0; // Return true if student_id exists
            }
        }
    }

    private int GetCurrentLecturerId()
    {
        if (Session["LecturerID"] != null)
        {
            if (int.TryParse(Session["LecturerID"].ToString(), out int lecturerId))
            {
                return lecturerId;
            }
            else
            {
                lblMessage.Text = "Lecturer ID in session is not a valid integer.";
                return 0;
            }
        }
        else
        {
            lblMessage.Text = "Lecturer ID not found in session.";
            return 0;
        }
    }
}