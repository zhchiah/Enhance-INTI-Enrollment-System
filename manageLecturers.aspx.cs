using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class manageLecturers : System.Web.UI.Page
{
    string connectionString = ConfigurationManager.ConnectionStrings["student_enrollment_system"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindLecturersGrid();
        }
    }

    // Method to bind the GridView with lecturer data
    private void BindLecturersGrid()
    {
        using (SqlConnection con = new SqlConnection("Data Source=NITRO-V\\SQLEXPRESS03;Initial Catalog=student_enrollment_system;Integrated Security=True;Encrypt=False;TrustServerCertificate=True"))
        {
            string query = @"
    SELECT l.lecturer_id, 
           l.course_id, 
           l.lecturer_name, 
           l.lecturer_email, 
           l.lecturer_password, 
           c.course_name 
    FROM lecturer l
    INNER JOIN course c ON l.course_id = c.course_id";
            SqlDataAdapter da = new SqlDataAdapter(query, con);
            DataTable dt = new DataTable();
            da.Fill(dt);
            gridLecturers.DataSource = dt;
            gridLecturers.DataBind();
        }
    }

    // Edit lecturer information
    protected void gridLecturers_RowEditing(object sender, GridViewEditEventArgs e)
    {
        gridLecturers.EditIndex = e.NewEditIndex;
        BindLecturersGrid();
    }

    // Update lecturer information
    protected void gridLecturers_RowUpdating(object sender, GridViewUpdateEventArgs e)
    {
        GridViewRow row = gridLecturers.Rows[e.RowIndex];

        // Access the lecturer_id
        int lecturerId = Convert.ToInt32(gridLecturers.DataKeys[e.RowIndex].Values[0]);

        // Use FindControl to retrieve TextBoxes in the EditItemTemplate
        TextBox txtLecturerName = row.FindControl("txtLecturerName") as TextBox; // Ensure this ID matches the one in your ASPX
        TextBox txtLecturerEmail = row.FindControl("txtLecturerEmail") as TextBox; // Ensure this ID matches the one in your ASPX
        TextBox txtLecturerPassword = row.FindControl("txtLecturerPassword") as TextBox; // Ensure this ID matches the one in your ASPX

        if (txtLecturerName == null || txtLecturerEmail == null || txtLecturerPassword == null)
        {
            // Handle error if controls are not found
            throw new Exception("Could not find one or more controls in the GridView.");
        }

        // Retrieve updated values
        string lecturerName = txtLecturerName.Text.Trim();
        string lecturerEmail = txtLecturerEmail.Text.Trim();
        string lecturerPassword = txtLecturerPassword.Text.Trim();

        // Update the lecturer details in the database
        using (SqlConnection con = new SqlConnection("Data Source=NITRO-V\\SQLEXPRESS03;Initial Catalog=student_enrollment_system;Integrated Security=True;Encrypt=False;TrustServerCertificate=True"))
        {
            string query = @"UPDATE lecturer 
                         SET lecturer_name = @lecturer_name, 
                             lecturer_email = @lecturer_email, 
                             lecturer_password = @lecturer_password 
                         WHERE lecturer_id = @lecturer_id";
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@lecturer_id", lecturerId);
                cmd.Parameters.AddWithValue("@lecturer_name", lecturerName);
                cmd.Parameters.AddWithValue("@lecturer_email", lecturerEmail);
                cmd.Parameters.AddWithValue("@lecturer_password", lecturerPassword);
                con.Open();
                cmd.ExecuteNonQuery();
            }
        }

        // Exit edit mode and rebind the grid
        gridLecturers.EditIndex = -1;
        BindLecturersGrid();
    }


    // Cancel editing mode
    protected void gridLecturers_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
    {
        gridLecturers.EditIndex = -1;
        BindLecturersGrid();
    }


}