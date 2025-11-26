using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class LecturerProfile : System.Web.UI.Page
{
    private string connectionString = "Data Source=NITRO-V\\SQLEXPRESS03;Initial Catalog=student_enrollment_system;Integrated Security=True;Encrypt=False;TrustServerCertificate=True";

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            // Load lecturer profile details when the page is loaded for the first time
            LoadLecturerProfile();
        }
    }

    private void LoadLecturerProfile()
    {
        // Check if the lecturer's ID is available in session
        if (Session["LecturerID"] == null)
        {
            Response.Redirect("loginpage.aspx"); // Redirect to login page if no session found
            return;
        }

        int lecturerId = Convert.ToInt32(Session["LecturerID"]);

        // Query to retrieve lecturer details (excluding password)
        using (SqlConnection con = new SqlConnection(connectionString))
        {
            string query = "SELECT lecturer_name, lecturer_email FROM dbo.lecturer WHERE lecturer_id = @LecturerID";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@LecturerID", lecturerId);

            con.Open();
            SqlDataReader reader = cmd.ExecuteReader();

            if (reader.Read())
            {
                // Populate the textboxes with the current profile data
                txtName.Text = reader["lecturer_name"].ToString();
                txtEmail.Text = reader["lecturer_email"].ToString();
            }
            reader.Close();
        }
    }

    protected void btnSave_Click(object sender, EventArgs e)
    {
        // Check if the session has the lecturer ID
        if (Session["LecturerID"] == null)
        {
            Response.Redirect("loginpage.aspx"); // Redirect to login page if no session found
            return;
        }

        int lecturerId = Convert.ToInt32(Session["LecturerID"]);
        string name = txtName.Text.Trim();
        string email = txtEmail.Text.Trim();

        // Validate the input data
        if (string.IsNullOrEmpty(name) || string.IsNullOrEmpty(email))
        {
            Response.Write("<script>alert('All fields must be filled!');</script>");
            return;
        }

        // Update lecturer profile in the database (without password)
        using (SqlConnection con = new SqlConnection(connectionString))
        {
            string query = "UPDATE dbo.lecturer SET lecturer_name = @Name, lecturer_email = @Email WHERE lecturer_id = @LecturerID";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@LecturerID", lecturerId);
            cmd.Parameters.AddWithValue("@Name", name);
            cmd.Parameters.AddWithValue("@Email", email);

            con.Open();
            int rowsAffected = cmd.ExecuteNonQuery();

            if (rowsAffected > 0)
            {
                Response.Write("<script>alert('Profile updated successfully!');</script>");
            }
            else
            {
                Response.Write("<script>alert('Failed to update profile. Please try again.');</script>");
            }
        }
    }
}