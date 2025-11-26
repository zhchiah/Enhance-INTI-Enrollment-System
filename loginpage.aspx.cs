using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Login : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            Session.Clear();
        }
    }

    protected void btnLogin_Click(object sender, EventArgs e)
    {
        string connectionString = "Data Source=NITRO-V\\SQLEXPRESS03;Initial Catalog=student_enrollment_system;Integrated Security=True;Encrypt=False;TrustServerCertificate=True";
        if (string.IsNullOrEmpty(txtEmail.Text) || string.IsNullOrEmpty(txtPassword.Text))
        {
            lblMessage.Text = "Please enter both email and password.";
            return;
        }
        using (SqlConnection con = new SqlConnection(connectionString))
        {
            con.Open();
            // Check if the user is a student
            string query = "SELECT student_id FROM dbo.student WHERE student_email = @Email AND student_password = @Password";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
            cmd.Parameters.AddWithValue("@Password", txtPassword.Text.Trim());

            SqlDataReader reader = cmd.ExecuteReader();
            if (reader.Read())
            {
                Session["StudentID"] = reader["student_id"].ToString();
                reader.Close(); 
                Response.Redirect("MainPage.aspx");
                return;
            }
            reader.Close(); 
            // Check if the user is a lecturer
            string lecturerQuery = "SELECT lecturer_id FROM dbo.lecturer WHERE lecturer_email = @Email AND lecturer_password = @Password";
            SqlCommand lecturerCmd = new SqlCommand(lecturerQuery, con);
            lecturerCmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
            lecturerCmd.Parameters.AddWithValue("@Password", txtPassword.Text.Trim());

            SqlDataReader lecturerReader = lecturerCmd.ExecuteReader();
            if (lecturerReader.Read())
            {
                Session["UserRole"] = "Lecturer";
                Session["LecturerID"] = lecturerReader["lecturer_id"].ToString(); 
                lecturerReader.Close(); 
                Response.Redirect("LecturerQRGenerate.aspx"); 
                return;
            }
            lecturerReader.Close(); 
            // Check if the user is an admin
            string adminQuery = "SELECT admin_id FROM dbo.admin WHERE admin_email = @Email AND admin_password = @Password";
            SqlCommand adminCmd = new SqlCommand(adminQuery, con);
            adminCmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
            adminCmd.Parameters.AddWithValue("@Password", txtPassword.Text.Trim());

            SqlDataReader adminReader = adminCmd.ExecuteReader();
            if (adminReader.Read())
            {
                Session["UserRole"] = "Admin";
                Session["UserID"] = adminReader["admin_id"].ToString();
                adminReader.Close(); 
                Response.Redirect("adminpage.aspx");
                return;
            }
            adminReader.Close(); 
            lblMessage.Text = "Invalid email or password. Please try again.";
        }
    }

    protected void btnChangePassword_Click(object sender, EventArgs e)
    {
        Response.Redirect("changepasswordpage.aspx");
    }

}