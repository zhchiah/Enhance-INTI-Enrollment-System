using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class manageCourses : System.Web.UI.Page
{
    string connectionString = ConfigurationManager.ConnectionStrings["student_enrollment_system"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindCoursesGrid();
        }
    }

    // Method to bind the GridView with course data
    private void BindCoursesGrid()
    {
        try
        {
            using (SqlConnection con = new SqlConnection("Data Source=NITRO-V\\SQLEXPRESS03;Initial Catalog=student_enrollment_system;Integrated Security=True;Encrypt=False;TrustServerCertificate=True"))
            {
                string query = @"SELECT c.course_id, c.course_name, c.course_section, c.course_credithours, 
                                    c.course_price, c.course_start, c.course_end, c.course_day, l.lecturer_name 
                             FROM course c
                             LEFT JOIN lecturer l ON c.lecturer_id = l.lecturer_id";

                using (SqlDataAdapter da = new SqlDataAdapter(query, con))
                {
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    // Add this line for debugging
                    System.Diagnostics.Debug.WriteLine($"Number of rows retrieved: {dt.Rows.Count}");

                    gridCourses.DataSource = dt;
                    gridCourses.DataBind();
                }
            }
        }
        catch (Exception ex)
        {
            // Add logging here
            System.Diagnostics.Debug.WriteLine($"Error in BindCoursesGrid: {ex.Message}");
            throw;
        }
    }

    // Edit an existing course
    protected void gridCourses_RowEditing(object sender, GridViewEditEventArgs e)
    {
        gridCourses.EditIndex = e.NewEditIndex;
        BindCoursesGrid();
    }

    // Update an existing course
    protected void gridCourses_RowUpdating(object sender, GridViewUpdateEventArgs e)
    {
        GridViewRow row = gridCourses.Rows[e.RowIndex];
        int courseId = Convert.ToInt32(gridCourses.DataKeys[e.RowIndex].Value);

        string courseName = (row.FindControl("txtCourseName") as TextBox).Text;
        string courseSection = (row.FindControl("txtCourseSection") as TextBox).Text;
        string courseCreditHours = (row.FindControl("txtCourseCreditHours") as TextBox).Text;
        decimal coursePrice = Convert.ToDecimal((row.FindControl("txtCoursePrice") as TextBox).Text);
        string courseStart = (row.FindControl("txtCourseStart") as TextBox).Text;
        string courseEnd = (row.FindControl("txtCourseEnd") as TextBox).Text;
        string courseDay = (row.FindControl("ddlCourseDay") as DropDownList).SelectedValue;

        using (SqlConnection con = new SqlConnection("Data Source=NITRO-V\\SQLEXPRESS03;Initial Catalog=student_enrollment_system;Integrated Security=True;Encrypt=False;TrustServerCertificate=True"))
        {
            string query = @"UPDATE course SET course_name = @course_name, course_section = @course_section,
                         course_credithours = @course_credithours, course_price = @course_price, 
                         course_start = @course_start, course_end = @course_end, course_day = @course_day
                         WHERE course_id = @course_id";
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@course_id", courseId);
                cmd.Parameters.AddWithValue("@course_name", courseName);
                cmd.Parameters.AddWithValue("@course_section", courseSection);
                cmd.Parameters.AddWithValue("@course_credithours", courseCreditHours);
                cmd.Parameters.AddWithValue("@course_price", coursePrice);
                cmd.Parameters.AddWithValue("@course_start", courseStart);
                cmd.Parameters.AddWithValue("@course_end", courseEnd);
                cmd.Parameters.AddWithValue("@course_day", courseDay);
                con.Open();
                cmd.ExecuteNonQuery();
            }
        }

        gridCourses.EditIndex = -1;
        BindCoursesGrid();
    }


    // Cancel editing
    protected void gridCourses_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
    {
        gridCourses.EditIndex = -1;
        BindCoursesGrid();
    }

}