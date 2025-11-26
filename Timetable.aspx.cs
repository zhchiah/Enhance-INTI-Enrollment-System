using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Newtonsoft.Json;
using System.Text;

public partial class Timetable : System.Web.UI.Page
{
    private DataTable enrolledCourses;
    private string connectionString = "Data Source=NITRO-V\\SQLEXPRESS03;Initial Catalog=student_enrollment_system;Integrated Security=True;Encrypt=False;TrustServerCertificate=True";

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Session["StudentID"] != null)
            {
                LoadStudentInformation();
                LoadEnrolledCourses();
                GenerateTimeSlots();
            }
            else
            {
                Response.Redirect("loginpage.aspx");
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
    private void LoadEnrolledCourses()
    {
        int studentId = Convert.ToInt32(Session["StudentID"]);

        using (SqlConnection con = new SqlConnection(connectionString))
        {
            string query = @"
            SELECT 
                c.course_id,
                c.course_name,
                c.course_section,
                c.course_credithours,
                l.lecturer_name,
                c.course_start,
                c.course_end,
                c.course_day
            FROM dbo.enroll e
            JOIN dbo.course c ON e.course_id = c.course_id
            LEFT JOIN dbo.lecturer l ON c.lecturer_id = l.lecturer_id
            WHERE e.student_id = @StudentID";

            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@StudentID", studentId);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            enrolledCourses = new DataTable();
            da.Fill(enrolledCourses);

            gvTimetable.DataSource = enrolledCourses;
            gvTimetable.DataBind();
        }
    }

    private void GenerateTimeSlots()
    {
        List<string> timeSlots = new List<string>();
        DateTime startTime = DateTime.Parse("08:00");
        DateTime endTime = DateTime.Parse("22:00");

        while (startTime <= endTime)
        {
            timeSlots.Add(startTime.ToString("HH:mm"));
            startTime = startTime.AddHours(1);
        }

        TimeTableRepeater.DataSource = timeSlots;
        TimeTableRepeater.DataBind();
    }

    protected string GetCourseForTimeSlot(string timeSlot, string day)
    {
        if (enrolledCourses == null) return "";

        DateTime slotTime = DateTime.Parse(timeSlot);
        StringBuilder courseHtml = new StringBuilder();

        foreach (DataRow course in enrolledCourses.Rows)
        {
            string courseDayValue = course["course_day"].ToString();
            string[] courseDays = courseDayValue.Split(new char[] { ',' }, StringSplitOptions.RemoveEmptyEntries)
                                              .Select(d => d.Trim())
                                              .ToArray();

            DateTime courseStart = DateTime.Parse(course["course_start"].ToString());
            DateTime courseEnd = DateTime.Parse(course["course_end"].ToString());

            foreach (string courseDay in courseDays)
            {
                if (courseDay.Equals(day, StringComparison.OrdinalIgnoreCase) &&
                    slotTime.TimeOfDay >= courseStart.TimeOfDay &&
                    slotTime.TimeOfDay < courseEnd.TimeOfDay)
                {
                    string css = GetCourseColorClass(course["course_id"].ToString());
                    string lecturerName = course["lecturer_name"]?.ToString() ?? "TBA";
                    string creditHours = course["course_credithours"].ToString();

                    courseHtml.Append($@"
                        <div class='course-cell {css}'>
                            <div style='font-weight: bold;'>{course["course_name"]}</div>
                            <div style='font-size: 0.9em;'>{course["course_section"]}</div>
                            <div style='font-size: 0.8em;'>{lecturerName}</div>
                            <div style='font-size: 0.8em; color: #666;'>{creditHours} Credit Hours</div>
                        </div>");
                }
            }
        }

        return courseHtml.ToString();
    }
    private string GetCourseColorClass(string courseId)
    {
        int hashCode = courseId.GetHashCode();
        string[] colorClasses = new string[] {
            "course-blue", "course-green", "course-purple",
            "course-orange", "course-red", "course-teal"
        };
        int index = Math.Abs(hashCode) % colorClasses.Length;
        return colorClasses[index];
    }
    protected string GetTimeTableStyles()
    {
        return @"
            <style>
                .course-cell {
                    margin: 2px;
                    padding: 5px;
                    border-radius: 4px;
                    font-size: 0.9em;
                }
                .course-blue { background-color: #e6f3ff; }
                .course-green { background-color: #e6ffe6; }
                .course-purple { background-color: #f3e6ff; }
                .course-orange { background-color: #fff3e6; }
                .course-red { background-color: #ffe6e6; }
                .course-teal { background-color: #e6fff7; }
            </style>";
    }
}