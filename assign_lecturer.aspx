<%@ Page Language="C#" AutoEventWireup="true" CodeFile="assign_lecturer.aspx.cs" Inherits="assign_lecturer" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Assign Lecturer to Course</title>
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
        .sidebar-button.active {
            background-color: brown; 
            color: white; 
            font-weight: bold;
            box-shadow: 0 0 5px rgba(0, 0, 0, 0.2);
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
                        <a href="adminpage.aspx" class="sidebar-button">New Course</a>
                        <a href="manageCourses.aspx" class="sidebar-button">Course List</a>

                        <a href="assign_lecturer.aspx" class="sidebar-button active">Assign Lecturer</a>
                        <a href="manageLecturers.aspx" class="sidebar-button">Lecturer List</a>
                        <a href="manageStudent.aspx" class="sidebar-button">Student List</a>

                    </div>
                </div>
                <div>
                    <a href="loginpage.aspx" class="sidebar-button">Logout</a>
                </div>
            </div>
            <div class="content">
                <h2 class="section-title">Assign Lecturer</h2>
                <div class="form-group">
                    <label for="ddlCourses">Select Course:</label>
                    <asp:DropDownList ID="ddlCourses" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlCourses_SelectedIndexChanged">
                        <asp:ListItem Text="Select Course" Value="0"></asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="form-group">
                    <label for="txtLecturerName">Lecturer Name:</label>
                    <asp:TextBox ID="txtLecturerName" runat="server"></asp:TextBox>
                </div>
                <div class="form-group">
                    <asp:Button ID="btnAssignLecturer" runat="server" Text="Assign Lecturer" OnClick="btnAssignLecturer_Click" />
                </div>
            </div>
        </div>
    </form>
</body>
</html>