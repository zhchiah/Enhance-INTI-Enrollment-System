<%@ Page Language="C#" AutoEventWireup="true" CodeFile="CourseHistoryManager.aspx.cs" Inherits="CourseHistoryManager" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Course History</title>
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
            <a href="account.aspx" class="nav-item">Account</a>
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

            <h2 class="section-title">Add / Drop History</h2>

            <div class="inti-table-header">
                <h3 class="inti-table-title">Filter Course History</h3>
                <asp:Label ID="lblFilter" runat="server" Text="Filter by Date: " />
                <asp:TextBox ID="txtStartDate" runat="server" TextMode="Date" CssClass="filter-input"></asp:TextBox>
                <asp:Label ID="lblTo" runat="server" Text="to" CssClass="filter-label"></asp:Label>
                <asp:TextBox ID="txtEndDate" runat="server" TextMode="Date" CssClass="filter-input"></asp:TextBox>
                <asp:Button ID="btnFilter" runat="server" Text="Filter" CssClass="btn btn-add" OnClick="btnFilter_Click" />
            </div>

            <div class="inti-table-container">
                <table class="inti-course-table">
                    <thead>
                        <tr>
                            <th>Course Name</th>
                            <th>Action Type</th>
                            <th>Action Date</th>
                        </tr>
                    </thead>
                    <tbody>
                        <asp:Repeater ID="rptrCourseHistory" runat="server">
                            <ItemTemplate>
                                <tr>
                                    <td><%# Eval("course_name") %></td>
                                    <td><%# Eval("action_type") %></td>
                                    <td><%# Eval("action_date", "{0:yyyy-MM-dd HH:mm:ss}") %></td>
                                </tr>
                            </ItemTemplate>
                        </asp:Repeater>
                    </tbody>
                </table>
            </div>
        </div>
    </form>
</body>
</html>