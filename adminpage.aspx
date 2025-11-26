<%@ Page Language="C#" AutoEventWireup="true" CodeFile="adminpage.aspx.cs" Inherits="adminpage" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Admin Page - Manage Courses</title>
    <style>


        .container {
            display: flex;
            height: 100vh;
        }

        .sidebar {
            width: 250px;
            background-color: #333;
            color: #fff;
            padding: 20px;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .sidebar h1 {
            margin-top: 0;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .sidebar h1 img {
            max-width: 100px;
            margin-right: 10px;
        }

        .sidebar-content {
            display: flex;
            flex-direction: column;
        }

        .sidebar-button {
            display: block;
            color: #fff;
            text-decoration: none;
            padding: 10px;
            border-radius: 3px;
            transition: background-color 0.3s;
            margin-bottom: 10px;
        }

        .sidebar-button:hover {
            background-color: #444;
        }

        .sidebar-button.active {
            background-color: brown; 
            color: white; 
            font-weight: bold;
            box-shadow: 0 0 5px rgba(0, 0, 0, 0.2);
        }

        .content {
            flex-grow: 1;
            padding: 20px;
        }

        .content h1 {
            margin-top: 0;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            font-weight: bold;
        }

        .form-group input,
        .form-group select {
            width: 100%;
            padding: 5px;
            border: 1px solid #ccc;
            border-radius: 3px;
        }

        .form-group button {
            background-color: #4CAF50;
            color: #fff;
            padding: 10px 20px;
            border: none;
            border-radius: 3px;
            cursor: pointer;
        }

        .grid-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            grid-gap: 20px;
        }

        .grid-item {
            background-color: #fff;
            padding: 20px;
            border-radius: 3px;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
        }

        .courses-table {
            width: 100%;
            border-collapse: collapse;
            background-color: #fff;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
        }

        .courses-table th,
        .courses-table td {
            padding: 10px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }

        .courses-table th {
            background-color: #f2f2f2;
        }

        .courses-table tr:hover {
            background-color: #f5f5f5;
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
        <div class="container">
            <div class="sidebar">
                <div>
                    <h1><img src="inti_lg.png" alt="INTI Logo"> INTI Admin</h1>
                    <div class="sidebar-content">
                        <a href="adminpage.aspx" class="sidebar-button active" >New Course</a>
                        <a href="manageCourses.aspx" class="sidebar-button">Course List</a>

                        <a href="assign_lecturer.aspx" class="sidebar-button">Assign Lecturer</a>
                        <a href="manageLecturers.aspx" class="sidebar-button">Lecturer List</a>
                        <a href="manageStudent.aspx" class="sidebar-button">Student List</a>

                    </div>
                </div>
                <div>
                    <a href="loginpage.aspx" class="sidebar-button">Logout</a>
                </div>
            </div>
            <div class="content">
                <h2 class="section-title">Add New Course</h2>
                <!-- Add New Course -->
                <div class="grid-container">
                    <div class="grid-item">
                        <div class="form-group">
                            <label for="txtCourseId">Course ID:</label>
                            <asp:TextBox ID="txtCourseId" runat="server"></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <label for="txtCourseName">Course Name:</label>
                            <asp:TextBox ID="txtCourseName" runat="server"></asp:TextBox>
                        </div>

<div class="form-group">
    <label for="txtCourseSection">Course Section:</label>
    <asp:TextBox ID="txtCourseSection" runat="server"></asp:TextBox>
</div>
<div class="form-group">
    <label for="txtCreditHours">Credit Hours:</label>
    <asp:TextBox ID="txtCreditHours" runat="server"></asp:TextBox>
</div>

                        <div class="form-group">
                            <label for="txtCoursePrice">Course Price:</label>
                            <asp:TextBox ID="txtCoursePrice" runat="server"></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <label for="txtCourseStart">Start Date:</label>
                            <asp:TextBox ID="txtCourseStart" runat="server"></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <label for="txtCourseEnd">End Date:</label>
                            <asp:TextBox ID="txtCourseEnd" runat="server"></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <asp:Label ID="lblCourseDay" runat="server" Text="Course Day:"></asp:Label>
                            <asp:DropDownList ID="ddlCourseDay" runat="server">
                                <asp:ListItem Value="Monday">Monday</asp:ListItem>
                                <asp:ListItem Value="Tuesday">Tuesday</asp:ListItem>
                                <asp:ListItem Value="Wednesday">Wednesday</asp:ListItem>
                                <asp:ListItem Value="Thursday">Thursday</asp:ListItem>
                                <asp:ListItem Value="Friday">Friday</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                        <div class="form-group">
                            <asp:Button ID="btnAddCourse" runat="server" Text="Add Course" OnClick="btnAddCourse_Click" />
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </form>
</body>