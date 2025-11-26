using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class MainPage : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["StudentID"] == null)
        {
            Response.Redirect("loginpage.aspx");
        }
        else
        {
            string studentID = Session["StudentID"].ToString();
            LoadStudentInformation(studentID);
        }
    }

    private void LoadStudentInformation(string studentID)
    {
        try
        {
            using (SqlConnection con = new SqlConnection("Data Source=NITRO-V\\SQLEXPRESS03;Initial Catalog=student_enrollment_system;Integrated Security=True;Encrypt=False;TrustServerCertificate=True"))
            {
                string query = "SELECT student_name, student_matriculation, student_program FROM student WHERE student_id = @StudentID";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@StudentID", studentID);

                con.Open();
                SqlDataReader reader = cmd.ExecuteReader();
                if (reader.Read())
                {
                    lblStudentName.Text = "Welcome, " + reader["student_name"].ToString();
                    lblStudentEmail.Text = reader["student_matriculation"].ToString();
                    lblStudentProgram.Text = reader["student_program"].ToString(); 
                }
                else
                {
                    lblStudentName.Text = "Student not found.";
                    lblStudentEmail.Text = string.Empty;
                    lblStudentProgram.Text = string.Empty;
                }
            }
        }
        catch (SqlException ex)
        {
            lblStudentName.Text = "Error: " + ex.Message;
            lblStudentEmail.Text = string.Empty;
            lblStudentProgram.Text = string.Empty;
        }
    }



    protected void btnEnroll_Click(object sender, EventArgs e)
    {
        Response.Redirect("enrollpage.aspx");
    }

    protected void btnAdddrop_Click(object sender, EventArgs e)
    {
        Response.Redirect("adddroppage.aspx");
    }

    protected void btnPayment_Click(object sender, EventArgs e)
    {
        Response.Redirect("paymentpage.aspx");
    }

    protected void btnStatement_Click(object sender, EventArgs e)
    {
        Response.Redirect("Statement.aspx");
    }

    protected void btnTimetable_Click(object sender, EventArgs e)
    {
        Response.Redirect("Timetable.aspx");
    }

    protected void btnLogout_Click(object sender, EventArgs e)
    {
        Response.Redirect("loginpage.aspx");
    }

    protected void btnStudentAttendance_Click(object sender, EventArgs e)
    {
        Response.Redirect("StudentAttendance.aspx");
    }
}
