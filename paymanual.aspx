<%@ Page Language="C#" AutoEventWireup="true" CodeFile="paymanual.aspx.cs" Inherits="paymanual" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Pay by Bank</title>
    <style>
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

        .bank-info-container {
            border: 1px solid #ddd;
            border-radius: 4px;
            margin: 20px 0;
            background: white;
        }

        .bank-info-header {
            background-color: #ffefef;
            padding: 10px 15px;
            border-bottom: 1px solid #ddd;
        }

        .bank-info-header h2 {
            margin: 0;
            font-size: 16px;
            color: #000;
        }

        .bank-info-content {
            padding: 20px;
        }

        .section-title {
            color: #cc0000;
            font-size: 24px;
            margin: 30px 0 20px;
            padding-bottom: 10px;
            border-bottom: 2px solid #cc0000;
        }
        /* New styles for payment information */
        .container {
            width: 90%;
            max-width: 1200px;
            margin: 20px auto;
            padding: 20px;
            background-color: #fff;
            border-radius: 4px;
            box-shadow: 0 1px 3px rgba(0,0,0,0.1);
        }

        .section-header {
            background-color: #ffefef;
            padding: 10px 15px;
            border: 1px solid #ffe0e0;
            margin-bottom: 20px;
        }

        .section-header h2 {
            margin: 0;
            color: #000;
            font-size: 18px;
        }

        .payment-info {
            padding: 20px;
            line-height: 1.6;
        }

        .payment-note {
            font-style: italic;
            margin: 15px 0;
        }

        .payment-methods {
            margin: 20px 0;
        }

        .payment-method {
            margin: 10px 0;
        }

        /* Updated bank-details styling */
        .bank-details {
            display: flex;
            justify-content: space-between;
            margin: 30px 0;
            flex-wrap: wrap;
            gap: 20px;
        }

        .bank-box {
            width: 45%;
            padding: 15px;
            margin: 10px 0;
        }

        .bank-logo {
            height: 25px;
            margin-right: 10px;
            vertical-align: middle;
        }

        .bank-info-line {
            display: flex;
            align-items: flex-start;
            margin: 5px 0;
            line-height: 1.6;
        }

        .bank-info-label {
            min-width: 120px;
            font-weight: normal;
            margin-right: 10px;
        }

        .bank-info-value {
            flex: 1;
        }

        .maybank-logo {
            background-color: #FFC107;
            padding: 2px 5px;
            border-radius: 2px;
        }
        .reference-note {
            color: #cc0000;
            font-weight: bold;
            text-align: center;
            margin: 20px 0;
        }

        .terms-section {
            background-color: #ffefef;
            padding: 10px 15px;
            margin-top: 20px;
            border: 1px solid #ffe0e0;
        }

        .upload-section {
            background-color: #f0f0f0;
            padding: 15px;
            margin-top: 20px;
            text-align: center;
        }

        .checkbox-container {
            margin: 15px 0;
        }

        .action-buttons {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin-top: 20px;
        }

        .btn {
            padding: 10px 30px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-weight: 500;
            text-transform: uppercase;
        }

        .btn-upload {
            background-color: #cc0000;
            color: white;
        }

        .btn-cancel {
            background-color: #f5f5f5;
            color: #333;
            border: 1px solid #ddd;
        }

    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="header">
            <div class="logo-container">
                <img src="Inti.png" alt="INTI Logo" />
            </div>
            <div class="user-info">
                <div class="home-icon">⌂</div>
                <asp:Label ID="lblStudentName" runat="server" CssClass="student-name" Text="VOON JUN HAU" />
                <asp:Label ID="lblStudentEmail" runat="server" CssClass="student-id" Text="I21021358" />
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

    <div class="container">
        <div class="section-header">
            <h2>Payment Information</h2>
        </div>

        <div class="payment-info">
            <p>For Student that does not have payment card (Credit Card or Debit Card). You can use your online banking facilities to transfer to the following account.</p>
            <p>Online Transfer that requires payment proof includues IBG, DuitNow, Cheque/Cash bank in slip, bank to bank remittance.</p>


            <div class="bank-details">
                <div class="bank-box">
                    <strong>Preferred bank for payment remittance</strong>
                    <div class="bank-info-line">
                        <img src="hsbc-logo.png" alt="HSBC Logo" class="bank-logo" />
                    </div>
                    <div class="bank-info-line">
                        <span class="bank-info-label">Account No:</span>
                        <span class="bank-info-value">351 418702 101</span>
                    </div>
                    <div class="bank-info-line">
                        <span class="bank-info-label">Payee Name:</span>
                        <span class="bank-info-value">INTI International Education Sdn Bhd</span>
                    </div>
                </div>
                <div class="bank-box">
                    <strong>Please select Interbank Giro (IBG) mode</strong>
                    <div class="bank-info-line">
                        <img src="maybank-logo.png" alt="Maybank Logo" class="bank-logo maybank-logo" />
                    </div>
                    <div class="bank-info-line">
                        <span class="bank-info-label">Account No:</span>
                        <span class="bank-info-value">5051 0300 3694</span>
                    </div>
                    <div class="bank-info-line">
                        <span class="bank-info-label">Payee Name:</span>
                        <span class="bank-info-value">INTI International Education Sdn Bhd</span>
                    </div>
                </div>
            </div>

                <div class="reference-note">
                    Please specify your Student ID or IC/Passport as reference during payment transfer.
                </div>

                <div class="terms-section">
                    <h2>Terms and Conditions</h2>
                <div style="text-align: center;">
                    <p>By paying using the Other option, you have agreed to our fee charges policy that apply.</p>
                    <a href="https://drive.google.com/file/d/1xh4Us6xeWewu-ZcMxjnKZX8nqF0KYtjQ/view" target="_blank">Student Fees & Charges Policy</a>
                </div>
                </div>

                <div class="upload-section">
                    <p>Click on "Upload Payment" button once you have completed the payment.</p>
                    <div class="checkbox-container">
                        <asp:CheckBox ID="chkAgree" runat="server" Text=" I have read and agree to all the fee charges policy specified above." />
                    </div>
                    <div class="action-buttons">
                        <asp:Button ID="btnUploadPayment" runat="server" Text="Upload Payment" CssClass="btn btn-upload" OnClick="btnUploadPayment_Click" />
                        <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn btn-cancel" OnClick="btnCancel_Click" />
                    </div>
                </div>
            </div>
        </div>
    </form>
</body>
</html>