<%@ Page Language="C#" AutoEventWireup="true" CodeFile="adddroppage.aspx.cs" Inherits="adddroppage" %>
<!DOCTYPE html>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
 <title>Add/Drop Courses</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <style type="text/css">


        .header {
            background-color: white;
            padding: 15px 30px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .logo-container {
            display: flex;
            align-items: center;
        }

        .logo-container img {
            height: 80px;
        }

        .user-info {
            text-align: right;
            display: flex;
            align-items: center;
        }

        .home-icon {
            background-color: #cc0000;
            color: white;
            padding: 5px 10px;
            margin-right: 10px;
            border-radius: 3px;
        }

        .student-details {
            text-align: right;
        }

        .student-name {
            font-weight: bold;
            display: block;
            color: #333;
        }

        .student-id {
            color: #666;
            display: block;
        }

        .logout-btn {
            background-color: #cc0000;
            color: white;
            border: none;
            padding: 5px 15px;
            margin-left: 15px;
            cursor: pointer;
        }

        .navbar {
            background-color: #f5f5f5;
            padding: 10px;
            text-align: center;
            border-bottom: 1px solid #ddd;
        }

        .nav-item {
            padding: 5px 15px;
            margin: 0 5px;
            text-decoration: none;
            color: #333;
        }
.nav-item:hover {
    color: #cc0000;
}

        .student-info-container {
            background-color: #f8f8f8;
            padding: 25px;
            margin: 20px 0;
            border: 1px solid #ddd;
            border-radius: 4px;
        }

        .info-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 20px;
        }

        .info-item {
            display: flex;
            gap: 15px;
        }

        .info-label {
            font-weight: bold;
            min-width: 150px;
            color: #666;
        }

        .info-value {
            color: #333;
        }
        /* Updated section title styles */
        .section-title {
            font-size: 1.5rem;
            font-weight: bold;
            color: #333;
            margin: 25px 0 15px 0;
            padding: 0;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .section-title i {
            color: #cc0000;
        }

        /* Grid view styles update */
        .grid-view {
            width: 100%;
            border-collapse: collapse;
            margin: 15px 0;
            background-color: white;
            border: 1px solid #ddd;
        }

        .grid-view th {
            background-color: #cc0000;
            color: white;
            padding: 12px;
            text-align: left;
            font-weight: 600;
        }

        .grid-view td {
            padding: 12px;
            border-bottom: 1px solid #ddd;
        }

        /* Status badges */
        .status-badge {
            padding: 5px 10px;
            border-radius: 4px;
            font-size: 0.85em;
            font-weight: 500;
            text-align: center;
            display: inline-block;
            min-width: 80px;
        }

        .status-enrolled {
            background-color: #28a745;
            color: white;
        }

        .status-pending {
            background-color: #ffc107;
            color: #000;
        }

        /* Action buttons */
        .action-button {
            padding: 6px 16px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-weight: 500;
            transition: background-color 0.2s;
            min-width: 80px;
        }

        .btn-drop {
            background-color: #dc3545;
            color: white;
        }

        .btn-drop:hover {
            background-color: #c82333;
        }

        /* Add course section */
        .add-course-container {
            margin: 20px 0;
            padding: 20px;
            background-color: #f8f9fa;
            border-radius: 8px;
            border: 1px solid #ddd;
        }

        .course-dropdown {
            padding: 8px 12px;
            border: 1px solid #ddd;
            border-radius: 4px;
            margin-right: 10px;
            min-width: 200px;
        }

        .btn-add {
            background-color: #28a745;
            color: white;
        }

        .btn-add:hover {
            background-color: #218838;
        }

        .container {
            width: 90%;
            margin: 0 auto;
            padding: 20px;
        }

        .section-title {
            color: #cc0000;
            font-size: 24px;
            margin: 30px 0 20px;
            padding-bottom: 10px;
            border-bottom: 2px solid #cc0000;
        }
    </style>
</head>
<body>

    <form id="form1" runat="server">
        <div class="header">
            <div class="logo-container">
                <img src="Inti.png" alt="INTI Logo" />
            </div>
            <div class="user-info">
                <span class="home-icon">⌂</span>
                <asp:Label ID="lblStudentName" runat="server" CssClass="student-name" Text="VOON JUN HAU" />
                <asp:Label ID="lblStudentEmail" runat="server" CssClass="student-id" Text="I21021358" />
            </div>
        </div>

        <div class="navbar">
    <a href="MainPage.aspx" class="nav-item">Home</a>
    <a href="enrollpage.aspx" class="nav-item">Enrollment</a>
    <a href="adddroppage.aspx" class="nav-item">Add / Drop</a>
    <a href="StudentAttendance.aspx" class="nav-item">Attendance</a>
    <a href="Timetable.aspx" class="nav-item">TimeTable</a>
    <a href="paymentpage.aspx" class="nav-item">Payment</a>
    <a href="studentaccount.aspx" class="nav-item">Account</a>
</div>

        <div class="container">
            <div class="student-info-container">
                <h2 class="section-title">Registration Summary</h2>
                <div class="info-grid">
                    <div class="info-item">
                        <span class="info-label">Matriculation No:</span>
                        <asp:Label ID="lblMatricNo" runat="server" CssClass="info-value" />
                    </div>
                    <div class="info-item">
                        <span class="info-label">School:</span>
                        <asp:Label ID="lblSchool" runat="server" CssClass="info-value" />
                    </div>
                    <div class="info-item">
                        <span class="info-label">Student Name:</span>
                        <asp:Label ID="lblStudentName2" runat="server" CssClass="info-value" />
                    </div>
                    <div class="info-item">
                        <span class="info-label">Level:</span>
                        <asp:Label ID="lblLevel" runat="server" CssClass="info-value" />
                    </div>
                    <div class="info-item">
                        <span class="info-label">Session:</span>
                        <asp:Label ID="lblSession" runat="server" CssClass="info-value" />
                    </div>
                    <div class="info-item">
                        <span class="info-label">Program:</span>
                        <asp:Label ID="lblProgram" runat="server" CssClass="info-value" />
                    </div>
                    <div class="info-item">
                        <span class="info-label">Mode of Study:</span>
                        <asp:Label ID="lblModeStudy" runat="server" CssClass="info-value" />
                    </div>
                    <div class="info-item">
                        <span class="info-label">Major:</span>
                        <asp:Label ID="lblMajor" runat="server" CssClass="info-value" />
                    </div>
                    <div class="info-item">
                        <span class="info-label">Year:</span>
                        <asp:Label ID="lblYear" runat="server" CssClass="info-value" />
                    </div>
                    <div class="info-item">
                        <span class="info-label">Semester:</span>
                        <asp:Label ID="lblSemester" runat="server" CssClass="info-value" />
                    </div>
                </div>
            </div>

            <div class="course-management">
                <h2><i class="fas fa-book"></i> Currently Enrolled Courses</h2>
                <asp:GridView ID="gvEnrolledCourses" runat="server" 
                    AutoGenerateColumns="False" 
                    OnRowDeleting="gvEnrolledCourses_RowDeleting" 
                    DataKeyNames="course_id"
                    CssClass="grid-view">
                    <Columns>
                        <asp:BoundField DataField="course_id" HeaderText="Course ID" />
                        <asp:BoundField DataField="course_name" HeaderText="Course Name" />
                        <asp:BoundField DataField="enroll_date" HeaderText="Enrollment Date" DataFormatString="{0:yyyy-MM-dd}" />
                        <asp:TemplateField HeaderText="Status">
                            <ItemTemplate>
                                <span class="course-status status-enrolled">Enrolled</span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Action">
                            <ItemTemplate>
                                <asp:Button runat="server" CommandName="Delete" 
                                    Text="Drop" 
                                    CssClass="button btn-drop" />
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>

                <div class="course-actions">
                    <h2><i class="fas fa-plus-circle"></i> Add More Courses</h2>
                    <asp:DropDownList ID="ddlAvailableCourses" runat="server" CssClass="dropdown-list" />
                    <asp:Button ID="btnAddCourse" runat="server" 
                        Text="Add Course" 
                        OnClick="btnAddCourse_Click" 
                        CssClass="button btn-add" />
                </div>


            <!-- Pending Actions Panel -->
                <asp:Panel ID="pendingActionsPanel" runat="server" Visible="false" CssClass="pending-actions">
                    <h2><i class="fas fa-clock"></i> Pending Actions</h2>
                    
                    <h3>Pending Courses to Add</h3>
                    <asp:GridView ID="gvPendingAdds" runat="server" CssClass="grid-view">
                        <Columns>
                            <asp:BoundField DataField="course_id" HeaderText="Course ID" />
                            <asp:BoundField DataField="course_name" HeaderText="Course Name" />
                            <asp:TemplateField HeaderText="Status">
                                <ItemTemplate>
                                    <span class="course-status status-pending">Pending</span>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>

                    <h3>Pending Courses to Drop</h3>
                    <asp:GridView ID="gvPendingDrops" runat="server" CssClass="grid-view">
                        <Columns>
                            <asp:BoundField DataField="course_id" HeaderText="Course ID" />
                            <asp:BoundField DataField="course_name" HeaderText="Course Name" />
                            <asp:TemplateField HeaderText="Status">
                                <ItemTemplate>
                                    <span class="course-status status-pending">Pending Drop</span>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>

                    <asp:Button ID="btnConfirmActions" runat="server" 
                        Text="Confirm All Actions" 
                        CssClass="button btn-add" 
                        OnClick="btnConfirmActions_Click" />
                </asp:Panel>
            </div>
        </div>

        <div id="notification" class="notification"></div>
    </form>

    <script>
        function showNotification(message) {
            const notification = document.getElementById('notification');
            notification.textContent = message;
            notification.style.display = 'block';
            
            setTimeout(() => {
                notification.style.display = 'none';
            }, 3000);
        }
    </script>
</body>
</html>