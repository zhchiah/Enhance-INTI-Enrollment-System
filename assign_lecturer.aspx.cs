using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class assign_lecturer : System.Web.UI.Page
{
    string connectionString = ConfigurationManager.ConnectionStrings["student_enrollment_system"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindCoursesDropDown();
        }
    }

    // Method to bind the courses dropdown list with courses from the database
    private void BindCoursesDropDown()
    {
        using (SqlConnection con = new SqlConnection("Data Source=NITRO-V\\SQLEXPRESS03;Initial Catalog=student_enrollment_system;Integrated Security=True;Encrypt=False;TrustServerCertificate=True"))
        {
            string query = "SELECT c.course_id, c.course_name, l.lecturer_name " +
                           "FROM course c " +
                           "LEFT JOIN lecturer l ON c.lecturer_id = l.lecturer_id";
            SqlDataAdapter da = new SqlDataAdapter(query, con);
            DataTable dt = new DataTable();
            da.Fill(dt);

            ddlCourses.DataSource = dt;
            ddlCourses.DataTextField = "course_name";
            ddlCourses.DataValueField = "course_id";
            ddlCourses.Items.Clear();
            ddlCourses.Items.Add(new ListItem("Select Course", "0"));

            foreach (DataRow row in dt.Rows)
            {
                string courseName = row["course_name"].ToString();
                string lecturerName = row["lecturer_name"].ToString();
                if (!string.IsNullOrEmpty(lecturerName))
                {
                    courseName += $" (Assigned to: {lecturerName})";
                }
                ddlCourses.Items.Add(new ListItem(courseName, row["course_id"].ToString()));
            }
        }
    }

    // Handle the button click event to assign the lecturer
    protected void btnAssignLecturer_Click(object sender, EventArgs e)
    {
        int courseId = Convert.ToInt32(ddlCourses.SelectedValue);
        string lecturerName = txtLecturerName.Text.Trim();

        // Check if the selected course already has a lecturer assigned
        int existingLecturerId = GetAssignedLecturerId(courseId);
        if (existingLecturerId > 0)
        {
            // Course already has a lecturer assigned, display an error message
            ScriptManager.RegisterStartupScript(this, GetType(), "alert", $"alert('The selected course is already assigned to a lecturer.')", true);
            return;
        }

        // Proceed with assigning a new lecturer
        int lecturerId = InsertLecturer(lecturerName);
        if (lecturerId > 0)
        {
            bool courseUpdated = UpdateCourseWithLecturer(courseId, lecturerId);
            bool lecturerUpdated = UpdateLecturerWithCourse(lecturerId, courseId);
            if (courseUpdated && lecturerUpdated)
                ScriptManager.RegisterStartupScript(this, GetType(), "alert", "alert('Lecturer assigned successfully.')", true);
            else
                ScriptManager.RegisterStartupScript(this, GetType(), "alert", "alert('Failed to assign lecturer.')", true);
        }
        else
            ScriptManager.RegisterStartupScript(this, GetType(), "alert", "alert('Failed to assign lecturer.')", true);
    }

    // Helper method to get the assigned lecturer ID for a given course
    private int GetAssignedLecturerId(int courseId)
    {
        int lecturerId = 0;
        using (SqlConnection con = new SqlConnection("Data Source=NITRO-V\\SQLEXPRESS03;Initial Catalog=student_enrollment_system;Integrated Security=True;Encrypt=False;TrustServerCertificate=True"))
        {
            string query = "SELECT lecturer_id FROM course WHERE course_id = @course_id";
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@course_id", courseId);
                con.Open();
                object result = cmd.ExecuteScalar();
                if (result != null && result != DBNull.Value)
                    lecturerId = Convert.ToInt32(result);
            }
        }
        return lecturerId;
    }

    // Method to insert a lecturer into the lecturer table
    private int InsertLecturer(string lecturerName)
    {
        int lecturerId = 0;
        using (SqlConnection con = new SqlConnection("Data Source=NITRO-V\\SQLEXPRESS03;Initial Catalog=student_enrollment_system;Integrated Security=True;Encrypt=False;TrustServerCertificate=True"))
        {
            string query = "INSERT INTO lecturer (lecturer_name) OUTPUT INSERTED.lecturer_id VALUES (@lecturer_name)";
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@lecturer_name", lecturerName);

                con.Open();
                object result = cmd.ExecuteScalar();
                if (result != null && result != DBNull.Value)
                {
                    lecturerId = Convert.ToInt32(result);
                }
            }
        }
        return lecturerId;
    }

    // Method to update the course table with the assigned lecturer_id
    private bool UpdateCourseWithLecturer(int courseId, int lecturerId)
    {
        bool isUpdated = false;
        using (SqlConnection con = new SqlConnection("Data Source=NITRO-V\\SQLEXPRESS03;Initial Catalog=student_enrollment_system;Integrated Security=True;Encrypt=False;TrustServerCertificate=True"))
        {
            string query = "UPDATE course SET lecturer_id = @lecturer_id WHERE course_id = @course_id";
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@lecturer_id", lecturerId);
                cmd.Parameters.AddWithValue("@course_id", courseId);

                con.Open();
                int rowsAffected = cmd.ExecuteNonQuery();
                isUpdated = rowsAffected > 0;
            }
        }
        return isUpdated;
    }

    // Method to update the lecturer table with the assigned course_id
    private bool UpdateLecturerWithCourse(int lecturerId, int courseId)
    {
        bool isUpdated = false;
        using (SqlConnection con = new SqlConnection("Data Source=NITRO-V\\SQLEXPRESS03;Initial Catalog=student_enrollment_system;Integrated Security=True;Encrypt=False;TrustServerCertificate=True"))
        {
            string query = "UPDATE lecturer SET course_id = @course_id WHERE lecturer_id = @lecturer_id";
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@course_id", courseId);
                cmd.Parameters.AddWithValue("@lecturer_id", lecturerId);

                con.Open();
                int rowsAffected = cmd.ExecuteNonQuery();
                isUpdated = rowsAffected > 0;
            }
        }
        return isUpdated;
    }

    // Handle the event when a course is selected from the dropdown
    protected void ddlCourses_SelectedIndexChanged(object sender, EventArgs e)
    {
        // You can handle additional logic if needed when a course is selected
    }
}