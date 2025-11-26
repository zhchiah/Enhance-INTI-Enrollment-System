<%@ Page Language="C#" AutoEventWireup="true" CodeFile="resetpassword.aspx.cs" Inherits="resetpassword" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Reset Password - INTI Student Portal</title>
    <style>
        .section-title {
            color: #cc0000;
            font-size: 24px;
            margin: 30px 0 20px;
            padding-bottom: 10px;
            border-bottom: 2px solid #cc0000;
        }
        .student-info-container {
            background-color: #f8f8f8;
            padding: 25px;
            margin: 20px 0;
            border: 1px solid #ddd;
            border-radius: 4px;
        }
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
        .container {
            width: 90%;
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
        }
        /* New styles for password reset form */
        .password-reset-container {
            max-width: 500px;
            margin: 40px auto;
            padding: 30px;
            background-color: #ffffff;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        .form-group {
            margin-bottom: 20px;
            width: 100%;

        }
        .form-label {
            display: block;
            margin-bottom: 8px;
            font-weight: 500;
            color: #333;
        }
        .form-input {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 14px;
            box-sizing: border-box;
        }
        .form-input:focus {
            border-color: #cc0000;
            outline: none;
            box-shadow: 0 0 3px rgba(204,0,0,0.2);
        }
        .password-requirements {
            font-size: 12px;
            color: #666;
            margin-top: 5px;
            padding-left: 15px;
        }
        .password-requirements ul {
            margin: 5px 0;
            padding-left: 20px;
        }
        #chgpassbtn {
            background-color: #cc0000;
            color: white;
            padding: 12px 24px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 16px;
            font-weight: 500;
            width: 100%;
            transition: background-color 0.2s;
        }
        #chgpassbtn:hover {
            background-color: #990000;
        }
        #lblMessage {
            display: block;
            margin-top: 15px;
            text-align: center;
            font-weight: 500;
        }
        .logout-btn {
            background-color: #cc0000;
            color: white;
            border: none;
            padding: 8px 15px;
            border-radius: 4px;
            margin-left: 15px;
            cursor: pointer;
        }
        .logout-btn:hover {
            background-color: #990000;
        }
        .password-container {
            position: relative;
            width: 100%;
            margin-bottom: 5px;
        }

        .eye-icon {
            position: absolute;
            right: 10px;
            top: 50%;
            transform: translateY(-50%);
            cursor: pointer;
            font-size: 20px;
        }


        .password-requirements {
            margin-top: 5px;
            font-size: 12px;
            color: #666;
        }

        .auto-style1 {
            position: relative;
            display: inline-block;
            left: 0px;
            top: 8px;
            width: 425px;
            margin-bottom: 2px;
        }
        .auto-style2 {
            position: relative;
            display: inline-block;
            left: 0px;
            top: 8px;
            width: 442px;
        }
        .auto-style3 {
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 14px;
            margin-bottom: 5px;
        }
        .submit-button {
            background-color: #cc0000;
            color: white;
            padding: 12px 24px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 16px;
            font-weight: 500;
            width: 100%;
            transition: background-color 0.3s ease;
            margin-top: 20px;
            margin-bottom: 15px;
        }

        .submit-button:hover {
            background-color: #990000;
        }

        .submit-button:active {
            background-color: #800000;
            transform: translateY(1px);
        }

        .error-message {
            display: block;
            text-align: center;
            color: #cc0000;
            font-size: 14px;
            margin-top: 10px;
            font-weight: 500;
        }

    </style>
    <script type="text/javascript">
        // Function to toggle password visibility
        function togglePasswordVisibility(type = 'new') {
            var passwordField = type === 'new' ? document.getElementById('txtNewPassword') : document.getElementById('txtConfirmPassword');
            var eyeIcon = type === 'new' ? document.getElementById('eye-icon') : document.getElementById('eye-icon-confirm');

            if (passwordField.type === "password") {
                passwordField.type = "text"; // Show password
                eyeIcon.innerText = "🙈";  // Change the icon to closed eye when password is visible
            } else {
                passwordField.type = "password"; // Hide password
                eyeIcon.innerText = "👁️";  // Change the icon back to open eye when password is hidden
            }
        }
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <div class="header">
            <div class="logo-container">
                <img src="Inti.png" alt="INTI Logo" />
            </div>
            <div class="user-info">
                <div class="home-icon">⌂</div>
                <div class="student-details">
                    <asp:Label ID="Label1" runat="server" CssClass="student-name" Text="VOON JUN HAU" />
                    <asp:Label ID="Label2" runat="server" CssClass="student-id" Text="I21021358" />
                </div>
                <asp:Button ID="btnLogout" runat="server" Text="LOGOUT" CssClass="logout-btn" />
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
        
        <div class="password-reset-container">
            <h2 class="section-title">Reset Password</h2>
            
            
            <!-- New Password Field -->
            <div class="form-group">
                <label class="form-label">New Password</label>
                <div class="password-container">
                    <asp:TextBox ID="txtNewPassword" runat="server" CssClass="form-input" TextMode="Password" />
                    <span id="eye-icon" class="eye-icon" onclick="togglePasswordVisibility('new')">👁️</span>
                </div>
                <div class="password-requirements">
                    Password must contain:
                    <ul>
                        <li>At least 8 characters</li>
                        <li>At least one uppercase letter</li>
                        <li>At least one lowercase letter</li>
                        <li>At least one number</li>
                        <li>At least one special character</li>
                    </ul>
                </div>
            </div>

            <!-- Confirm New Password Field -->
            <div class="form-group">
                <label class="form-label">Confirm New Password</label>
                <div class="password-container">
                    <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="form-input" TextMode="Password" />
                    <span id="eye-icon-confirm" class="eye-icon" onclick="togglePasswordVisibility('confirm')">👁️</span>
                </div>
            </div>

        <asp:Button ID="btnSubmit" runat="server" 
                    Text="Reset Password" 
                    OnClick="btnSubmit_Click" 
                    CssClass="submit-button" />
        <asp:Label ID="lblMessage" runat="server" CssClass="error-message" />
        </div>
    </form>
</body>
</html>
