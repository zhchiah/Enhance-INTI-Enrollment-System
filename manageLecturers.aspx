<%@ Page Language="C#" AutoEventWireup="true" CodeFile="manageLecturers.aspx.cs" Inherits="manageLecturers" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Manage Lecturers</title>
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

                        <a href="assign_lecturer.aspx" class="sidebar-button">Assign Lecturer</a>
                        <a href="manageLecturers.aspx" class="sidebar-button active">Lecturer List</a>
                        <a href="manageStudent.aspx" class="sidebar-button">Student List</a>

                    </div>
                </div>
                <div>
                    <a href="loginpage.aspx" class="sidebar-button">Logout</a>
                </div>
            </div>
            <div class="content">
                <h1 class="section-title">Manage Lecturer</h1>
                <!-- Display Lecturers -->
                <h2>Lecturers List</h2>
                <table class="courses-table">

                    <tbody>

<asp:GridView 
    ID="gridLecturers" 
    runat="server" 
    AutoGenerateColumns="False" 
    DataKeyNames="lecturer_id"
    OnRowEditing="gridLecturers_RowEditing" 
    OnRowUpdating="gridLecturers_RowUpdating"
    OnRowCancelingEdit="gridLecturers_RowCancelingEdit" 
    CssClass="courses-table">
    <Columns>
        <asp:TemplateField HeaderText="Lecturer Name">
            <ItemTemplate>
                <%# Eval("lecturer_name") %>
            </ItemTemplate>
            <EditItemTemplate>
                <asp:TextBox 
                    ID="txtLecturerName" 
                    runat="server" 
                    CssClass="form-control" 
                    Text='<%# Eval("lecturer_name") %>'></asp:TextBox>
            </EditItemTemplate>
        </asp:TemplateField>

        <asp:TemplateField HeaderText="Course ID">
            <EditItemTemplate>
                <asp:TextBox 
                    ID="txtCourseId" 
                    runat="server" 
                    Text='<%# Bind("course_id") %>' 
                    CssClass="input-course-id" />
            </EditItemTemplate>
            <ItemTemplate>
                <span class="text-course-id"><%# Eval("course_id") %></span>
            </ItemTemplate>
            <HeaderStyle CssClass="header-course-id" />
        </asp:TemplateField>

        <asp:TemplateField HeaderText="Course Name">
            <ItemTemplate>
                <%# Eval("course_name") %>
            </ItemTemplate>
            <EditItemTemplate>
                <asp:TextBox 
                    ID="txtCourseName" 
                    runat="server" 
                    Text='<%# Eval("course_name") %>' 
                    CssClass="form-control" />
            </EditItemTemplate>
        </asp:TemplateField>

        <asp:TemplateField HeaderText="Lecturer Email">
            <ItemTemplate>
                <%# Eval("lecturer_email") %>
            </ItemTemplate>
            <EditItemTemplate>
                <asp:TextBox 
                    ID="txtLecturerEmail" 
                    runat="server" 
                    CssClass="form-control" 
                    Text='<%# Eval("lecturer_email") %>'></asp:TextBox>
            </EditItemTemplate>
        </asp:TemplateField>

        <asp:TemplateField HeaderText="Password">
            <ItemTemplate>
                <asp:Label 
                    ID="lblPassword" 
                    runat="server" 
                    Text='<%# Eval("lecturer_password") %>' 
                    CssClass="form-control"></asp:Label>
            </ItemTemplate>
            <EditItemTemplate>
                <asp:TextBox 
                    ID="txtLecturerPassword" 
                    runat="server" 
                    CssClass="form-control" 
                    Text='<%# Eval("lecturer_password") %>'></asp:TextBox>
            </EditItemTemplate>
        </asp:TemplateField>

        <asp:CommandField ShowEditButton="True" ShowCancelButton="True" />

    </Columns>
</asp:GridView>

                    </tbody>
                </table>
            </div>
        </div>
    </form>
</body>
</html>