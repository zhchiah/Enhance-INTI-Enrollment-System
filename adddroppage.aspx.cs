using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class adddroppage : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadEnrolledCourses();
            LoadAvailableCourses();
            LoadStudentInformation();


            // Initialize sessions for pending courses if they don't exist
            if (Session["PendingAddCourses"] == null)
                Session["PendingAddCourses"] = new DataTable();

            if (Session["PendingDropCourses"] == null)
                Session["PendingDropCourses"] = new DataTable();

            InitializePendingTables();
            DisplayPendingCourses();
        }
    }

    private int GetStudentId()
    {
        // Assuming student ID is stored in session after login
        if (Session["StudentId"] != null)
        {
            return Convert.ToInt32(Session["StudentId"]);
        }
        else
        {
            throw new Exception("Student ID not found in session.");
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
                    student_matriculation,
                    student_session,
                    student_modestudy,
                    student_year,
                    student_school,
                    student_level,
                    student_program,
                    student_major,
                    student_semester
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
                        // Update the labels with student information
                        lblMatricNo.Text = reader["student_matriculation"].ToString();
                        lblStudentEmail.Text = reader["student_matriculation"].ToString();
                        lblStudentName.Text = reader["student_name"].ToString();
                        lblStudentName2.Text = reader["student_name"].ToString(); 
                        lblSession.Text = reader["student_session"].ToString();
                        lblModeStudy.Text = reader["student_modestudy"].ToString();
                        lblYear.Text = reader["student_year"].ToString();
                        lblSchool.Text = reader["student_school"].ToString();
                        lblLevel.Text = reader["student_level"].ToString();
                        lblProgram.Text = reader["student_program"].ToString();
                        lblMajor.Text = reader["student_major"].ToString();
                        lblSemester.Text = reader["student_semester"].ToString();
                    }
                }
            }
            catch (Exception ex)
            {
                // Handle any errors appropriately
                Response.Write("Error: " + ex.Message);
            }
        }
    }

    private void InitializePendingTables()
    {
        DataTable addTable = (DataTable)Session["PendingAddCourses"];
        DataTable dropTable = (DataTable)Session["PendingDropCourses"];

        if (addTable.Columns.Count == 0)
        {
            addTable.Columns.Add("course_id");
            addTable.Columns.Add("course_name");
        }

        if (dropTable.Columns.Count == 0)
        {
            dropTable.Columns.Add("course_id");
            dropTable.Columns.Add("course_name");
        }
    }

    private void LoadEnrolledCourses()
    {
        int studentId = GetStudentId();
        using (SqlConnection con = new SqlConnection("Data Source=NITRO-V\\SQLEXPRESS03;Initial Catalog=student_enrollment_system;Integrated Security=True;Encrypt=False;TrustServerCertificate=True"))
        {
            string query = "SELECT c.course_id, c.course_name, e.enroll_date " +
                           "FROM course c INNER JOIN enroll e ON c.course_id = e.course_id " +
                           "WHERE e.student_id = @student_id";

            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@student_id", studentId);
                con.Open();
                SqlDataReader reader = cmd.ExecuteReader();

                DataTable dt = new DataTable();
                dt.Load(reader);

                gvEnrolledCourses.DataSource = dt;
                gvEnrolledCourses.DataBind();
            }
        }
    }

    private void LoadAvailableCourses()
    {
        using (SqlConnection con = new SqlConnection("Data Source=NITRO-V\\SQLEXPRESS03;Initial Catalog=student_enrollment_system;Integrated Security=True;Encrypt=False;TrustServerCertificate=True"))
        {
            string query = "SELECT course_id, course_name FROM course";
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                con.Open();
                SqlDataReader reader = cmd.ExecuteReader();

                ddlAvailableCourses.DataSource = reader;
                ddlAvailableCourses.DataTextField = "course_name";
                ddlAvailableCourses.DataValueField = "course_id";
                ddlAvailableCourses.DataBind();
            }
        }
        ddlAvailableCourses.Items.Insert(0, new ListItem("Select a course", "0"));
    }

    protected void btnAddCourse_Click(object sender, EventArgs e)
    {
        string selectedCourseId = ddlAvailableCourses.SelectedValue;
        string selectedCourseName = ddlAvailableCourses.SelectedItem.Text;

        if (selectedCourseId != "0")
        {
            // Check if the student is already enrolled in the course
            int studentId = GetStudentId();
            bool isAlreadyEnrolled = false;

            // Check if the course is already enrolled
            using (SqlConnection con = new SqlConnection("Data Source=NITRO-V\\SQLEXPRESS03;Initial Catalog=student_enrollment_system;Integrated Security=True;Encrypt=False;TrustServerCertificate=True"))
            {
                string checkEnrollQuery = "SELECT COUNT(*) FROM enroll WHERE student_id = @student_id AND course_id = @course_id";
                using (SqlCommand cmd = new SqlCommand(checkEnrollQuery, con))
                {
                    cmd.Parameters.AddWithValue("@student_id", studentId);
                    cmd.Parameters.AddWithValue("@course_id", selectedCourseId);
                    con.Open();
                    int count = Convert.ToInt32(cmd.ExecuteScalar());
                    isAlreadyEnrolled = count > 0;
                }
            }

            if (isAlreadyEnrolled)
            {
                Response.Write("<script>alert('You are already enrolled in this course.');</script>");
            }
            else
            {
                // Check for time conflicts with already enrolled courses
                bool isTimeConflict = false;
                using (SqlConnection con = new SqlConnection("Data Source=NITRO-V\\SQLEXPRESS03;Initial Catalog=student_enrollment_system;Integrated Security=True;Encrypt=False;TrustServerCertificate=True"))
                {
                    string checkTimeConflictQuery = @"
                    SELECT COUNT(*) 
                    FROM enroll e 
                    JOIN course c ON e.course_id = c.course_id
                    WHERE e.student_id = @student_id
                    AND c.course_day = (SELECT course_day FROM course WHERE course_id = @course_id)
                    AND (
                        (c.course_start BETWEEN (SELECT course_start FROM course WHERE course_id = @course_id) AND (SELECT course_end FROM course WHERE course_id = @course_id))
                        OR (c.course_end BETWEEN (SELECT course_start FROM course WHERE course_id = @course_id) AND (SELECT course_end FROM course WHERE course_id = @course_id))
                    )";

                    using (SqlCommand cmd = new SqlCommand(checkTimeConflictQuery, con))
                    {
                        cmd.Parameters.AddWithValue("@student_id", studentId);
                        cmd.Parameters.AddWithValue("@course_id", selectedCourseId);
                        con.Open();
                        int conflictCount = Convert.ToInt32(cmd.ExecuteScalar());
                        isTimeConflict = conflictCount > 0;
                    }
                }

                if (isTimeConflict)
                {
                    Response.Write("<script>alert('Time conflict detected. You cannot enroll in this course.');</script>");
                }
                else
                {
                    DataTable addTable = (DataTable)Session["PendingAddCourses"];

                    // Check if the course is already in the pending add list
                    DataRow[] existingRows = addTable.Select($"course_id = '{selectedCourseId}'");
                    if (existingRows.Length == 0)
                    {
                        DataRow newRow = addTable.NewRow();
                        newRow["course_id"] = selectedCourseId;
                        newRow["course_name"] = selectedCourseName;
                        addTable.Rows.Add(newRow);
                    }

                    DisplayPendingCourses();
                }
            }
        }
        else
        {
            Response.Write("<script>alert('Please select a course to add.');</script>");
        }
    }


    protected void gvEnrolledCourses_RowDeleting(object sender, GridViewDeleteEventArgs e)
    {
        string courseId = gvEnrolledCourses.DataKeys[e.RowIndex].Value.ToString();
        string courseName = gvEnrolledCourses.Rows[e.RowIndex].Cells[1].Text; // Assuming course name is in the second column

        // Retrieve the dropTable from session
        DataTable dropTable = (DataTable)Session["PendingDropCourses"];

        // Initialize dropTable if it is null
        if (dropTable == null)
        {
            dropTable = new DataTable();
            dropTable.Columns.Add("course_id");
            dropTable.Columns.Add("course_name");
            Session["PendingDropCourses"] = dropTable;
        }

        // Check if course is already in the pending drop list
        DataRow[] existingRows = dropTable.Select($"course_id = '{courseId}'");
        if (existingRows.Length == 0)
        {
            DataRow newRow = dropTable.NewRow();
            newRow["course_id"] = courseId;
            newRow["course_name"] = courseName;
            dropTable.Rows.Add(newRow);
        }

        DisplayPendingCourses();
    }
    private void DisplayPendingCourses()
    {
        DataTable pendingAddCourses = Session["PendingAddCourses"] as DataTable ?? new DataTable();
        DataTable pendingDropCourses = Session["PendingDropCourses"] as DataTable ?? new DataTable();

        gvPendingAdds.DataSource = pendingAddCourses;
        gvPendingAdds.DataBind();

        gvPendingDrops.DataSource = pendingDropCourses;
        gvPendingDrops.DataBind();

        pendingActionsPanel.Visible = pendingAddCourses.Rows.Count > 0 || pendingDropCourses.Rows.Count > 0;
    }

    protected void btnConfirmAll_Click(object sender, EventArgs e)
    {
        int studentId = GetStudentId();
        DateTime actionDate = DateTime.Now;

        using (SqlConnection con = new SqlConnection("Data Source=NITRO-V\\SQLEXPRESS03;Initial Catalog=student_enrollment_system;Integrated Security=True;Encrypt=False;TrustServerCertificate=True"))
        {
            con.Open();
            SqlTransaction transaction = con.BeginTransaction();

            try
            {
                // Process Adds
                DataTable addTable = (DataTable)Session["PendingAddCourses"];
                foreach (DataRow row in addTable.Rows)
                {
                    string enrollQuery = "INSERT INTO enroll (student_id, course_id, enroll_date) VALUES (@student_id, @course_id, @enroll_date)";
                    using (SqlCommand cmd = new SqlCommand(enrollQuery, con, transaction))
                    {
                        cmd.Parameters.AddWithValue("@student_id", studentId);
                        cmd.Parameters.AddWithValue("@course_id", row["course_id"]);
                        cmd.Parameters.AddWithValue("@enroll_date", actionDate);
                        cmd.ExecuteNonQuery();
                    }

                    string historyQuery = "INSERT INTO history (student_id, course_id, action_type, action_date) VALUES (@student_id, @course_id, 'Add', @action_date)";
                    using (SqlCommand cmd = new SqlCommand(historyQuery, con, transaction))
                    {
                        cmd.Parameters.AddWithValue("@student_id", studentId);
                        cmd.Parameters.AddWithValue("@course_id", row["course_id"]);
                        cmd.Parameters.AddWithValue("@action_date", actionDate);
                        cmd.ExecuteNonQuery();
                    }
                }

                // Process Drops
                DataTable dropTable = (DataTable)Session["PendingDropCourses"];
                foreach (DataRow row in dropTable.Rows)
                {
                    string deleteQuery = "DELETE FROM enroll WHERE student_id = @student_id AND course_id = @course_id";
                    using (SqlCommand cmd = new SqlCommand(deleteQuery, con, transaction))
                    {
                        cmd.Parameters.AddWithValue("@student_id", studentId);
                        cmd.Parameters.AddWithValue("@course_id", row["course_id"]);
                        cmd.ExecuteNonQuery();
                    }

                    string historyQuery = "INSERT INTO history (student_id, course_id, action_type, action_date) VALUES (@student_id, @course_id, 'Drop', @action_date)";
                    using (SqlCommand cmd = new SqlCommand(historyQuery, con, transaction))
                    {
                        cmd.Parameters.AddWithValue("@student_id", studentId);
                        cmd.Parameters.AddWithValue("@course_id", row["course_id"]);
                        cmd.Parameters.AddWithValue("@action_date", actionDate);
                        cmd.ExecuteNonQuery();
                    }
                }

                transaction.Commit();

                // Clear sessions and update page
                Session.Remove("PendingAddCourses");
                Session.Remove("PendingDropCourses");
                Response.Write("<script>alert('All changes processed successfully!');</script>");
                LoadEnrolledCourses();
                DisplayPendingCourses();
            }
            catch (Exception ex)
            {
                transaction.Rollback();
                Response.Write($"<script>alert('Error during processing: {ex.Message}');</script>");
            }
        }
    }


    protected void btnConfirmActions_Click(object sender, EventArgs e)
    {
        // Process the pending actions for both adding and dropping courses
        if ((Session["PendingAddCourses"] as DataTable)?.Rows.Count > 0 ||
            (Session["PendingDropCourses"] as DataTable)?.Rows.Count > 0)
        {
            ConfirmPendingActions();
        }
        else
        {
            Response.Write("<script>alert('No pending actions to process.');</script>");
        }
    }

    private void ConfirmPendingActions()
    {
        int studentId = GetStudentId();
        DateTime actionDate = DateTime.Now;

        using (SqlConnection con = new SqlConnection("Data Source=NITRO-V\\SQLEXPRESS03;Initial Catalog=student_enrollment_system;Integrated Security=True;Encrypt=False;TrustServerCertificate=True"))
        {
            con.Open();
            SqlTransaction transaction = con.BeginTransaction();

            try
            {
                // Process Adds
                DataTable addTable = (DataTable)Session["PendingAddCourses"];
                foreach (DataRow row in addTable.Rows)
                {
                    string enrollQuery = "INSERT INTO enroll (student_id, course_id, enroll_date) VALUES (@student_id, @course_id, @enroll_date)";
                    using (SqlCommand cmd = new SqlCommand(enrollQuery, con, transaction))
                    {
                        cmd.Parameters.AddWithValue("@student_id", studentId);
                        cmd.Parameters.AddWithValue("@course_id", row["course_id"]);
                        cmd.Parameters.AddWithValue("@enroll_date", actionDate);
                        cmd.ExecuteNonQuery();
                    }

                    string historyQuery = "INSERT INTO history (student_id, course_id, action_type, action_date) VALUES (@student_id, @course_id, 'Add', @action_date)";
                    using (SqlCommand cmd = new SqlCommand(historyQuery, con, transaction))
                    {
                        cmd.Parameters.AddWithValue("@student_id", studentId);
                        cmd.Parameters.AddWithValue("@course_id", row["course_id"]);
                        cmd.Parameters.AddWithValue("@action_date", actionDate);
                        cmd.ExecuteNonQuery();
                    }
                }

                // Process Drops
                DataTable dropTable = (DataTable)Session["PendingDropCourses"];
                foreach (DataRow row in dropTable.Rows)
                {
                    string deleteQuery = "DELETE FROM enroll WHERE student_id = @student_id AND course_id = @course_id";
                    using (SqlCommand cmd = new SqlCommand(deleteQuery, con, transaction))
                    {
                        cmd.Parameters.AddWithValue("@student_id", studentId);
                        cmd.Parameters.AddWithValue("@course_id", row["course_id"]);
                        cmd.ExecuteNonQuery();
                    }

                    string historyQuery = "INSERT INTO history (student_id, course_id, action_type, action_date) VALUES (@student_id, @course_id, 'Drop', @action_date)";
                    using (SqlCommand cmd = new SqlCommand(historyQuery, con, transaction))
                    {
                        cmd.Parameters.AddWithValue("@student_id", studentId);
                        cmd.Parameters.AddWithValue("@course_id", row["course_id"]);
                        cmd.Parameters.AddWithValue("@action_date", actionDate);
                        cmd.ExecuteNonQuery();
                    }
                }

                transaction.Commit();

                // Clear sessions and update page
                Session.Remove("PendingAddCourses");
                Session.Remove("PendingDropCourses");
                Response.Write("<script>alert('All changes processed successfully!');</script>");
                LoadEnrolledCourses();
                DisplayPendingCourses();
            }
            catch (Exception ex)
            {
                transaction.Rollback();
                Response.Write($"<script>alert('Error during processing: {ex.Message}');</script>");
            }
        }
    }
}