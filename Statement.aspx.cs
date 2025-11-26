using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using WebGrease.Activities;

public partial class Statement : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadStudentInformation();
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
                        lblStudentName.Text = reader["student_name"].ToString();
                        lblStudentName2.Text = reader["student_name"].ToString(); 
                        lblSession.Text = reader["student_session"].ToString();
                        lblModeStudy.Text = reader["student_modestudy"].ToString();
                        lblYear.Text = reader["student_year"].ToString();
                        lblStudentEmail.Text = reader["student_matriculation"].ToString();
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

    private void LoadStatementData(DateTime fromDate, DateTime toDate)
    {
        if (Session["StudentID"] == null)
        {
            ShowError("Student ID not found in session. Please log in again.");
            return;
        }

        int studentId = Convert.ToInt32(Session["StudentID"]);
        string connectionString = "Data Source=NITRO-V\\SQLEXPRESS03;Initial Catalog=student_enrollment_system;Integrated Security=True;Encrypt=False;TrustServerCertificate=True";

        using (SqlConnection con = new SqlConnection(connectionString))
        {
            // Separate queries for course actions and payments
            string courseQuery = @"
            SELECT 
                h.history_id as SourceId,
                CAST(h.action_date AS DATETIME) AS TransactionDate,
                h.action_type AS Process,
                c.course_name AS Description,
                CAST(CASE 
                    WHEN h.action_type IN ('Add', 'Enroll') THEN c.course_price
                    ELSE 0 
                END AS DECIMAL(10,2)) AS AmountDue,
                CAST(CASE 
                    WHEN h.action_type = 'Drop' THEN c.course_price
                    ELSE 0 
                END AS DECIMAL(10,2)) AS AmountPaid
            FROM dbo.history h
            LEFT JOIN dbo.course c ON h.course_id = c.course_id
            WHERE h.student_id = @StudentID 
            AND h.action_date BETWEEN @FromDate AND @ToDate
            AND h.action_type != 'Payment'
            ORDER BY h.action_date, h.history_id";

            string paymentQuery = @"
            SELECT 
                payment_id as SourceId,
                CAST(payment_date AS DATETIME) AS TransactionDate,
                'Payment' AS Process,
                CONCAT('Payment Reference: ', payment_referenceno) AS Description,
                CAST(0 AS DECIMAL(10,2)) AS AmountDue,
                CAST(payment_amount AS DECIMAL(10,2)) AS AmountPaid
            FROM dbo.payment
            WHERE student_id = @StudentID
            AND payment_date BETWEEN @FromDate AND @ToDate
            ORDER BY payment_date, payment_id";

            try
            {
                con.Open();

                // Create separate DataTables for course actions and payments
                DataTable dtCourseActions = CreateTransactionDataTable();
                DataTable dtPayments = CreateTransactionDataTable();

                // Load course actions
                using (SqlCommand cmdCourse = new SqlCommand(courseQuery, con))
                {
                    cmdCourse.Parameters.AddWithValue("@StudentID", studentId);
                    cmdCourse.Parameters.AddWithValue("@FromDate", fromDate);
                    cmdCourse.Parameters.AddWithValue("@ToDate", toDate);

                    decimal courseRunningBalance = 0;
                    using (SqlDataReader reader = cmdCourse.ExecuteReader())
                    {
                        while (reader.Read())
                        {
                            decimal amountDue = reader.GetDecimal(reader.GetOrdinal("AmountDue"));
                            decimal amountPaid = reader.GetDecimal(reader.GetOrdinal("AmountPaid"));
                            courseRunningBalance += (amountDue - amountPaid);

                            DataRow row = dtCourseActions.NewRow();
                            row["TransactionDate"] = reader.GetDateTime(reader.GetOrdinal("TransactionDate"));
                            row["Process"] = reader.GetString(reader.GetOrdinal("Process"));
                            row["Description"] = reader.GetString(reader.GetOrdinal("Description"));
                            row["AmountDue"] = amountDue;
                            row["AmountPaid"] = amountPaid;
                            row["RunningBalance"] = courseRunningBalance;
                            dtCourseActions.Rows.Add(row);
                        }
                    }
                }

                // Load payments
                using (SqlCommand cmdPayment = new SqlCommand(paymentQuery, con))
                {
                    cmdPayment.Parameters.AddWithValue("@StudentID", studentId);
                    cmdPayment.Parameters.AddWithValue("@FromDate", fromDate);
                    cmdPayment.Parameters.AddWithValue("@ToDate", toDate);

                    using (SqlDataReader reader = cmdPayment.ExecuteReader())
                    {
                        while (reader.Read())
                        {
                            DataRow row = dtPayments.NewRow();
                            row["TransactionDate"] = reader.GetDateTime(reader.GetOrdinal("TransactionDate"));
                            row["Process"] = reader.GetString(reader.GetOrdinal("Process"));
                            row["Description"] = reader.GetString(reader.GetOrdinal("Description"));
                            row["AmountDue"] = reader.GetDecimal(reader.GetOrdinal("AmountDue"));
                            row["AmountPaid"] = reader.GetDecimal(reader.GetOrdinal("AmountPaid"));
                            row["RunningBalance"] = 0; // For payments, we might want to show individual amounts only
                            dtPayments.Rows.Add(row);
                        }
                    }
                }

                // Bind data to GridViews
                if (dtCourseActions.Rows.Count > 0 || dtPayments.Rows.Count > 0)
                {
                    gvStatement.DataSource = dtCourseActions;
                    gvStatement.DataBind();

                    gvPayments.DataSource = dtPayments;
                    gvPayments.DataBind();

                    // Calculate totals
                    decimal totalDue = dtCourseActions.AsEnumerable().Sum(r => r.Field<decimal>("AmountDue"));
                    decimal totalPaid = dtCourseActions.AsEnumerable().Sum(r => r.Field<decimal>("AmountPaid"))
                                    + dtPayments.AsEnumerable().Sum(r => r.Field<decimal>("AmountPaid"));
                    decimal finalBalance = totalDue - totalPaid;

                    // Format the summary labels
                    lblTotalDue.Text = totalDue.ToString("N2");
                    lblTotalPaid.Text = totalPaid.ToString("N2");
                    lblFinalBalance.Text = finalBalance.ToString("N2");

                    ClearError();
                }
                else
                {
                    gvStatement.DataSource = null;
                    gvStatement.DataBind();
                    gvPayments.DataSource = null;
                    gvPayments.DataBind();
                    ShowError("No transactions found for the selected date range.");
                }
            }
            catch (Exception ex)
            {
                ShowError("Error loading statement data: " + ex.Message);
            }
        }
    }

    private DataTable CreateTransactionDataTable()
    {
        DataTable dt = new DataTable();
        dt.Columns.Add("TransactionDate", typeof(DateTime));
        dt.Columns.Add("Process", typeof(string));
        dt.Columns.Add("Description", typeof(string));
        dt.Columns.Add("AmountDue", typeof(decimal));
        dt.Columns.Add("AmountPaid", typeof(decimal));
        dt.Columns.Add("RunningBalance", typeof(decimal));
        return dt;
    }

    protected void btnViewStatement_Click(object sender, EventArgs e)
    {
        // Previous btnViewStatement_Click code remains the same
        if (txtFromDate == null || txtToDate == null)
        {
            ShowError("Date selection controls are missing.");
            return;
        }

        if (string.IsNullOrEmpty(txtFromDate.Text) || string.IsNullOrEmpty(txtToDate.Text))
        {
            ShowError("Please select both From and To dates.");
            return;
        }

        DateTime fromDate, toDate;
        if (!DateTime.TryParse(txtFromDate.Text, out fromDate) || !DateTime.TryParse(txtToDate.Text, out toDate))
        {
            ShowError("Invalid date format.");
            return;
        }

        if (fromDate > toDate)
        {
            ShowError("From date must be earlier than To date.");
            return;
        }

        lblStatementDate.Text = $"Statement Period: {fromDate:MM/dd/yyyy} - {toDate:MM/dd/yyyy}";
        LoadStatementData(fromDate, toDate);
    }

    private void ShowError(string message)
    {
        lblError.Text = message;
        lblError.Visible = true;
    }

    private void ClearError()
    {
        lblError.Text = "";
        lblError.Visible = false;
    }
}