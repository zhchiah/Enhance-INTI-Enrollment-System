using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class paymanual : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        LoadStudentInformation();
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
                Response.Write("Error: " + ex.Message);
            }
        }
    }
    protected void btnUploadPayment_Click(object sender, EventArgs e)
    {
        Response.Redirect("PaymentManualUpload.aspx");
    }

    protected void btnCancel_Click(object sender, EventArgs e)
    {
        Response.Redirect("paymentpage.aspx");

    }
}