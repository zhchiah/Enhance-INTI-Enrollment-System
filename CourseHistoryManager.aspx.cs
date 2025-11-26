using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class CourseHistoryManager : System.Web.UI.Page
{
    private string _connectionString = "Data Source=NITRO-V\\SQLEXPRESS03;Initial Catalog=student_enrollment_system;Integrated Security=True;Encrypt=False;TrustServerCertificate=True";

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadCourseHistory();
            LoadStudentInformation();
        }
    }

    protected void btnFilter_Click(object sender, EventArgs e)
    {
        DateTime? startDate = null;
        DateTime? endDate = null;

        if (DateTime.TryParse(txtStartDate.Text, out DateTime parsedStartDate))
        {
            startDate = parsedStartDate;
        }

        if (DateTime.TryParse(txtEndDate.Text, out DateTime parsedEndDate))
        {
            endDate = parsedEndDate;
        }

        if (startDate.HasValue)
        {
            LoadCourseHistory(startDate, endDate);
        }
        else
        {
            Response.Write("Please select a start date.");
            rptrCourseHistory.DataSource = null;
            rptrCourseHistory.DataBind(); // Clear existing data
        }
    }



    private void LoadCourseHistory(DateTime? startDate = null, DateTime? endDate = null)
    {
        int studentId = Convert.ToInt32(Session["StudentID"]); 
        DataTable courseHistory = GetCourseHistory(studentId, startDate, endDate);
        rptrCourseHistory.DataSource = courseHistory;
        rptrCourseHistory.DataBind();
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

    private DataTable GetCourseHistory(int studentId, DateTime? startDate = null, DateTime? endDate = null)
    {
        DataTable dt = new DataTable();
        using (SqlConnection con = new SqlConnection("Data Source=NITRO-V\\SQLEXPRESS03;Initial Catalog=student_enrollment_system;Integrated Security=True;Encrypt=False;TrustServerCertificate=True"))
        {
            string query = @"
        SELECT c.course_name, h.action_type, h.action_date 
        FROM history h
        INNER JOIN course c ON h.course_id = c.course_id
        WHERE h.student_id = @student_id";

            // If start date is selected, filter by start date (hide history before this date)
            if (startDate.HasValue)
            {
                query += " AND h.action_date >= @startDate"; // Show history after the selected start date
            }

            // Optionally, you can also filter by end date if needed
            if (endDate.HasValue)
            {
                query += " AND h.action_date <= @endDate"; // Filter by end date if provided
            }

            query += " ORDER BY h.action_date DESC";

            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@student_id", studentId);

                // Add parameters for the date range if available
                if (startDate.HasValue)
                {
                    cmd.Parameters.AddWithValue("@startDate", startDate.Value);
                }

                if (endDate.HasValue)
                {
                    cmd.Parameters.AddWithValue("@endDate", endDate.Value);
                }

                con.Open();
                SqlDataReader reader = cmd.ExecuteReader();
                dt.Load(reader);
            }
        }
        return dt;
    }

}