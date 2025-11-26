<%@ Page Language="C#" AutoEventWireup="true" CodeFile="enrollpage.aspx.cs" Inherits="Enroll" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Course Enrollment - INTI</title>
    <script type="text/javascript">
    function closeWarning() {
        document.getElementById('warningPanel').style.display = 'none';
    }
    </script>
    <style>
        .container {
            width: 90%;
            margin: 0 auto;
            padding: 20px;
        }

        .course-selector {
            background-color: #f5f5f5;
            padding: 20px;
            border-radius: 4px;
            margin-bottom: 30px;
            border: 1px solid #e0e0e0;
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .course-selector select {
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 4px;
            min-width: 200px;
        }

        .inti-table-container {
            margin: 20px 0;
            font-family: Arial, sans-serif;
            background: white;
            border-radius: 4px;
            overflow: hidden;
        }

        .inti-course-table {
            width: 100%;
            border-collapse: collapse;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
        }

        .inti-course-table th {
            background-color: #cc0000;
            color: white;
            padding: 12px 15px;
            text-align: left;
            font-weight: 600;
            border: 1px solid #cc0000;
        }

        .inti-course-table td {
            padding: 12px 15px;
            border: 1px solid #e0e0e0;
            color: #333;
        }

        .inti-course-table tr:nth-child(even) {
            background-color: #f8f8f8;
        }

        .inti-course-table tr:hover {
            background-color: #fff5f5;
        }

        .btn {
            padding: 8px 15px;
            border-radius: 4px;
            cursor: pointer;
            border: none;
            font-weight: 500;
            transition: background-color 0.2s;
        }

        .btn-add {
            background-color: #cc0000;
            color: white;
        }

        .btn-add:hover {
            background-color: #990000;
        }

        .btn-remove {
            background-color: #cc0000;
            color: white;
            padding: 6px 12px;
        }

        .btn-remove:hover {
            background-color: #990000;
        }

        .btn-enroll {
            background-color: #cc0000;
            color: white;
            font-size: 16px;
            padding: 12px 24px;
            margin-top: 20px;
            display: inline-block;
        }

        .btn-enroll:hover {
            background-color: #990000;
        }

        .total-courses {
            margin: 15px 0;
            font-weight: bold;
            color: #333;
            font-size: 16px;
        }

        /* Existing header and navigation styles remain the same */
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

        .student-name {
            font-weight: bold;
            display: block;
            color: #333;
        }

        .student-id {
            color: #666;
            display: block;
        }

        .navbar {
            background-color: #f5f5f5;
            padding: 10px;
            text-align: center;
            border-bottom: 1px solid #ddd;
        }

        .nav-item {
            padding: 8px 15px;
            margin: 0 5px;
            text-decoration: none;
            color: #333;
            transition: color 0.2s;
            font-weight: 500;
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

        .section-title {
            color: #cc0000;
            font-size: 24px;
            margin: 30px 0 20px;
            padding-bottom: 10px;
            border-bottom: 2px solid #cc0000;
        }

        .inti-table-header {
            background-color: #f5f5f5;
            padding: 15px;
            border: 1px solid #e0e0e0;
            border-bottom: none;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .inti-table-title {
            color: #cc0000;
            font-size: 18px;
            font-weight: bold;
            margin: 0;
        }

    .warning-panel {
        position: fixed;
        top: 20px;
        left: 50%;
        transform: translateX(-50%);
        z-index: 1000;
        background-color: #fff3cd;
        border: 1px solid #ffeeba;
        border-radius: 4px;
        padding: 15px;
        box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        animation: slideDown 0.3s ease-out;
        max-width: 600px;
        width: 90%;
    }

    .warning-content {
        display: flex;
        align-items: center;
        gap: 10px;
    }

    .warning-icon {
        font-size: 24px;
    }

    .warning-text {
        color: #856404;
        flex-grow: 1;
        line-height: 1.5;
    }

    .close-warning {
        background: none;
        border: none;
        color: #856404;
        font-size: 20px;
        cursor: pointer;
        padding: 0 5px;
    }

    .close-warning:hover {
        color: #553d03;
    }

    @keyframes slideDown {
        from {
            transform: translate(-50%, -100%);
            opacity: 0;
        }
        to {
            transform: translate(-50%, 0);
            opacity: 1;
        }
    }
    </style>
</head>
<body>
    <div id="warningPanel" runat="server" visible="false" class="warning-panel">
    <div class="warning-content">
        <span class="warning-icon">⚠️</span>
        <asp:Label ID="lblWarningMessage" runat="server" CssClass="warning-text"></asp:Label>
        <button type="button" class="close-warning" onclick="closeWarning()">×</button>
    </div>
</div>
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

            <h2 class="section-title">Course Enrollment</h2>
            
            <div class="course-selector">
                <asp:Label runat="server" Text="Select Course: " AssociatedControlID="ddlCourses"></asp:Label>
                <asp:DropDownList ID="ddlCourses" runat="server"></asp:DropDownList>
                <asp:Button ID="btnAddCourse" runat="server" Text="Add Course" 
                    OnClick="btnAddCourse_Click" CssClass="btn btn-add" />
            </div>

            <asp:Label ID="lblTotalCourses" runat="server" CssClass="total-courses"></asp:Label>

            <asp:Panel ID="courseTable" runat="server" Visible="false" CssClass="inti-table-container">
                <div class="inti-table-header">
                    <h3 class="inti-table-title">Selected Courses</h3>
                </div>
                <asp:GridView ID="gvSelectedCourses" runat="server" CssClass="inti-course-table" 
                    AutoGenerateColumns="False" OnRowCommand="gvSelectedCourses_RowCommand">
                    <Columns>
                        <asp:BoundField DataField="course_id" HeaderText="Course ID" />
                        <asp:BoundField DataField="course_name" HeaderText="Course Name" />
                        <asp:BoundField DataField="course_section" HeaderText="Section" />
                        <asp:BoundField DataField="course_credithours" HeaderText="Credit Hour" />
                        <asp:TemplateField HeaderText="Actions">
                            <ItemTemplate>
                                <asp:Button runat="server" Text="Remove" 
                                    CommandName="RemoveCourse" 
                                    CommandArgument="<%# Container.DataItemIndex %>"
                                    CssClass="btn btn-remove" />
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </asp:Panel>

            <div style="margin-top: 20px; text-align: center;">
                <asp:Button ID="btnEnroll" runat="server" Text="Enroll in Selected Courses" 
                    OnClick="btnEnroll_Click" CssClass="btn btn-enroll" Visible="false"
                    OnClientClick="return confirm('Are you sure you want to enroll in these courses?');" />
            </div>
        </div>
    </form>
</body>
</html>