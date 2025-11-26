using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public class CourseInfo
{
    public string CourseId { get; set; }
    public string CourseName { get; set; }
    public TimeSpan StartTime { get; set; }
    public TimeSpan EndTime { get; set; }
    public string Day { get; set; }
    public string Lecturer { get; set; }

    public override string ToString()
    {
        return $"{CourseId} ({CourseName}): {Day} {StartTime:hh\\:mm} - {EndTime:hh\\:mm} by {Lecturer}";
    }
}



public partial class Enroll : System.Web.UI.Page
{
    private const string ConnectionString = "Data Source=NITRO-V\\SQLEXPRESS03;Initial Catalog=student_enrollment_system;Integrated Security=True;Encrypt=False;TrustServerCertificate=True";
    private const int MAX_CREDIT_HOURS = 20;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["StudentID"] == null)
        {
            Response.Redirect("loginpage.aspx"); // Redirect to login page if session is not set
        }

        if (!IsPostBack)
        {
            LoadCourses();
            LoadStudentInformation();

            // Initialize session for selected courses
            if (Session["SelectedCourses"] == null)
            {
                Session["SelectedCourses"] = new DataTable();
                InitializeSelectedCoursesTable();

            }
            UpdateSelectedCoursesGrid();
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
                        lblStudentName2.Text = reader["student_name"].ToString(); // Add this line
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

    private void InitializeSelectedCoursesTable()
    {
        DataTable dt = new DataTable();
        dt.Columns.Add("course_id");
        dt.Columns.Add("course_name");
        dt.Columns.Add("course_price");
        dt.Columns.Add("course_start");
        dt.Columns.Add("course_end");
        dt.Columns.Add("course_day");
        dt.Columns.Add("course_section");
        dt.Columns.Add("course_credithours");
        dt.Columns.Add("course_lecturer");  // Added this line
        Session["SelectedCourses"] = dt;
    }


    private void LoadCourses()
    {
        using (SqlConnection con = new SqlConnection("Data Source=NITRO-V\\SQLEXPRESS03;Initial Catalog=student_enrollment_system;Integrated Security=True;Encrypt=False;TrustServerCertificate=True"))
        {
            string query = @"
            SELECT 
                c.course_id, 
                c.course_name,
                ISNULL(l.lecturer_name, 'No Lecturer Assigned') as lecturer_name
            FROM course c
            LEFT JOIN lecturer l ON l.lecturer_id = c.lecturer_id 
                AND l.course_id = c.course_id";

            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                con.Open();
                SqlDataReader reader = cmd.ExecuteReader();

                DataTable courses = new DataTable();
                courses.Load(reader);

                // Creating a new column for display text, combining course_id, course_name and lecturer
                courses.Columns.Add("DisplayText", typeof(string),
                    "course_id + ' - ' + course_name + ' (' + lecturer_name + ')'");

                ddlCourses.DataSource = courses;
                ddlCourses.DataTextField = "DisplayText";
                ddlCourses.DataValueField = "course_id";
                ddlCourses.DataBind();
            }
        }

        ddlCourses.Items.Insert(0, new ListItem("Select a course", "0"));
    }
    protected void btnAddCourse_Click(object sender, EventArgs e)
    {
        string selectedCourseId = ddlCourses.SelectedValue;

        if (selectedCourseId != "0")
        {
            using (SqlConnection con = new SqlConnection("Data Source=NITRO-V\\SQLEXPRESS03;Initial Catalog=student_enrollment_system;Integrated Security=True;Encrypt=False;TrustServerCertificate=True"))
            {
                // Modified query to correctly join with lecturer table based on both conditions
                string query = @"
                SELECT 
                    c.course_id, 
                    c.course_name, 
                    c.course_price, 
                    c.course_start, 
                    c.course_end, 
                    c.course_day, 
                    c.course_section, 
                    c.course_credithours,
                    ISNULL(l.lecturer_name, 'No Lecturer Assigned') as course_lecturer
                FROM course c
                LEFT JOIN lecturer l ON l.lecturer_id = c.lecturer_id 
                    AND l.course_id = c.course_id
                WHERE c.course_id = @course_id";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@course_id", selectedCourseId);
                    con.Open();

                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    if (dt.Rows.Count > 0)
                    {
                        DataTable selectedCourses = (DataTable)Session["SelectedCourses"];

                        // Check if course is already selected
                        DataRow[] existingRows = selectedCourses.Select($"course_id = '{selectedCourseId}'");
                        if (existingRows.Length == 0)
                        {
                            // Convert the selected course to a CourseInfo object
                            var newCourse = new CourseInfo
                            {
                                CourseId = dt.Rows[0]["course_id"].ToString(),
                                CourseName = dt.Rows[0]["course_name"].ToString(),
                                StartTime = ParseTimeString(dt.Rows[0]["course_start"].ToString()),
                                EndTime = ParseTimeString(dt.Rows[0]["course_end"].ToString()),
                                Day = dt.Rows[0]["course_day"].ToString(),
                                Lecturer = dt.Rows[0]["course_lecturer"].ToString() // Added lecturer
                            };

                            // Check for time conflicts with already selected courses
                            var enrolledCourses = new List<CourseInfo>();
                            foreach (DataRow row in selectedCourses.Rows)
                            {
                                enrolledCourses.Add(new CourseInfo
                                {
                                    CourseId = row["course_id"].ToString(),
                                    CourseName = row["course_name"].ToString(),
                                    StartTime = ParseTimeString(row["course_start"].ToString()),
                                    EndTime = ParseTimeString(row["course_end"].ToString()),
                                    Day = row["course_day"].ToString(),
                                    Lecturer = row["course_lecturer"].ToString() // Added lecturer
                                });
                            }

                            foreach (var course in enrolledCourses)
                            {
                                if (HasTimeConflict(course, newCourse, out string conflictMessage))
                                {
                                    ShowAlert(conflictMessage);
                                    return; // Stop adding the course
                                }
                            }

                            // No conflict, add the course
                            selectedCourses.ImportRow(dt.Rows[0]);
                            Session["SelectedCourses"] = selectedCourses;

                            // Update the GridView
                            UpdateSelectedCoursesGrid();

                            // Show success message
                            ScriptManager.RegisterStartupScript(this, this.GetType(), "Alert",
                                "alert('Course added successfully!');", true);
                        }
                        else
                        {
                            ScriptManager.RegisterStartupScript(this, this.GetType(), "Alert",
                                "alert('This course is already in your selection!');", true);
                        }
                    }
                }
            }
        }
    }

    private void UpdateSelectedCoursesGrid()
    {
        DataTable selectedCourses = (DataTable)Session["SelectedCourses"];

        // Check if SelectedCourses is null
        if (selectedCourses == null)
        {
            selectedCourses = new DataTable();
            InitializeSelectedCoursesTable();
        }

        gvSelectedCourses.DataSource = selectedCourses;
        gvSelectedCourses.DataBind();

        // Show/hide elements based on whether courses are selected
        courseTable.Visible = selectedCourses.Rows.Count > 0;
        btnEnroll.Visible = selectedCourses.Rows.Count > 0;
        lblTotalCourses.Text = $"Total Courses Selected: {selectedCourses.Rows.Count}";
    }





    private TimeSpan ParseTimeString(string timeStr)
    {
        // Handle various time formats
        if (string.IsNullOrEmpty(timeStr)) return TimeSpan.Zero;

        timeStr = timeStr.Trim().ToLower();

        // Remove any leading/trailing spaces and convert to lowercase
        timeStr = timeStr.Replace(" ", "");

        // Parse time with AM/PM
        if (timeStr.EndsWith("am") || timeStr.EndsWith("pm"))
        {
            if (DateTime.TryParse(timeStr, out DateTime parsedTime))
            {
                return parsedTime.TimeOfDay;
            }
        }

        // Parse 24-hour format
        if (timeStr.Contains(":"))
        {
            string[] parts = timeStr.Split(':');
            if (parts.Length == 2 && int.TryParse(parts[0], out int hours) && int.TryParse(parts[1], out int minutes))
            {
                return new TimeSpan(hours, minutes, 0);
            }
        }

        // Parse simple hour format (e.g., "2pm")
        if (int.TryParse(timeStr.TrimEnd('a', 'm', 'p'), out int hour))
        {
            if (timeStr.EndsWith("pm") && hour < 12) hour += 12;
            return new TimeSpan(hour, 0, 0);
        }

        throw new ArgumentException($"Unable to parse time string: {timeStr}");
    }
    private bool ValidateEnrollment(DataTable selectedCourses, out string errorMessage)
    {
        errorMessage = string.Empty;
        int totalCreditHours = 0;
        var enrolledCourses = new List<CourseInfo>();

        try
        {
            System.Diagnostics.Debug.WriteLine("\nStarting enrollment validation...");

            foreach (DataRow row in selectedCourses.Rows)
            {
                System.Diagnostics.Debug.WriteLine($"\nProcessing course: {row["course_id"]}");

                // Credit hours validation
                if (!int.TryParse(row["course_credithours"]?.ToString(), out int courseCreditHours))
                {
                    errorMessage = $"Invalid credit hours for course: {row["course_name"]}";
                    System.Diagnostics.Debug.WriteLine(errorMessage);
                    return false;
                }

                totalCreditHours += courseCreditHours;
                if (totalCreditHours > MAX_CREDIT_HOURS)
                {
                    errorMessage = $"Total credit hours ({totalCreditHours}) exceeds maximum limit of {MAX_CREDIT_HOURS}";
                    System.Diagnostics.Debug.WriteLine(errorMessage);
                    return false;
                }

                // Parse start and end times
                try
                {
                    string startTimeStr = row["course_start"]?.ToString();
                    string endTimeStr = row["course_end"]?.ToString();
                    string dayStr = row["course_day"]?.ToString();

                    System.Diagnostics.Debug.WriteLine($"Parsing times: Start={startTimeStr}, End={endTimeStr}, Day={dayStr}");

                    if (string.IsNullOrEmpty(startTimeStr) || string.IsNullOrEmpty(endTimeStr) || string.IsNullOrEmpty(dayStr))
                    {
                        errorMessage = $"Missing time or day information for course: {row["course_name"]}";
                        System.Diagnostics.Debug.WriteLine(errorMessage);
                        return false;
                    }

                    var courseInfo = new CourseInfo
                    {
                        CourseId = row["course_id"].ToString(),
                        CourseName = row["course_name"].ToString(),
                        StartTime = ParseTimeString(startTimeStr),
                        EndTime = ParseTimeString(endTimeStr),
                        Day = dayStr
                    };

                    System.Diagnostics.Debug.WriteLine($"Successfully parsed course info: {courseInfo}");
                    enrolledCourses.Add(courseInfo);
                }
                catch (Exception ex)
                {
                    errorMessage = $"Error parsing course times for {row["course_name"]}: {ex.Message}";
                    System.Diagnostics.Debug.WriteLine(errorMessage);
                    return false;
                }
            }

            // Check for time conflicts
            System.Diagnostics.Debug.WriteLine("\nChecking for time conflicts...");
            for (int i = 0; i < enrolledCourses.Count; i++)
            {
                for (int j = i + 1; j < enrolledCourses.Count; j++)
                {
                    if (HasTimeConflict(enrolledCourses[i], enrolledCourses[j], out string conflictMessage))
                    {
                        errorMessage = conflictMessage;
                        return false;
                    }
                }
            }

            // Check for existing enrollments
            using (var con = new SqlConnection(ConnectionString))
            {
                con.Open();
                foreach (var course in enrolledCourses)
                {
                    string checkQuery = @"
                    SELECT e.course_id, c.course_name, c.course_start, c.course_end, c.course_day
                    FROM enroll e
                    JOIN course c ON e.course_id = c.course_id
                    WHERE e.student_id = @student_id AND e.course_id = @course_id";

                    using (var cmd = new SqlCommand(checkQuery, con))
                    {
                        cmd.Parameters.AddWithValue("@student_id", GetStudentId());
                        cmd.Parameters.AddWithValue("@course_id", course.CourseId);

                        using (var reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                errorMessage = $"Already enrolled in course: {reader["course_name"]}";
                                System.Diagnostics.Debug.WriteLine(errorMessage);
                                return false;
                            }
                        }
                    }
                }
            }

            System.Diagnostics.Debug.WriteLine("Validation completed successfully");
            return true;
        }
        catch (Exception ex)
        {
            errorMessage = $"Validation error: {ex.Message}";
            System.Diagnostics.Debug.WriteLine($"Exception during validation: {ex}");
            return false;
        }
    }

    protected void btnEnroll_Click(object sender, EventArgs e)
    {
        try
        {
            System.Diagnostics.Debug.WriteLine("\n=== Starting Enrollment Process ===");

            if (Session["SelectedCourses"] == null || !(Session["SelectedCourses"] is DataTable selectedCourses) || selectedCourses.Rows.Count == 0)
            {
                ShowAlert("No courses selected for enrollment.");
                return;
            }

            int studentId = GetStudentId();

            // Validate selected courses for time conflicts
            if (!ValidateEnrollment(selectedCourses, out string errorMessage))
            {
                ShowAlert(errorMessage);
                System.Diagnostics.Debug.WriteLine($"Validation failed: {errorMessage}");
                return;
            }

            // Check for time conflicts with already enrolled courses
            if (HasConflictWithEnrolledCourses(studentId, selectedCourses, out string conflictMessage))
            {
                ShowAlert(conflictMessage);
                System.Diagnostics.Debug.WriteLine($"Time conflict with enrolled courses: {conflictMessage}");
                return;
            }

            // Proceed with enrollment if no conflicts
            if (ProcessEnrollment(studentId, selectedCourses))
            {
                // Insert each course into history table with action type 'Enroll'
                InsertCoursesToHistory(studentId, selectedCourses);

                // Clear session and reset course selection
                Session["SelectedCourses"] = null;
                InitializeSelectedCoursesTable();
                ShowConfirmationAndRedirect("Enrollment completed successfully!");
                System.Diagnostics.Debug.WriteLine("Enrollment completed successfully");
            }
        }
        catch (Exception ex)
        {
            ShowAlert($"Enrollment error: {ex.Message}");
            System.Diagnostics.Debug.WriteLine($"Exception during enrollment: {ex}");
        }
    }

    private void InsertCoursesToHistory(int studentId, DataTable selectedCourses)
    {
        using (SqlConnection conn = new SqlConnection("Data Source=NITRO-V\\SQLEXPRESS03;Initial Catalog=student_enrollment_system;Integrated Security=True;Encrypt=False;TrustServerCertificate=True"))
        {
            conn.Open();

            foreach (DataRow row in selectedCourses.Rows)
            {
                int courseId = Convert.ToInt32(row["course_id"]); // Adjust based on your column name

                string query = @"INSERT INTO history (student_id, action_type, course_id, action_date) 
                             VALUES (@studentId, 'Enroll', @courseId, @actionDate)";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@studentId", studentId);
                    cmd.Parameters.AddWithValue("@courseId", courseId);
                    cmd.Parameters.AddWithValue("@actionDate", DateTime.Now); // Store current date and time
                    cmd.ExecuteNonQuery();
                }
            }
        }
    }

    private bool HasConflictWithEnrolledCourses(int studentId, DataTable selectedCourses, out string conflictMessage)
    {
        conflictMessage = string.Empty;

        using (var con = new SqlConnection(ConnectionString))
        {
            string query = @"
            SELECT c.course_id, c.course_name, c.course_start, c.course_end, c.course_day
            FROM enroll e
            JOIN course c ON e.course_id = c.course_id
            WHERE e.student_id = @student_id";

            using (var cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@student_id", studentId);
                con.Open();

                using (var reader = cmd.ExecuteReader())
                {
                    List<CourseInfo> enrolledCourses = new List<CourseInfo>();
                    while (reader.Read())
                    {
                        enrolledCourses.Add(new CourseInfo
                        {
                            CourseId = reader["course_id"].ToString(),
                            CourseName = reader["course_name"].ToString(),
                            StartTime = ParseTimeString(reader["course_start"].ToString()),
                            EndTime = ParseTimeString(reader["course_end"].ToString()),
                            Day = reader["course_day"].ToString()
                        });
                    }

                    // Compare each selected course with already enrolled courses
                    foreach (DataRow row in selectedCourses.Rows)
                    {
                        var selectedCourse = new CourseInfo
                        {
                            CourseId = row["course_id"].ToString(),
                            CourseName = row["course_name"].ToString(),
                            StartTime = ParseTimeString(row["course_start"].ToString()),
                            EndTime = ParseTimeString(row["course_end"].ToString()),
                            Day = row["course_day"].ToString()
                        };

                        foreach (var enrolledCourse in enrolledCourses)
                        {
                            if (HasTimeConflict(selectedCourse, enrolledCourse, out conflictMessage))
                            {
                                return true;
                            }
                        }
                    }
                }
            }
        }

        return false;
    }

    private bool ProcessEnrollment(int studentId, DataTable selectedCourses)
    {
        using (var con = new SqlConnection(ConnectionString))
        {
            con.Open();
            using (var transaction = con.BeginTransaction())
            {
                try
                {
                    foreach (DataRow row in selectedCourses.Rows)
                    {
                        string query = "INSERT INTO enroll (student_id, course_id, enroll_date) VALUES (@student_id, @course_id, @enroll_date)";
                        using (var cmd = new SqlCommand(query, con, transaction))
                        {
                            cmd.Parameters.AddWithValue("@student_id", studentId);
                            cmd.Parameters.AddWithValue("@course_id", row["course_id"]);
                            cmd.Parameters.AddWithValue("@enroll_date", DateTime.Now);
                            cmd.ExecuteNonQuery();
                        }
                    }

                    transaction.Commit();
                    return true;
                }
                catch (Exception ex)
                {
                    transaction.Rollback();
                    ShowAlert($"Error during enrollment: {ex.Message}");
                    return false;
                }
            }
        }
    }

    private void ShowAlert(string message)
    {
        if (message.Contains("Time conflict detected"))
        {
            // Format the conflict message to be more readable
            string formattedMessage = message.Replace("\n", "<br/>")
                .Replace("Time conflict detected!", "<strong>Time Conflict Detected!</strong><br/>")
                .Replace("Course 1:", "<br/><strong>Course 1:</strong>")
                .Replace("Course 2:", "<br/><strong>Course 2:</strong>");

            ShowTimeConflictWarning(formattedMessage);
        }
        else
        {
            // Use regular alert for other messages
            ScriptManager.RegisterStartupScript(this, GetType(), "Alert",
                $"alert('{message.Replace("'", "\\'")}');", true);
        }
    }

    private void ShowTimeConflictWarning(string message)
    {
        warningPanel.Visible = true;
        lblWarningMessage.Text = message;
    }


    private bool HasTimeConflict(CourseInfo course1, CourseInfo course2, out string conflictMessage)
    {
        conflictMessage = string.Empty;

        string day1 = course1.Day?.Trim().ToLower() ?? "";
        string day2 = course2.Day?.Trim().ToLower() ?? "";

        if (day1 == day2)
        {
            bool hasConflict = !(course1.EndTime <= course2.StartTime || course1.StartTime >= course2.EndTime);

            if (hasConflict)
            {
                conflictMessage = $"Time conflict detected!\n" +
                                $"Course 1: {course1.CourseId} ({course1.CourseName})\n" +
                                $"Time: {course1.StartTime:hh\\:mm} - {course1.EndTime:hh\\:mm} on {course1.Day}\n\n" +
                                $"Course 2: {course2.CourseId} ({course2.CourseName})\n" +
                                $"Time: {course2.StartTime:hh\\:mm} - {course2.EndTime:hh\\:mm} on {course2.Day}\n\n" +
                                $"Please select a different time slot to avoid schedule conflicts.";
                return true;
            }
        }

        return false;
    }

    private void ShowConfirmationAndRedirect(string message)
    {
        ClientScript.RegisterStartupScript(GetType(), "SuccessMessage",
            $"if(confirm('{message.Replace("'", "\\'")}')) {{ window.location='mainpage.aspx'; }}", true);
    }



    protected void gvSelectedCourses_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "RemoveCourse")
        {
            int index = Convert.ToInt32(e.CommandArgument);
            DataTable selectedCourses = (DataTable)Session["SelectedCourses"];
            selectedCourses.Rows.RemoveAt(index);
            Session["SelectedCourses"] = selectedCourses;
            UpdateSelectedCoursesGrid();
        }
    }

    private int GetStudentId()
    {
        return Convert.ToInt32(Session["StudentID"]);
    }
}