<%@ Page Language="C#" AutoEventWireup="true" CodeFile="loginpage.aspx.cs" Inherits="Login" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Student Login</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: white;
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
        }

        .login-container {
            background-color: #ffffff;
            padding: 30px;
            width: 400px;
            position: relative;
            box-shadow: 0 0 20px rgba(0, 0, 0, 0.08);
            border-radius: 10px;
        }

        .inner-container {
            background-color: #f9f9f9;
            padding: 20px;
            border-radius: 5px;
            border: 1px solid #e0e0e0;
        }

        .logo {
            text-align: center;  
            margin-bottom: 20px; 
        }

        .logo img {
            height: 80px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-label {
            display: block;
            font-weight: bold;
            margin-bottom: 8px;
            color: #000000;
            font-size: 14px;
            text-align: center;
        }

        .form-control {
            width: 100%;
            padding: 8px;
            border: 1px solid #cccccc;
            border-radius: 2px;
            box-sizing: border-box;
            background-color: #e8f0fe;
            font-size: 13px;
            height: 35px;
        }

        .login-button {
            background-color: #cc0000;
            color: white;
            padding: 10px;
            border: none;
            border-radius: 3px;
            width: 100%;
            cursor: pointer;
            font-size: 14px;
            margin-top: 15px;
        }

        .forgot-password {
            text-align: center;
            margin-top: 15px;
        }

        .forgot-password .forgot-link {
            background: none;
            border: none;
            color: #cc0000;
            text-decoration: none;
            cursor: pointer;
            padding: 0;
            font: inherit;
            font-size: 13px;
        }

        .terms-text {
            font-size: 11px;
            color: #666666;
            text-align: center;
            margin: 15px 0;
            line-height: 1.4;
        }

        .terms-text a {
            color: #cc0000;
            text-decoration: none;
        }

        .security-advice {
            padding: 10px 0;
            margin-top: 20px;
            font-size: 11px;
            color: #cc0000;
            border-top: 1px dotted #cccccc;
        }

        .security-advice strong {
            color: #cc0000;
            display: block;
            margin-bottom: 3px;
        }

        .copyright {
            text-align: center;
            font-size: 11px;
            color: #666666;
            margin-top: 15px;
            position: absolute;
            bottom: 15px;
            width: 100%;
            left: 0;
        }

        #lblMessage {
            font-size: 12px;
            margin-top: 10px;
            display: block;
        }
        .auto-style1 {
            height: 104px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="login-container">
            <div class="inner-container">
                <div class="logo">
                    <img src="Inti.png" alt="INTI International University" class="auto-style1" /></div>
                


                <div class="form-group">
                    <label class="form-label">USER ID</label>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" />
                </div>
                
                <div class="form-group">
                    <label class="form-label">PASSWORD</label>
                    <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control" />
                </div>

                <div class="terms-text">
                    By signing onto this website, you agree to abide by its <a href="#">Terms of Use</a><br />
                    Violations could lead to restriction of website privileges and/or disciplinary action
                </div>

                <asp:Button ID="btnLogin" runat="server" Text="LOGIN to Online Enrolment Portal (OEP)" 
                           OnClick="btnLogin_Click" CssClass="login-button" />

                <div class="forgot-password">
                    <asp:Button ID="btnChangePassword" runat="server" Text="Forgot Your Password?" 
                               OnClick="btnChangePassword_Click" CssClass="forgot-link" />
                </div>

                <div class="security-advice">
                    <strong>Important Security Advice</strong>
                    Log out and close your web browser when you have finished using INTI Online Enrolment
                </div>
            </div>

            <div class="copyright">
                © Copyright 2024 INTI International University & Colleges. All Rights Reserved.
            </div>

            <asp:Label ID="lblMessage" runat="server" ForeColor="Red"></asp:Label>
        </div>
    </form>
</body>
</html>