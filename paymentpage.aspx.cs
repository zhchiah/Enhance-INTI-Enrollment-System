using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.IO;

public partial class Payment : System.Web.UI.Page
{
    private string connectionString = "Data Source=NITRO-V\\SQLEXPRESS03;Initial Catalog=student_enrollment_system;Integrated Security=True;Encrypt=False;TrustServerCertificate=True";

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["StudentID"] == null)
        {
            Response.Redirect("loginpage.aspx");
        }
        else if (!IsPostBack)
        {
            LoadStudentDetails();
            LoadPaymentDetails();
        }
    }

    private void LoadStudentDetails()
    {
        int studentId = Convert.ToInt32(Session["StudentID"]);
        using (SqlConnection con = new SqlConnection(connectionString))
        {
            string query = @"
        SELECT 
            s.student_name,
            s.student_matriculation,
            s.student_program,
            s.student_semester
        FROM student s
        WHERE s.student_id = @student_id";

            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@student_id", studentId);
                con.Open();
                using (SqlDataReader reader = cmd.ExecuteReader())
                {
                    if (reader.Read())
                    {
                        lblStudentName.Text = reader["student_name"].ToString();
                        lblStudentName2.Text = reader["student_name"].ToString();
                        lblMatricNo.Text = reader["student_matriculation"].ToString();
                        lblStudentEmail.Text = reader["student_matriculation"].ToString();
                        lblProgram.Text = reader["student_program"].ToString();
                        lblSemester.Text = reader["student_semester"].ToString();
                    }
                    else
                    {
                        lblStudentName.Text = "No data found.";
                    }
                }
            }
        }
    }

    private void DisplayDateTime()
    {
        DateTime now = DateTime.Now;
        lblPaymentDate.Text = "Payment Date: " + now.ToString("dd/MM/yyyy");
        lblCurrentTime.Text = "Current Time: " + now.ToString("HH:mm:ss");
    }

    private void LoadPaymentDetails()
    {
        int studentId = Convert.ToInt32(Session["StudentID"]);

        using (SqlConnection con = new SqlConnection(connectionString))
        {
            string query = @"
        SELECT c.course_name, c.course_price 
        FROM course c 
        JOIN enroll e ON c.course_id = e.course_id 
        WHERE e.student_id = @student_id";

            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@student_id", studentId);
                con.Open();

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvPayments.DataSource = dt;
                gvPayments.DataBind();

                // Calculate total payment
                decimal totalPayment = dt.AsEnumerable().Sum(row => Convert.ToDecimal(row["course_price"]));

                // Query remaining payment from the payment table
                string remainingQuery = "SELECT SUM(remaining_payment) FROM payment WHERE student_id = @studentId";
                using (SqlCommand remainingCmd = new SqlCommand(remainingQuery, con))
                {
                    remainingCmd.Parameters.AddWithValue("@studentId", studentId);
                    object remainingResult = remainingCmd.ExecuteScalar();

                    decimal remainingPayment = remainingResult != DBNull.Value ? Convert.ToDecimal(remainingResult) : totalPayment;

                    lblTotalPayment.Text = $"Total Payment: {totalPayment:C}";
                    lblRemainingPayment.Text = $"Remaining Payment: {remainingPayment:C}";
                }
            }
        }
    }

    protected void btnPayByBank_Click(object sender, EventArgs e)
    {
        Response.Redirect("paymanual.aspx");
    }

    protected void btnCancel_Click(object sender, EventArgs e)
    {
        Response.Redirect("MainPage.aspx");
    }
}