<%@ Page Language="C#" AutoEventWireup="true" CodeFile="LecturerCoursesPage.aspx.cs" Inherits="LecturerCoursesPage" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style>
                /* Header Styles */
        header {
            background-color: #3F51B5;
            color: #fff;
            padding: 20px;
            text-align: center;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
        }

        header h1 {
            margin: 0;
            font-size: 24px;
            font-weight: 600;
        }

        /* Container Styles */
        .container {
            display: flex;
            min-height: calc(100vh - 64px);
        }

        /* Sidebar Styles */
        nav {
            background-color: #fff;
            width: 300px;
            padding: 20px;
            box-shadow: 2px 0 5px rgba(0, 0, 0, 0.1);
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        nav .logo {
            display: block;
            margin-bottom: 20px;
        }

        nav .logo img {
            max-width: 300px;
        }

        nav ul {
            list-style-type: none;
            padding: 0;
            margin: 0;
        }

        nav li a {
            display: block;
            color: #333;
            text-decoration: none;
            padding: 10px 15px;
            border-radius: 4px;
            transition: background-color 0.3s;
        }

        nav li a:hover {
            background-color: #f0f0f0;
        }

        nav li a.active {
            background-color: #3F51B5;
            color: #fff;
        }

        nav .logout-button {
            display: block;
            padding: 10px 15px;
            background-color: #E53935;
            color: #fff;
            text-decoration: none;
            border-radius: 4px;
            transition: background-color 0.3s;
        }

        nav .logout-button:hover {
            background-color: #C62828;
        }

        /* Main Content Styles */
        main {
            flex-grow: 1;
            padding: 30px;
        }

        h2 {
            color: #3F51B5;
            font-size: 20px;
            font-weight: 600;
            margin-top: 0;
        }

        .form-group {
            margin-bottom: 20px;
        }

        label {
            display: block;
            font-weight: 600;
            color: #333;
            margin-bottom: 5px;
        }

        select,
        button {
            width: 100%;
            padding: 10px 15px;
            font-size: 16px;
            border: 1px solid #ccc;
            border-radius: 4px;
            background-color: #fff;
            transition: border-color 0.3s;
        }

        select:focus,
        button:focus {
            outline: none;
            border-color: #3F51B5;
        }

        button {
            background-color: #3F51B5;
            color: #fff;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        button:hover {
            background-color: #303F9F;
        }





        /* GridView Styles */
        .table {
            width: 100%;
            border-collapse: collapse;
            font-size: 14px;
        }
        .table th, .table td {
            padding: 10px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }
        .table th {
            background-color: #f0f0f0;
            font-weight: 600;
        }
        .table tr:hover {
            background-color: #f5f5f5;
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

    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <nav>
                <div>
                    <div class="logo">
                        <img src="inti.png" alt="Inti Logo">
                    </div>
                <ul>
                    <li><a href="LecturerCoursesPage.aspx"class="active">Courses</a></li> 
                    <li><a href="LecturerStudent.aspx">Student List</a></li> 
                    <li><a href="LecturerQRGenerate.aspx">Generate QR Code</a></li>
                    <li><a href="LecturerProfile.aspx">Profile</a></li> 

                </ul>
                </div>
                <a href="loginpage.aspx" class="logout-button">Logout</a>

            </nav>

            <main>
                <h2>Your Course Detail</h2>
                <asp:GridView ID="gvCourses" runat="server" AutoGenerateColumns="False" 
                    CssClass="table" EmptyDataText="No courses found for this lecturer">
                    <Columns>
                        <asp:BoundField DataField="course_id" HeaderText="Course ID" SortExpression="course_id" />
                        <asp:BoundField DataField="course_name" HeaderText="Course Name" SortExpression="course_name" />
                        <asp:BoundField DataField="course_section" HeaderText="Section" SortExpression="course_section" />
                        <asp:BoundField DataField="course_credithours" HeaderText="Credit Hours" SortExpression="course_credithours" />
                        <asp:BoundField DataField="course_start" HeaderText="Start Time" SortExpression="course_start" />
                        <asp:BoundField DataField="course_end" HeaderText="End Time" SortExpression="course_end" />
                        <asp:BoundField DataField="course_day" HeaderText="Day" SortExpression="course_day" />
                    </Columns>
                </asp:GridView>

                        <h2>&nbsp;</h2>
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

    </form>
</body>
</html>