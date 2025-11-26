using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class StudentAttendance : Page
{
    private string connectionString = "Data Source=NITRO-V\\SQLEXPRESS03;Initial Catalog=student_enrollment_system;Integrated Security=True;Encrypt=False;TrustServerCertificate=True";

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadStudentInformation();
            LoadTodaysCourses(); 
        }
    }
    private void LoadTodaysCourses()
    {
        int studentId = Convert.ToInt32(Session["StudentID"]);
        string dayOfWeek = DateTime.Now.DayOfWeek.ToString();

        using (SqlConnection conn = new SqlConnection("Data Source=NITRO-V\\SQLEXPRESS03;Initial Catalog=student_enrollment_system;Integrated Security=True;Encrypt=False;TrustServerCertificate=True"))
        {
            string query = @"
                SELECT 
                    c.course_id,
                    c.course_name,
                    c.course_start,
                    c.course_end,
                    CASE 
                        WHEN a.attendance_id IS NOT NULL THEN 'Completed'
                        ELSE 'Absence'
                    END as attendance_status
                FROM course c
                INNER JOIN enroll e ON c.course_id = e.course_id  -- Changed from student_enrollment to enroll
                LEFT JOIN attendance a ON c.course_id = a.course_id 
                    AND a.student_id = e.student_id
                    AND CAST(a.attendance_date AS DATE) = CAST(GETDATE() AS DATE)
                WHERE e.student_id = @StudentId
                AND c.course_day = @DayOfWeek
                ORDER BY c.course_start";

            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@StudentId", studentId);
                cmd.Parameters.AddWithValue("@DayOfWeek", dayOfWeek);

                DataTable dt = new DataTable();
                try
                {
                    conn.Open();
                    dt.Load(cmd.ExecuteReader());
                    gvTodayCourses.DataSource = dt;
                    gvTodayCourses.DataBind();

                    if (dt.Rows.Count == 0)
                    {
                        lblTodayStatus.Text = "No courses scheduled for today.";
                        lblTodayStatus.CssClass = "text-info";
                    }
                    else
                    {
                        int completedCourses = dt.Select("attendance_status = 'Completed'").Length;
                        lblTodayStatus.Text = $"Today's Attendance: {completedCourses}/{dt.Rows.Count} courses completed";
                        lblTodayStatus.CssClass = completedCourses == dt.Rows.Count ? "text-success" : "text-warning";
                    }
                }
                catch (Exception ex)
                {
                    lblTodayStatus.Text = "Error loading today's courses: " + ex.Message;
                    lblTodayStatus.CssClass = "text-danger";
                }
            }
        }
    }
    protected void btnProcessQR_Click(object sender, EventArgs e)
    {
        if (!string.IsNullOrEmpty(hdnQRData.Value))
        {
            ProcessAttendance();
        }
    }

    private void ProcessAttendance()
    {
        string qrData = hdnQRData.Value;
        string[] parts = qrData.Split('_');

        if (parts.Length != 3 || !int.TryParse(parts[1], out int courseId))
        {
            lblStatus.Text = "Invalid QR Code";
            return;
        }

        int studentId = Convert.ToInt32(Session["StudentID"]);
        DateTime scanTime = DateTime.Now;

        // Check if attendance is already recorded for today
        if (IsAttendanceAlreadyRecorded(studentId, courseId))
        {
            lblStatus.Text = "Attendance already recorded for today.";
            return;
        }

        using (SqlConnection conn = new SqlConnection(connectionString))
        {
            string query = @"INSERT INTO attendance (student_id, course_id, attendance_date) 
                         VALUES (@StudentId, @CourseId, @AttendanceDate)";

            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@StudentId", studentId);
                cmd.Parameters.AddWithValue("@CourseId", courseId);
                cmd.Parameters.AddWithValue("@AttendanceDate", scanTime);

                try
                {
                    conn.Open();
                    cmd.ExecuteNonQuery();
                    lblStatus.Text = "Attendance recorded successfully!";
                    LoadTodaysCourses(); 
                }
                catch (Exception ex)
                {
                    lblStatus.Text = "Error recording attendance: " + ex.Message;
                }
            }
        }
    }

    private void LoadStudentInformation()
    {
        int studentId = Convert.ToInt32(Session["StudentID"]);

        using (SqlConnection con = new SqlConnection("Data Source=NITRO-V\\SQLEXPRESS03;Initial Catalog=student_enrollment_system;Integrated Security=True;Encrypt=False;TrustServerCertificate=True"))
        {
            string query = @"
                SELECT 
                    student_id,
                    student_name,
                    student_matriculation,
                    student_session,
                    student_modestudy,
                    student_year,
                    student_school,
                    student_level,
                    student_program,
                    student_major,
                    student_semester
                FROM dbo.student
                WHERE student_id = @StudentID";

            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@StudentID", studentId);

            try
            {
                con.Open();
                using (SqlDataReader reader = cmd.ExecuteReader())
                {
                    if (reader.Read())
                    {
                        lblMatricNo.Text = reader["student_matriculation"].ToString();
                        lblStudentEmail.Text = reader["student_matriculation"].ToString();
                        lblStudentName.Text = reader["student_name"].ToString();
                        lblStudentName2.Text = reader["student_name"].ToString(); 
                        lblSession.Text = reader["student_session"].ToString();
                        lblModeStudy.Text = reader["student_modestudy"].ToString();
                        lblYear.Text = reader["student_year"].ToString();
                        lblSchool.Text = reader["student_school"].ToString();
                        lblLevel.Text = reader["student_level"].ToString();
                        lblProgram.Text = reader["student_program"].ToString();
                        lblMajor.Text = reader["student_major"].ToString();
                        lblSemester.Text = reader["student_semester"].ToString();
                    }
                }
            }
            catch (Exception ex)
            {
                Response.Write("Error: " + ex.Message);
            }
        }
    }
    private bool IsAttendanceAlreadyRecorded(int studentId, int courseId)
    {
        using (SqlConnection conn = new SqlConnection("Data Source=NITRO-V\\SQLEXPRESS03;Initial Catalog=student_enrollment_system;Integrated Security=True;Encrypt=False;TrustServerCertificate=True"))
        {
            string query = @"SELECT COUNT(*) FROM attendance 
                           WHERE student_id = @StudentId 
                           AND course_id = @CourseId 
                           AND CAST(attendance_date AS DATE) = CAST(GETDATE() AS DATE)";

            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@StudentId", studentId);
                cmd.Parameters.AddWithValue("@CourseId", courseId);

                try
                {
                    conn.Open();
                    int count = (int)cmd.ExecuteScalar();
                    return count > 0;
                }
                catch (Exception ex)
                {
                    lblStatus.Text = "Error checking attendance: " + ex.Message;
                    return false;
                }
            }
        }
    }

}