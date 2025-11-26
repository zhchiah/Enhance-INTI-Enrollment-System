using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class manageStudent : System.Web.UI.Page
{
    string connectionString = ConfigurationManager.ConnectionStrings["student_enrollment_system"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadStudents();
        }
    }

    private void LoadStudents()
    {
        using (SqlConnection conn = new SqlConnection("Data Source=NITRO-V\\SQLEXPRESS03;Initial Catalog=student_enrollment_system;Integrated Security=True;Encrypt=False;TrustServerCertificate=True"))
        {
            using (SqlCommand cmd = new SqlCommand("SELECT student_id, student_name FROM student ORDER BY student_id", conn))
            {
                try
                {
                    conn.Open();
                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    StudentGrid.DataSource = dt;
                    StudentGrid.DataBind();
                }
                catch (Exception ex)
                {
                    Response.Write("Error: " + ex.Message);
                }
            }
        }
    }

    protected void StudentGrid_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "ShowInfo")
        {
            int studentId = Convert.ToInt32(e.CommandArgument);
            DisplayStudentInfo(studentId);
            ScriptManager.RegisterStartupScript(this, this.GetType(), "ShowModal", "showModal();", true);
        }
    }

    private void DisplayStudentInfo(int studentId)
    {
        using (SqlConnection conn = new SqlConnection("Data Source=NITRO-V\\SQLEXPRESS03;Initial Catalog=student_enrollment_system;Integrated Security=True;Encrypt=False;TrustServerCertificate=True"))
        {
            string query = "SELECT * FROM student WHERE student_id = @StudentId";
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@StudentId", studentId);
                try
                {
                    conn.Open();
                    SqlDataReader reader = cmd.ExecuteReader();
                    if (reader.Read())
                    {
                        lblStudentId.Text = reader["student_id"].ToString();
                        lblName.Text = reader["student_name"].ToString();
                        lblEmail.Text = reader["student_email"].ToString();
                        lblMatriculation.Text = reader["student_matriculation"].ToString();
                        lblSession.Text = reader["student_session"].ToString();
                        lblModeStudy.Text = reader["student_modestudy"].ToString();
                        lblYear.Text = reader["student_year"].ToString();
                        lblSchool.Text = reader["student_school"].ToString();
                        lblLevel.Text = reader["student_level"].ToString();
                        lblProgram.Text = reader["student_program"].ToString();
                        lblSemester.Text = reader["student_semester"].ToString();
                        lblMajor.Text = reader["student_major"].ToString();
                        lblBankName.Text = reader["student_bank_name"].ToString();
                        lblBankAccount.Text = reader["student_bank_account_number"].ToString();
                        lblBankHolder.Text = reader["student_bank_holder_name"].ToString();
                    }
                }
                catch (Exception ex)
                {
                    Response.Write("Error retrieving student info: " + ex.Message);
                }
            }
        }
    }

    protected void StudentGrid_RowDeleting(object sender, GridViewDeleteEventArgs e)
    {
        int studentId = Convert.ToInt32(StudentGrid.DataKeys[e.RowIndex].Value);

        using (SqlConnection conn = new SqlConnection("Data Source=NITRO-V\\SQLEXPRESS03;Initial Catalog=student_enrollment_system;Integrated Security=True;Encrypt=False;TrustServerCertificate=True"))
        {
            string query = "DELETE FROM student WHERE student_id = @StudentId";
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@StudentId", studentId);

                try
                {
                    conn.Open();
                    cmd.ExecuteNonQuery();
                    LoadStudents();
                }
                catch (Exception ex)
                {
                    Response.Write("Error deleting student: " + ex.Message);
                }
            }
        }
    }
}