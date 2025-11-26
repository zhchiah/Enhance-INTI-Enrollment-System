using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class account : Page
{
    private readonly string connectionString = @"Data Source=NITRO-V\SQLEXPRESS03;Initial Catalog=student_enrollment_system;Integrated Security=True;Encrypt=False;TrustServerCertificate=True";

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadStudentBankDetails();
            LoadStudentInformation();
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
    private void LoadStudentBankDetails()
    {
        int studentId = GetStudentId();

        if (studentId == 0)
        {
            Response.Write("Student ID not found. Please log in again.");
            return;
        }

        string connectionString = "Data Source=NITRO-V\\SQLEXPRESS03;Initial Catalog=student_enrollment_system;Integrated Security=True;Encrypt=False;TrustServerCertificate=True";
        string query = "SELECT student_bank_account_number, student_bank_holder_name, student_bank_name FROM student WHERE student_id = @studentId";

        using (SqlConnection connection = new SqlConnection(connectionString))
        {
            SqlCommand command = new SqlCommand(query, connection);
            command.Parameters.AddWithValue("@studentId", studentId);

            try
            {
                connection.Open();
                SqlDataReader reader = command.ExecuteReader();

                if (reader.Read())
                {
                    txtBankAccountNo.Text = reader["student_bank_account_number"].ToString();
                    txtBankHolderName.Text = reader["student_bank_holder_name"].ToString();
                    ddlBankName.Text = reader["student_bank_name"].ToString();
                }

                reader.Close();
            }
            catch (Exception ex)
            {
                Response.Write("Error: " + ex.Message);
            }
        }
    }

    private int GetStudentId()
    {
        return Session["StudentId"] != null && int.TryParse(Session["StudentId"].ToString(), out int studentId) ? studentId : 0;
    }

    protected void btnUpdateBankDetails_Click(object sender, EventArgs e)
    {
        string newBankAccountNo = txtBankAccountNo.Text;
        string newBankHolderName = txtBankHolderName.Text;
        string newBankName = ddlBankName.SelectedValue;
        int studentId = GetStudentId();

        if (studentId == 0)
        {
            ClientScript.RegisterStartupScript(this.GetType(), "popup", "showPopupMessage('Student ID not found. Please log in again.');", true);
            return;
        }

        string filePath = null;
        if (fileUploadDocument.HasFile)
        {
            if (fileUploadDocument.PostedFile.ContentLength > 1024 * 1024)
            {
                ClientScript.RegisterStartupScript(this.GetType(), "popup", "showPopupMessage('Error: File size must be 1MB or less.');", true);
                return;
            }

            string fileExtension = System.IO.Path.GetExtension(fileUploadDocument.FileName).ToLower();
            string[] allowedExtensions = { ".jpeg", ".jpg", ".bmp", ".gif", ".pdf" };

            if (!allowedExtensions.Contains(fileExtension))
            {
                ClientScript.RegisterStartupScript(this.GetType(), "popup", "showPopupMessage('Error: Only .jpeg, .jpg, .bmp, .gif, and .pdf files are allowed.');", true);
                return;
            }

            string fileName = System.IO.Path.GetFileName(fileUploadDocument.PostedFile.FileName);
            filePath = "~/Uploads/" + fileName; 

            string serverPath = Server.MapPath(filePath);
            fileUploadDocument.SaveAs(serverPath);
        }

        string connectionString = "Data Source=NITRO-V\\SQLEXPRESS03;Initial Catalog=student_enrollment_system;Integrated Security=True;Encrypt=False;TrustServerCertificate=True";
        string query = "UPDATE student SET student_bank_account_number = @newBankAccountNo, student_bank_holder_name = @newBankHolderName, student_bank_name = @newBankName, verification_document = @filePath WHERE student_id = @studentId";

        using (SqlConnection connection = new SqlConnection(connectionString))
        {
            SqlCommand command = new SqlCommand(query, connection);
            command.Parameters.AddWithValue("@newBankAccountNo", newBankAccountNo);
            command.Parameters.AddWithValue("@newBankHolderName", newBankHolderName);
            command.Parameters.AddWithValue("@newBankName", newBankName);
            command.Parameters.AddWithValue("@filePath", (object)filePath ?? DBNull.Value);
            command.Parameters.AddWithValue("@studentId", studentId);

            try
            {
                connection.Open();
                command.ExecuteNonQuery();
                ClientScript.RegisterStartupScript(this.GetType(), "popup", "showPopupMessage('Bank details and verification document updated successfully.');", true);
            }
            catch (Exception ex)
            {
                ClientScript.RegisterStartupScript(this.GetType(), "popup", $"showPopupMessage('Error: {ex.Message}');", true);
            }
        }
    }

    protected void btnSave_Click(object sender, EventArgs e)
    {
        btnUpdateBankDetails_Click(sender, e); 
    }

    protected void btnExit_Click(object sender, EventArgs e)
    {
        Response.Redirect("MainPage.aspx"); 
    }

}