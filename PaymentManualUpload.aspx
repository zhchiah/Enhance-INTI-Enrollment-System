<%@ Page Language="C#" AutoEventWireup="true" CodeFile="PaymentManualUpload.aspx.cs" Inherits="PaymentManualUpload" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Payment Manual Upload</title>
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
        /* Add new styles for the payment form */
        /* New payment form styles */
        .payment-container {
            width: 90%;
            max-width: 1000px;
            margin: 20px auto;
            background-color: #fff4f4;
            padding: 20px;
        }

        .payment-header {
            background-color: #ffebeb;
            padding: 8px 12px;
            margin-bottom: 15px;
        }

        .payment-header h2 {
            margin: 0;
            font-size: 14px;
            color: #000;
        }

        .form-row {
            display: grid;
            grid-template-columns: 150px 1fr auto;
            gap: 10px;
            align-items: center;
            margin-bottom: 10px;
            padding: 0 12px;
        }

        .form-row.multi {
            grid-template-columns: 150px 1fr 150px 1fr auto;
        }

        .form-label {
            text-align: right;
            padding-right: 10px;
            font-weight: normal;
        }

        .form-control {
            padding: 4px 8px;
            border: 1px solid #ccc;
            border-radius: 3px;
            width: 100%;
        }

        .icon {
            width: 16px;
            height: 16px;
            margin-left: 5px;
        }

        .file-info {
            grid-column: 2 / -1;
            font-size: 12px;
            color: #666;
        }

        .file-size-limit {
            color: red;
        }

        .button-group {
            display: flex;
            justify-content: center;
            gap: 15px;
            margin-top: 20px;
        }

        .btn {
            padding: 6px 25px;
            border: 1px solid #ccc;
            background-color: #f5f5f5;
            border-radius: 3px;
            cursor: pointer;
            min-width: 100px;
        }
    </style>
    <style>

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

        <div class="payment-container">
            <div class="payment-header">
                <h2>Other Payment Details</h2>
            </div>

            <div class="form-row">
                <label class="form-label">Transaction Date</label>
                <asp:TextBox ID="txtTransactionDate" runat="server" TextMode="Date" CssClass="form-control" placeholder="mm/dd/yyyy" />
            </div>

<div class="form-row">
    <label class="form-label">Currency</label>
    <asp:DropDownList ID="ddlCurrency" runat="server" CssClass="form-control">
        <asp:ListItem Value="USD">US Dollar (USD)</asp:ListItem>
        <asp:ListItem Value="EUR">Euro (EUR)</asp:ListItem>
        <asp:ListItem Value="GBP">British Pound (GBP)</asp:ListItem>
        <asp:ListItem Value="MYR">Malaysian Ringgit (MYR)</asp:ListItem>
        <asp:ListItem Value="SGD">Singapore Dollar (SGD)</asp:ListItem>
        <asp:ListItem Value="AUD">Australian Dollar (AUD)</asp:ListItem>
        <asp:ListItem Value="CAD">Canadian Dollar (CAD)</asp:ListItem>
        <asp:ListItem Value="INR">Indian Rupee (INR)</asp:ListItem>
    </asp:DropDownList>
</div>

<div class="form-row">
    <label class="form-label">Amount Paid</label>
    <asp:TextBox ID="txtAmountPaid" runat="server" CssClass="form-control" />
</div>

<div class="form-row">
    <label class="form-label">Reference No</label>
    <asp:TextBox ID="txtReferenceNo" runat="server" CssClass="form-control" />
</div>



                <div class="form-row">
                <label class="form-label">Remarks</label>
                <asp:TextBox ID="txtRemarks" runat="server" CssClass="form-control" />
            </div>

            <div class="form-row">
                <label class="form-label">Upload Slip</label>
                <asp:FileUpload ID="fileUploadSlip" runat="server" CssClass="form-control" />
                <div class="file-info">
                    jpeg | jpg | .bmp | .gif | .pdf 
                    <span class="file-size-limit">Maximum file size upload is 1MB</span>
                </div>
            </div>

            <div class="form-row">
                <label class="form-label">Contact No</label>
                <asp:TextBox ID="txtContact" runat="server" CssClass="form-control" />
            </div>

            <div class="button-group">
                <asp:Button ID="btnSubmitPayment" runat="server" Text="UPLOAD" CssClass="btn" OnClick="btnSubmitPayment_Click" />
                <asp:Button ID="btnCancel" runat="server" Text="CANCEL" CssClass="btn" OnClick="btnCancel_Click" />
            </div>
    </form>
</body>
</html>