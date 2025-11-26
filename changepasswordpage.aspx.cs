using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Net.Mail;
using System.Net;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class changepasswordpage : System.Web.UI.Page
{
    private readonly string connectionString = @"Data Source=NITRO-V\SQLEXPRESS03;Initial Catalog=student_enrollment_system;Integrated Security=True;Encrypt=False;TrustServerCertificate=True";

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Session["StudentID"] != null)
            {
                LoadStudentInformation();
            }
            else
            {
                ShowError("Student ID not found. Please log in again.");
                Response.Redirect("loginpage.aspx"); 
            }
        }
    }
    private void LoadStudentInformation()
    {
        int studentId = Convert.ToInt32(Session["StudentID"]);

        using (SqlConnection con = new SqlConnection(connectionString))
        {
            string query = @"
            SELECT 
                student_id,
                student_name,
                student_matriculation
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
                        lblStudentEmail.Text = reader["student_matriculation"].ToString();
                        lblStudentName.Text = reader["student_name"].ToString();
                    }
                }
            }
            catch (Exception ex)
            {
                ShowError("Error loading student information: " + ex.Message);
            }
        }
    }

    private void ShowError(string message)
    {
        Response.Write($"<div style='color:red'>{message}</div>");
        ScriptManager.RegisterStartupScript(this, GetType(), "alert",
            $"alert('{message.Replace("'", "\\'")}');", true);
    }
    protected void chgpassbtn_Click(object sender, EventArgs e)
    {
        int studentId = GetStudentId(); 
        string resetToken = Guid.NewGuid().ToString(); // Generate unique token
        DateTime expiryTime = DateTime.Now.AddHours(1); // Set token expiry time

        string connectionString = ConfigurationManager.ConnectionStrings["student_enrollment_system"].ConnectionString;

        using (SqlConnection con = new SqlConnection("Data Source=NITRO-V\\SQLEXPRESS03;Initial Catalog=student_enrollment_system;Integrated Security=True;Encrypt=False;TrustServerCertificate=True"))
        {
            string query = "UPDATE student SET reset_token = @token, token_expiry = @expiry WHERE student_id = @student_id";
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@token", resetToken);
                cmd.Parameters.AddWithValue("@expiry", expiryTime);
                cmd.Parameters.AddWithValue("@student_id", studentId);
                con.Open();
                cmd.ExecuteNonQuery();
            }
        }

        string resetLink = $"http://localhost:57611/resetpassword?token={resetToken}";

        // Get student's email
        string studentEmail = GetStudentEmail(studentId); 

        // Send reset link via email
        SendPasswordResetEmail(studentEmail, resetLink);
        ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Please check your email for the password reset request.');", true);

    }

    private void SendPasswordResetEmail(string email, string resetLink)
    {
        string fromEmail = "voonjunhau0212@gmail.com";
        string fromPassword = "zvfz xqqo peya dpuf";
        string subject = "Password Reset Request";
        string body = $"Please reset your password by clicking the following link: {resetLink}";

        MailMessage message = new MailMessage(fromEmail, email, subject, body);
        SmtpClient client = new SmtpClient("smtp.gmail.com", 587);
        client.EnableSsl = true;
        client.Credentials = new NetworkCredential(fromEmail, fromPassword);
        client.Send(message);
    }

    private int GetStudentId()
    {
        return 1;
    }

    private string GetStudentEmail(int studentId)
    {
        return "voonjunhau0212@gmail.com";
    }
}
