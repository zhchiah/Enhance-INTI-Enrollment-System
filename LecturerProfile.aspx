<%@ Page Language="C#" AutoEventWireup="true" CodeFile="LecturerProfile.aspx.cs" Inherits="LecturerProfile" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Lecturer Profile</title>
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
        .form-group {
            margin-bottom: 20px;
        }

        input, button {
            width: 100%;
            padding: 10px 15px;
            font-size: 16px;
            border: 1px solid #ccc;
            border-radius: 4px;
            background-color: #fff;
            transition: border-color 0.3s;
        }
        input:focus, button:focus {
            outline: none;
            border-color: #004d99;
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
        button {
            background-color: #004d99;
            color: #fff;
            cursor: pointer;
            transition: background-color 0.3s;
        }
        button:hover {
            background-color: #003366;
        }
    .logout-btn {
        background-color: #e74c3c;
        color: #fff;
        border: none;
        border-radius: 4px;
        padding: 10px 15px;
        font-size: 16px;
        cursor: pointer;
        transition: background-color 0.3s;
    }

    .logout-btn:hover {
        background-color: #c0392b;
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
                    <li><a href="LecturerCoursesPage.aspx">Courses</a></li> 
                    <li><a href="LecturerStudent.aspx">Student List</a></li> 
                    <li><a href="LecturerQRGenerate.aspx">Generate QR Code</a></li>
                    <li><a href="LecturerProfile.aspx" class="active">Profile</a></li> 
                </ul>
                </div>
                <a href="loginpage.aspx" class="logout-button">Logout</a>
            </nav>
            <main>
                <h2>Lecturer Profile</h2>
                <div class="form-group">
                    <label for="txtName">Name:</label>
                    <asp:TextBox ID="txtName" runat="server" Text='<%# Bind("lecturer_name") %>'></asp:TextBox>
                </div>
                <div class="form-group">
                    <label for="txtEmail">Email:</label>
                    <asp:TextBox ID="txtEmail" runat="server" Text='<%# Bind("lecturer_email") %>'></asp:TextBox>
                </div>

                <div class="form-group">
                    <asp:Button ID="btnSave" runat="server" Text="Save" OnClick="btnSave_Click" />
                </div>
            </main>
        </div>
    </form>
</body>
</html>
