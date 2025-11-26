<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Timetable.aspx.cs" Inherits="Timetable" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Your Timetable</title>
    <style>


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

        .content {
            padding: 20px;
        }

        .gridview-style {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 20px;
        }

        .gridview-style th {
            background-color: #f8f8f8;
            padding: 8px;
            border: 1px solid #ddd;
            text-align: left;
        }

        .gridview-style td {
            padding: 8px;
            border: 1px solid #ddd;
        }

        .timetable {
            width: 100%;
            border-collapse: collapse;
            table-layout: fixed;
        }

        .timetable th, .timetable td {
            border: 1px solid #ddd;
            padding: 5px;
            text-align: center;
            font-size: 12px;
            height: 30px;
        }

        .timetable th {
            background-color: #f8f8f8;
        }

        .course-cell {
            background-color: #e3f2fd;
            padding: 3px;
        }

        .course-code {
            font-weight: bold;
            display: block;
        }

        .course-type {
            color: #666;
            font-size: 11px;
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
                <div class="home-icon">⌂</div>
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

        <div class="content">
            <h2>Your Enrolled Courses</h2>
            <asp:GridView ID="gvTimetable" runat="server" AutoGenerateColumns="False" CssClass="gridview-style">
    <Columns>
        <asp:BoundField DataField="course_id" HeaderText="Course ID" />
        <asp:BoundField DataField="course_name" HeaderText="Course Name" />
        <asp:BoundField DataField="course_section" HeaderText="Section" />
        <asp:BoundField DataField="course_credithours" HeaderText="Credit Hours" />
        <asp:BoundField DataField="lecturer_name" HeaderText="Lecturer" />
        <asp:BoundField DataField="course_start" HeaderText="Start Time" />
        <asp:BoundField DataField="course_end" HeaderText="End Time" />
        <asp:BoundField DataField="course_day" HeaderText="Day" />
    </Columns>
</asp:GridView>

            <h2>Weekly Schedule</h2>
            <div style="overflow-x: auto;">
                <table class="timetable">
                    <tr>
                        <th style="width: 80px;">Time</th>
                        <th>Monday</th>
                        <th>Tuesday</th>
                        <th>Wednesday</th>
                        <th>Thursday</th>
                        <th>Friday</th>
                        <th>Saturday</th>
                        <th>Sunday</th>
                    </tr>
                    <asp:Repeater ID="TimeTableRepeater" runat="server">
                        <ItemTemplate>
                            <tr>
                                <td><%# Container.DataItem %></td>
                                <td><%# GetCourseForTimeSlot(Container.DataItem.ToString(), "Monday") %></td>
                                <td><%# GetCourseForTimeSlot(Container.DataItem.ToString(), "Tuesday") %></td>
                                <td><%# GetCourseForTimeSlot(Container.DataItem.ToString(), "Wednesday") %></td>
                                <td><%# GetCourseForTimeSlot(Container.DataItem.ToString(), "Thursday") %></td>
                                <td><%# GetCourseForTimeSlot(Container.DataItem.ToString(), "Friday") %></td>
                                <td><%# GetCourseForTimeSlot(Container.DataItem.ToString(), "Saturday") %></td>
                                <td><%# GetCourseForTimeSlot(Container.DataItem.ToString(), "Sunday") %></td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                </table>
            </div>
        </div>
    </form>
</body>
</html>