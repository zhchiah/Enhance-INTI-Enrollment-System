<%@ Page Language="C#" AutoEventWireup="true" CodeFile="LecturerStudent.aspx.cs" Inherits="LecturerStudent" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Lecturer Student Attendance</title>
    <!-- SweetAlert2 CSS and JS -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/limonte-sweetalert2/11.7.5/sweetalert2.min.css" rel="stylesheet" />
    <script src="https://cdnjs.cloudflare.com/ajax/libs/limonte-sweetalert2/11.7.5/sweetalert2.all.min.js"></script>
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
        .main-content {
            flex-grow: 1;
            padding: 30px;
        }

        h2 {
            color: #3F51B5;
            font-size: 20px;
            font-weight: 600;
            margin-bottom: 20px;
        }

        .form-row {
            display: flex;
            flex-direction: row;
            align-items: flex-end;
            gap: 15px;
            margin-bottom: 20px;
            max-width: 100%;
        }

        .form-group {
            margin-bottom: 0;
            flex: 1;
            min-width: 200px;
            max-width: 250px;
        }

        .button-group {
            margin: 0;
            min-width: 150px;
        }

        .form-group label {
            display: block;
            font-weight: 600;
            color: #333;
            margin-bottom: 8px;
        }

        .form-control {
            width: 100%;
            padding: 10px 15px;
            font-size: 16px;
            border: 1px solid #ccc;
            border-radius: 4px;
            background-color: #fff;
            transition: border-color 0.3s;
            height: 42px;
            box-sizing: border-box;
        }

        /* Enhanced button styles */
        .btn-primary {
            height: 42px;
            margin-top: 0;
            display: flex;
            align-items: center;
            justify-content: center;
            background-color: #3F51B5;
            color: white;
            font-weight: 500;
            font-size: 16px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .btn-primary:hover {
            background-color: #303F9F;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
            transform: translateY(-1px);
        }

        .btn-primary:active {
            background-color: #283593;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
            transform: translateY(0);
        }

        .btn-primary:focus {
            outline: none;
            box-shadow: 0 0 0 3px rgba(63, 81, 181, 0.3);
        }

        .form-control:focus {
            outline: none;
            border-color: #3F51B5;
        }


        /* GridView Styles */
        .grid-view {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
            background-color: #fff;
            box-shadow: 0 1px 3px rgba(0,0,0,0.2);
        }

        .grid-view th {
            background-color: #3F51B5;
            color: white;
            padding: 12px;
            text-align: left;
        }

        .grid-view td {
            padding: 12px;
            border-bottom: 1px solid #ddd;
        }

        .grid-view tr:hover {
            background-color: #f5f5f5;
        }
    </style>

    <script type="text/javascript">
        function showMessage(title, message, type) {
            Swal.fire({
                title: title,
                text: message,
                icon: type,
                confirmButtonText: 'OK',
                confirmButtonColor: '#3F51B5'
            });
        }
    </script>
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
                        <li><a href="LecturerCoursesPage.aspx">Courses</a></li>
                        <li><a href="LecturerStudent.aspx" class="active">Student List</a></li>
                        <li><a href="LecturerQRGenerate.aspx">Generate QR Code</a></li>
                        <li><a href="LecturerProfile.aspx">Profile</a></li>
                    </ul>
                </div>
                <a href="loginpage.aspx" class="logout-button">Logout</a>
            </nav>

            <div class="main-content">
                <h2>Attendance for Your Course</h2>

                <div class="form-row">
                    <div class="form-group">
                        <asp:Label ID="lblDate" runat="server" Text="Select Date:"></asp:Label>
                        <asp:TextBox ID="txtDate" runat="server" TextMode="Date" CssClass="form-control"></asp:TextBox>
                    </div>

                    <div class="form-group">
                        <asp:Label ID="lblCourse" runat="server" Text="Select Course:"></asp:Label>
                        <asp:DropDownList ID="ddlCourse" runat="server" CssClass="form-control" AutoPostBack="true">
                        </asp:DropDownList>
                    </div>
                    <div class="form-group button-group">
                        <asp:Button ID="btnFilter" runat="server" Text="View Attendance" 
                                  OnClick="btnFilter_Click" CssClass="btn-primary" />
                    </div>
                </div>

                <asp:GridView ID="gvAttendance" runat="server" AutoGenerateColumns="false" 
                            CssClass="grid-view">
                    <Columns>
                        <asp:BoundField DataField="StudentId" HeaderText="Student ID" />
                        <asp:BoundField DataField="AttendanceDate" HeaderText="Date" DataFormatString="{0:yyyy-MM-dd}" />
                        <asp:BoundField DataField="CourseName" HeaderText="Course" />
                        <asp:BoundField DataField="AttendanceStatus" HeaderText="Status" />
                    </Columns>
                    <EmptyDataTemplate>
                        <div style="padding: 20px; text-align: center; color: #666;">
                            No attendance records found.
                        </div>
                    </EmptyDataTemplate>
                </asp:GridView>
            </div>
        </div>
    </form>
</body>
</html>
