using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class adminpage : System.Web.UI.Page
{
    string connectionString = ConfigurationManager.ConnectionStrings["student_enrollment_system"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {

    }

    //ADD COURSE
    protected void btnAddCourse_Click(object sender, EventArgs e)
    {
        int courseId = Convert.ToInt32(txtCourseId.Text);
        string courseName = txtCourseName.Text;
        string courseSection = txtCourseSection.Text; // Course section input
        string courseCreditHours = txtCreditHours.Text; // Treat as string
        decimal coursePrice = Convert.ToDecimal(txtCoursePrice.Text);
        string courseStart = txtCourseStart.Text;
        string courseEnd = txtCourseEnd.Text;
        string courseDay = ddlCourseDay.SelectedValue;

        using (SqlConnection con = new SqlConnection("Data Source=NITRO-V\\SQLEXPRESS03;Initial Catalog=student_enrollment_system;Integrated Security=True;Encrypt=False;TrustServerCertificate=True"))
        {
            string query = @"INSERT INTO course (course_id, course_name, course_section, course_credithours, course_price, course_start, course_end, course_day)
                         VALUES (@course_id, @course_name, @course_section, @course_credithours, @course_price, @course_start, @course_end, @course_day)";
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@course_id", courseId);
                cmd.Parameters.AddWithValue("@course_name", courseName);
                cmd.Parameters.AddWithValue("@course_section", courseSection); // Set course_section
                cmd.Parameters.AddWithValue("@course_credithours", courseCreditHours); // Treat as string
                cmd.Parameters.AddWithValue("@course_price", coursePrice);
                cmd.Parameters.AddWithValue("@course_start", courseStart);
                cmd.Parameters.AddWithValue("@course_end", courseEnd);
                cmd.Parameters.AddWithValue("@course_day", courseDay);
                con.Open();
                cmd.ExecuteNonQuery();
            }
        }

        // Clear input fields
        txtCourseId.Text = "";
        txtCourseName.Text = "";
        txtCourseSection.Text = ""; // Clear section field
        txtCreditHours.Text = ""; // Clear credit hours field
        txtCoursePrice.Text = "";
        txtCourseStart.Text = "";
        txtCourseEnd.Text = "";
        ddlCourseDay.SelectedIndex = 0;
    }

}