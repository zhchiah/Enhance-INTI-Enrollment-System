using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using WebGrease.Activities;

public partial class LecturerStudent : System.Web.UI.Page
{
    private readonly string connectionString = @"Data Source=NITRO-V\SQLEXPRESS03;Initial Catalog=student_enrollment_system;Integrated Security=True;Encrypt=False;TrustServerCertificate=True";

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Session["LecturerId"] != null)
            {
                int lecturerId = Convert.ToInt32(Session["LecturerId"]);
                LoadLecturerCourses(lecturerId);
            }
            else
            {
                ShowMessage("Session Expired", "Please login again.", "error");
                Response.Redirect("loginpage.aspx");
            }
        }
    }

    private void LoadLecturerCourses(int lecturerId)
    {
        string query = @"
            SELECT course_id, course_name 
            FROM dbo.course 
            WHERE lecturer_id = @LecturerId";

        using (SqlConnection conn = new SqlConnection(connectionString))
        {
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                try
                {
                    cmd.Parameters.AddWithValue("@LecturerId", lecturerId);
                    conn.Open();

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        ddlCourse.DataSource = reader;
                        ddlCourse.DataTextField = "course_name";
                        ddlCourse.DataValueField = "course_id";
                        ddlCourse.DataBind();
                    }

                    ddlCourse.Items.Insert(0, new ListItem("--Select Course--", ""));
                }
                catch (Exception ex)
                {
                    ShowMessage("Error", "Unable to load courses. Please try again later.", "error");
                }
            }
        }
    }

    protected void btnFilter_Click(object sender, EventArgs e)
    {
        if (string.IsNullOrEmpty(ddlCourse.SelectedValue))
        {
            ShowMessage("Validation Error", "Please select a course.", "warning");
            return;
        }

        if (string.IsNullOrEmpty(txtDate.Text))
        {
            ShowMessage("Validation Error", "Please select a date.", "warning");
            return;
        }

        int courseId = Convert.ToInt32(ddlCourse.SelectedValue);
        DateTime selectedDate = Convert.ToDateTime(txtDate.Text);
        LoadAttendanceData(courseId, selectedDate);
    }

    private void LoadAttendanceData(int courseId, DateTime selectedDate)
    {
        string query = @"
            SELECT DISTINCT 
                a.student_id AS StudentId,
                a.attendance_date AS AttendanceDate,
                c.course_name AS CourseName,
                CASE 
                    WHEN a.attendance_id IS NOT NULL THEN 'Completed'
                    ELSE 'Absent'
                END AS AttendanceStatus
            FROM dbo.attendance a
            INNER JOIN dbo.course c ON a.course_id = c.course_id
            WHERE a.course_id = @CourseId 
            AND CONVERT(date, a.attendance_date) = @AttendanceDate
            ORDER BY a.student_id";

        using (SqlConnection conn = new SqlConnection(connectionString))
        {
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                try
                {
                    cmd.Parameters.AddWithValue("@CourseId", courseId);
                    cmd.Parameters.AddWithValue("@AttendanceDate", selectedDate.Date);

                    DataTable dt = new DataTable();
                    conn.Open();
                    using (SqlDataAdapter adapter = new SqlDataAdapter(cmd))
                    {
                        adapter.Fill(dt);
                    }

                    if (dt.Rows.Count == 0)
                    {
                        ShowMessage("No Records", "No attendance records found for the selected date and course.", "info");
                    }

                    gvAttendance.DataSource = dt;
                    gvAttendance.DataBind();
                }
                catch (Exception ex)
                {
                    ShowMessage("Error", "Unable to load attendance data. Please try again later.", "error");
                }
            }
        }
    }

    private void ShowMessage(string title, string message, string type)
    {
        ScriptManager.RegisterStartupScript(this, GetType(), "ShowMessage",
            $"showMessage('{title}', '{message}', '{type}');", true);
    }
}