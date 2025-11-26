using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class resetpassword : System.Web.UI.Page
{

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            string token = Request.QueryString["token"];
            if (string.IsNullOrEmpty(token) || !IsTokenValid(token))
            {
                lblMessage.Text = "Invalid or expired token.";
                txtNewPassword.Enabled = false;
                txtConfirmPassword.Enabled = false;
                btnSubmit.Enabled = false;
            }
        }
    }
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        string newPassword = txtNewPassword.Text;
        string confirmPassword = txtConfirmPassword.Text;

        if (newPassword == confirmPassword)
        {
            if (IsPasswordFormatValid(newPassword))
            {
                string token = Request.QueryString["token"];
                int studentId = GetStudentIdByToken(token);

                if (studentId != -1)
                {
                    UpdatePassword(studentId, newPassword);
                    lblMessage.ForeColor = System.Drawing.Color.Green;
                    lblMessage.Text = "Password reset successfully!";
                }
                else
                {
                    lblMessage.Text = "Failed to reset password.";
                }
            }
            else
            {
                lblMessage.Text = "New password does not meet the required format.";
            }
        }
        else
        {
            lblMessage.Text = "Passwords do not match.";
        }
    }

    private bool IsPasswordFormatValid(string password)
    {
        // Regex for validating the new password format
        string pattern = @"^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[\W_]).{8,}$";
        return System.Text.RegularExpressions.Regex.IsMatch(password, pattern);
    }


    private bool IsTokenValid(string token)
    {
        string connectionString = ConfigurationManager.ConnectionStrings["student_enrollment_system"].ConnectionString;

        using (SqlConnection con = new SqlConnection("Data Source=NITRO-V\\SQLEXPRESS03;Initial Catalog=student_enrollment_system;Integrated Security=True;Encrypt=False;TrustServerCertificate=True"))
        {
            string query = "SELECT token_expiry FROM student WHERE reset_token = @token";
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@token", token);
                con.Open();
                object expiry = cmd.ExecuteScalar();
                if (expiry != null && Convert.ToDateTime(expiry) > DateTime.Now)
                {
                    return true;
                }
            }
        }
        return false;
    }

    private int GetStudentIdByToken(string token)
    {
        int studentId = -1;
        string connectionString = ConfigurationManager.ConnectionStrings["student_enrollment_system"].ConnectionString;

        using (SqlConnection con = new SqlConnection("Data Source=NITRO-V\\SQLEXPRESS03;Initial Catalog=student_enrollment_system;Integrated Security=True;Encrypt=False;TrustServerCertificate=True"))
        {
            string query = "SELECT student_id FROM student WHERE reset_token = @token";
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@token", token);
                con.Open();
                object result = cmd.ExecuteScalar();
                if (result != null)
                {
                    studentId = Convert.ToInt32(result);
                }
            }
        }
        return studentId;
    }

    private void UpdatePassword(int studentId, string newPassword)
    {
        string connectionString = ConfigurationManager.ConnectionStrings["student_enrollment_system"].ConnectionString;

        using (SqlConnection con = new SqlConnection("Data Source=NITRO-V\\SQLEXPRESS03;Initial Catalog=student_enrollment_system;Integrated Security=True;Encrypt=False;TrustServerCertificate=True"))
        {
            string query = "UPDATE student SET student_password = @password, reset_token = NULL, token_expiry = NULL WHERE student_id = @student_id";
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@password", newPassword); 
                cmd.Parameters.AddWithValue("@student_id", studentId);
                con.Open();
                cmd.ExecuteNonQuery();
            }
        }
    }

}