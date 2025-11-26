using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class PaymentManualUpload : System.Web.UI.Page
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

        using (SqlConnection con = new SqlConnection("Data Source=NITRO-V\\SQLEXPRESS03;Initial Catalog=student_enrollment_system;Integrated Security=True;Encrypt=False;TrustServerCertificate=True"))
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

    private decimal GetTotalPaymentAmount(int studentId)
    {
        decimal totalPayment = 0;

        using (SqlConnection con = new SqlConnection("Data Source=NITRO-V\\SQLEXPRESS03;Initial Catalog=student_enrollment_system;Integrated Security=True;Encrypt=False;TrustServerCertificate=True"))
        {
            string query = @"
        SELECT SUM(c.course_price) 
        FROM course c 
        JOIN enroll e ON c.course_id = e.course_id 
        WHERE e.student_id = @student_id";

            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@student_id", studentId);
                con.Open();

                object result = cmd.ExecuteScalar();
                if (result != DBNull.Value)
                {
                    totalPayment = Convert.ToDecimal(result);
                }
            }
        }

        return totalPayment;
    }

    protected void btnSubmitPayment_Click(object sender, EventArgs e)
    {
        try
        {
            // Basic validation for fields
            if (string.IsNullOrEmpty(txtAmountPaid.Text) || string.IsNullOrEmpty(txtTransactionDate.Text))
            {
                ShowError("Please fill in all required fields");
                return;
            }
            // Parse and validate Amount Paid
            if (!decimal.TryParse(txtAmountPaid.Text, out decimal amountPaid))
            {
                ShowError("Invalid amount format");
                return;
            }
            // Parse and validate Transaction Date
            if (!DateTime.TryParse(txtTransactionDate.Text, out DateTime transactionDate))
            {
                ShowError("Invalid date format");
                return;
            }
            // Parse and prepare payment values
            int studentId = Convert.ToInt32(Session["StudentID"]);
            string selectedCurrency = ddlCurrency.SelectedValue;
            string referenceNo = txtReferenceNo.Text.Trim();
            string remarks = txtRemarks.Text.Trim();
            string contact = txtContact.Text.Trim();
            string attachment = "";

            // Handle file upload with validation
            if (fileUploadSlip.HasFile)
            {
                string[] allowedExtensions = { ".jpeg", ".jpg", ".bmp", ".gif", ".pdf" };
                string fileExtension = Path.GetExtension(fileUploadSlip.FileName).ToLower();
                int fileSizeInBytes = fileUploadSlip.PostedFile.ContentLength;

                // Validate file extension
                if (!allowedExtensions.Contains(fileExtension))
                {
                    ShowError("Invalid file type. Only jpeg, jpg, bmp, gif, or pdf files are allowed.");
                    return;
                }

                // Validate file size (1MB = 1048576 bytes)
                if (fileSizeInBytes > 1048576)
                {
                    ShowError("File size exceeds the 1MB limit.");
                    return;
                }

                // Save file if valid
                string uploadsFolder = Server.MapPath("~/Uploads/");
                if (!Directory.Exists(uploadsFolder))
                {
                    Directory.CreateDirectory(uploadsFolder);
                }
                string fileName = Path.GetFileName(fileUploadSlip.FileName);
                string filePath = Path.Combine(uploadsFolder, fileName);
                fileUploadSlip.SaveAs(filePath);
                attachment = fileName;
            }

            // Insert payment details into the payment table
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                conn.Open();

                // Get the current total payment for the student
                decimal totalPayment = GetTotalPaymentAmount(studentId);

                // Insert the payment into the payment table
                string query = @"INSERT INTO payment 
            (student_id, payment_amount, payment_date, payment_currency, 
             payment_referenceno, payment_remarks, payment_contact, 
             attachment, remaining_payment) 
            VALUES 
            (@studentId, @paymentAmount, @paymentDate, @paymentCurrency,
             @paymentReferenceNo, @paymentRemarks, @paymentContact,
             @attachment, @remainingPayment)";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@studentId", studentId);
                    cmd.Parameters.AddWithValue("@paymentAmount", amountPaid);
                    cmd.Parameters.AddWithValue("@paymentDate", transactionDate);
                    cmd.Parameters.AddWithValue("@paymentCurrency", selectedCurrency);
                    cmd.Parameters.AddWithValue("@paymentReferenceNo", referenceNo);
                    cmd.Parameters.AddWithValue("@paymentRemarks", remarks ?? string.Empty);
                    cmd.Parameters.AddWithValue("@paymentContact", contact);
                    cmd.Parameters.AddWithValue("@attachment", attachment);
                    cmd.Parameters.AddWithValue("@remainingPayment", totalPayment - amountPaid);

                    int rowsAffected = cmd.ExecuteNonQuery();
                    if (rowsAffected > 0)
                    {
                        InsertPaymentHistory(studentId, transactionDate);
                        ShowSuccess("Payment saved successfully!");
                        Response.Redirect("mainpage.aspx");
                    }
                    else
                    {
                        ShowError("Payment could not be processed.");
                    }
                }
            }
        }
        catch (Exception ex)
        {
            ShowError("An error occurred: " + ex.Message);
        }
    }

    private void InsertPaymentHistory(int studentId, DateTime transactionDate)
    {
        using (SqlConnection conn = new SqlConnection(connectionString))
        {
            conn.Open();

            // Get all course_ids for the student
            string courseQuery = "SELECT course_id FROM enroll WHERE student_id = @studentId";

            using (SqlCommand cmd = new SqlCommand(courseQuery, conn))
            {
                cmd.Parameters.AddWithValue("@studentId", studentId);

                // Execute the reader and ensure it is closed before proceeding
                using (SqlDataReader reader = cmd.ExecuteReader())
                {
                    List<int> courseIds = new List<int>();

                    // Read all course_ids into a list
                    while (reader.Read())
                    {
                        courseIds.Add(Convert.ToInt32(reader["course_id"]));
                    }

                    // Close the reader before proceeding to the insert
                    reader.Close();

                    foreach (var courseId in courseIds)
                    {
                        string historyQuery = @"INSERT INTO history 
                                            (student_id, action_type, course_id, action_date) 
                                            VALUES 
                                            (@studentId, 'Payment', @courseId, @actionDate)";

                        using (SqlCommand historyCmd = new SqlCommand(historyQuery, conn))
                        {
                            historyCmd.Parameters.AddWithValue("@studentId", studentId);
                            historyCmd.Parameters.AddWithValue("@courseId", courseId);
                            historyCmd.Parameters.AddWithValue("@actionDate", transactionDate);
                            historyCmd.ExecuteNonQuery();
                        }
                    }
                }
            }
        }
    }
    private void ShowError(string message)
    {
        Response.Write($"<div style='color:red'>{message}</div>");
        ScriptManager.RegisterStartupScript(this, GetType(), "alert",
            $"alert('{message.Replace("'", "\\'")}');", true);
    }

    private void ShowSuccess(string message)
    {
        Response.Write($"<div style='color:green'>{message}</div>");
        ScriptManager.RegisterStartupScript(this, GetType(), "alert",
            $"alert('{message.Replace("'", "\\'")}');", true);
    }

    private void ClearForm()
    {
        txtTransactionDate.Text = string.Empty;
        txtAmountPaid.Text = string.Empty;
        txtReferenceNo.Text = string.Empty;
        txtRemarks.Text = string.Empty;
        txtContact.Text = string.Empty;
        ddlCurrency.SelectedIndex = 0;
    }
    protected void btnCancel_Click(object sender, EventArgs e)
    {
        Response.Redirect("paymanual.aspx");
    }

}
