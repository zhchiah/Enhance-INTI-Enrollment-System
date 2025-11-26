<%@ Page Language="C#" AutoEventWireup="true" CodeFile="LecturerQRGenerate.aspx.cs" Inherits="LecturerQRGenerate" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Generate Attendance QR Code</title>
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

        #imgQRCode {
            max-width: 100%;
            height: auto;
            display: block;
            margin-top: 20px;
            border-radius: 4px;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
        }
/* Center align text and elements */
.text-center {
    text-align: center; /* Centers inline elements */
}

img {
    display: block; /* Ensures image behaves as a block element */
    margin: 0 auto; /* Centers the image horizontally */
}


/* Optional: Add custom styles for better appearance */
.form-control {
    display: inline-block; /* Ensures the TextBox doesn't stretch */
    width: auto; /* Adjust the width to fit content */
    margin-top: 8px; /* Add some space below the label */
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
                        <li><a href="LecturerQRGenerate.aspx" class="active">Generate QR Code</a></li>
                        <li><a href="LecturerProfile.aspx">Profile</a></li>
                    </ul>
                </div>
                <a href="loginpage.aspx" class="logout-button">Logout</a>
            </nav>
            <main>
                <asp:Label ID="lblMessage" runat="server" ForeColor="Red" Visible="false" />
                <h2>Generate Attendance QR Code</h2>
                <div class="form-group">
                    <asp:Label ID="lblCourse" runat="server" Text="Select Course:"></asp:Label>
                    <asp:DropDownList ID="ddlCourses" runat="server"></asp:DropDownList>
                </div>
<div class="form-group text-center">
    <label for="txtClassDate">Select Class Date:</label>
    <asp:TextBox ID="txtClassDate" runat="server" CssClass="form-control" TextMode="Date" />
</div>

                <div class="form-group text-center">
                    <asp:Button ID="btnGenerateQR" runat="server" Text="Generate QR Code" OnClick="btnGenerateQR_Click" />
                </div>
<div class="form-group text-center" style="text-align: center;"> 
<asp:Image ID="imgQRCode" runat="server" Visible="false" Width="450px" Height="450px" />
</div>

            </main>
        </div>
    </form>
</body>
</html>