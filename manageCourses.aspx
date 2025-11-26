<%@ Page Language="C#" AutoEventWireup="true" CodeFile="manageCourses.aspx.cs" Inherits="manageCourses" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Manage Course</title>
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
    width: 100%; /* Adjust table width */
    margin: 0 auto; /* Center the table */
    border-collapse: collapse; /* Remove extra spacing between cells */
    font-size: 15px; /* Smaller text size */
    table-layout: fixed; /* Consistent column width */
}

.courses-table th, .courses-table td {
    padding: 5px 10px; /* Reduce padding for cells */
    text-align: center; /* Center align text */
    border: 1px solid #ddd; /* Add light border */
    word-wrap: break-word; /* Prevent overflow of text */
}

.courses-table th {
    background-color: #f4f4f4; /* Light background for headers */
    font-weight: bold;
}

.courses-table td {
    vertical-align: middle;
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
                        <a href="manageCourses.aspx" class="sidebar-button active">Course List</a>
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
                <h1 class="section-title">Manage Course</h1>
                                <h2>Course List</h2>

<div class="grid-container">
    <div class="grid-item">

<asp:GridView ID="gridCourses" runat="server" AutoGenerateColumns="False" DataKeyNames="course_id"
    OnRowEditing="gridCourses_RowEditing" OnRowUpdating="gridCourses_RowUpdating"
 OnRowCancelingEdit="gridCourses_RowCancelingEdit"
    CssClass="courses-table">
    <Columns>
        <asp:BoundField DataField="course_id" HeaderText="Course ID" ReadOnly="True" />
        <asp:TemplateField HeaderText="Course Name">
            <ItemTemplate>
                <%# Eval("course_name") %>
            </ItemTemplate>
            <EditItemTemplate>
                <asp:TextBox ID="txtCourseName" runat="server" Text='<%# Bind("course_name") %>' />
            </EditItemTemplate>
        </asp:TemplateField>
        <asp:TemplateField HeaderText="Section">
            <ItemTemplate>
                <%# Eval("course_section") %>
            </ItemTemplate>
            <EditItemTemplate>
                <asp:TextBox ID="txtCourseSection" runat="server" Text='<%# Bind("course_section") %>' />
            </EditItemTemplate>
        </asp:TemplateField>
        <asp:TemplateField HeaderText="Credit Hours">
            <ItemTemplate>
                <%# Eval("course_credithours") %>
            </ItemTemplate>
            <EditItemTemplate>
                <asp:TextBox ID="txtCourseCreditHours" runat="server" Text='<%# Bind("course_credithours") %>' />
            </EditItemTemplate>
        </asp:TemplateField>
        <asp:TemplateField HeaderText="Course Price">
            <ItemTemplate>
                <%# Eval("course_price") %>
            </ItemTemplate>
            <EditItemTemplate>
                <asp:TextBox ID="txtCoursePrice" runat="server" Text='<%# Bind("course_price") %>' />
            </EditItemTemplate>
        </asp:TemplateField>
        <asp:TemplateField HeaderText="Start Date">
            <ItemTemplate>
                <%# Eval("course_start") %>
            </ItemTemplate>
            <EditItemTemplate>
                <asp:TextBox ID="txtCourseStart" runat="server" Text='<%# Bind("course_start") %>' />
            </EditItemTemplate>
        </asp:TemplateField>
        <asp:TemplateField HeaderText="End Date">
            <ItemTemplate>
                <%# Eval("course_end") %>
            </ItemTemplate>
            <EditItemTemplate>
                <asp:TextBox ID="txtCourseEnd" runat="server" Text='<%# Bind("course_end") %>' />
            </EditItemTemplate>
        </asp:TemplateField>
        <asp:TemplateField HeaderText="Course Day">
            <ItemTemplate>
                <%# Eval("course_day") %>
            </ItemTemplate>
            <EditItemTemplate>
                <asp:DropDownList ID="ddlCourseDay" runat="server" SelectedValue='<%# Bind("course_day") %>'>
                    <asp:ListItem Value="Monday">Monday</asp:ListItem>
                    <asp:ListItem Value="Tuesday">Tuesday</asp:ListItem>
                    <asp:ListItem Value="Wednesday">Wednesday</asp:ListItem>
                    <asp:ListItem Value="Thursday">Thursday</asp:ListItem>
                    <asp:ListItem Value="Friday">Friday</asp:ListItem>
                </asp:DropDownList>
            </EditItemTemplate>
        </asp:TemplateField>
        <asp:CommandField ShowEditButton="True"  />

    </Columns>
</asp:GridView>


    </div>
</div>

                    </div>
                </div>

    </form>
</body>

</html>
