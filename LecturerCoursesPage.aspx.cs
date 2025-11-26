using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class LecturerCoursesPage : System.Web.UI.Page
{
    private DataTable enrolledCourses;
    private string connectionString = "Data Source=NITRO-V\\SQLEXPRESS03;Initial Catalog=student_enrollment_system;Integrated Security=True;Encrypt=False;TrustServerCertificate=True";

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            // Load courses based on lecturer ID
            LoadLecturerCourses();
        }
    }

    private void LoadLecturerCourses()
    {
        // Retrieve the lecturer_id from the session
        if (Session["LecturerID"] == null)
        {
            Response.Redirect("loginpage.aspx"); // Redirect to login if lecturer_id is not in session
            return;
        }

        int lecturerId = Convert.ToInt32(Session["LecturerID"]);

        using (SqlConnection con = new SqlConnection(connectionString))
        {
            // SQL query to retrieve courses based on lecturer_id
            string query = @"
            SELECT c.course_id, c.course_name, c.course_section, c.course_credithours, 
                   c.course_start, c.course_end, c.course_day
            FROM course c
            INNER JOIN lecturer l ON c.course_id = l.course_id
            WHERE l.lecturer_id = @LecturerId";

            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@LecturerId", lecturerId);
                con.Open();

                SqlDataReader reader = cmd.ExecuteReader();
                if (reader.HasRows)
                {
                    // Load the courses into DataTable
                    enrolledCourses = new DataTable();
                    enrolledCourses.Load(reader);

                    // Bind the DataTable to the GridView
                    gvCourses.DataSource = enrolledCourses;
                    gvCourses.DataBind();

                    // Generate the time slots for the timetable
                    GenerateTimeSlots();
                }
                else
                {
                    gvCourses.EmptyDataText = "No courses found for this lecturer.";
                    gvCourses.DataBind();
                }

                reader.Close();
            }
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

        // Bind the time slots to the repeater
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

            // Split the course_day in case it contains multiple days
            string[] courseDays = courseDayValue.Split(new char[] { ',' }, StringSplitOptions.RemoveEmptyEntries)
                                              .Select(d => d.Trim())
                                              .ToArray();

            DateTime courseStart = DateTime.Parse(course["course_start"].ToString());
            DateTime courseEnd = DateTime.Parse(course["course_end"].ToString());

            // Check if current day is in the course days and time slot matches
            foreach (string courseDay in courseDays)
            {
                if (courseDay.Equals(day, StringComparison.OrdinalIgnoreCase) &&
                    slotTime.TimeOfDay >= courseStart.TimeOfDay &&
                    slotTime.TimeOfDay < courseEnd.TimeOfDay)
                {
                    string css = GetCourseColorClass(course["course_id"].ToString());
                    courseHtml.Append($@"
                    <div class='course-cell {css}' style='background-color: #e6f3ff; padding: 5px; margin: 2px; border-radius: 4px;'>
                        <div style='font-weight: bold;'>{course["course_name"]}</div>
                        <div style='font-size: 0.9em;'>{course["course_id"]}</div>
                    </div>");
                }
            }
        }

        return courseHtml.ToString();
    }


    private string GetCourseColorClass(string courseId)
    {
        // Generate a consistent color class based on course ID
        int hashCode = courseId.GetHashCode();
        string[] colorClasses = new string[] {
            "course-blue", "course-green", "course-purple",
            "course-orange", "course-red", "course-teal"
        };
        int index = Math.Abs(hashCode) % colorClasses.Length;
        return colorClasses[index];
    }

    // Add this to your page's style section or CSS file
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
