<%@ Page Language="C#" AutoEventWireup="true" CodeFile="studentaccount.aspx.cs" Inherits="account" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <script type="text/javascript">
        function showPopupMessage(message) {
            alert(message);
        }
    </script>
    <style>


        .course-selector {
            background-color: #f5f5f5;
            padding: 20px;
            border-radius: 4px;
            margin-bottom: 30px;
            border: 1px solid #e0e0e0;
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .course-selector select {
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 4px;
            min-width: 200px;
        }

        .inti-table-container {
            margin: 20px 0;
            font-family: Arial, sans-serif;
            background: white;
            border-radius: 4px;
            overflow: hidden;
        }

        .inti-course-table {
            width: 100%;
            border-collapse: collapse;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
        }

        .inti-course-table th {
            background-color: #cc0000;
            color: white;
            padding: 12px 15px;
            text-align: left;
            font-weight: 600;
            border: 1px solid #cc0000;
        }

        .inti-course-table td {
            padding: 12px 15px;
            border: 1px solid #e0e0e0;
            color: #333;
        }

        .inti-course-table tr:nth-child(even) {
            background-color: #f8f8f8;
        }

        .inti-course-table tr:hover {
            background-color: #fff5f5;
        }

        .btn {
            padding: 8px 15px;
            border-radius: 4px;
            cursor: pointer;
            border: none;
            font-weight: 500;
            transition: background-color 0.2s;
        }

        .btn-add {
            background-color: #cc0000;
            color: white;
        }

        .btn-add:hover {
            background-color: #990000;
        }

        .btn-remove {
            background-color: #cc0000;
            color: white;
            padding: 6px 12px;
        }

        .btn-remove:hover {
            background-color: #990000;
        }

        .btn-enroll {
            background-color: #cc0000;
            color: white;
            font-size: 16px;
            padding: 12px 24px;
            margin-top: 20px;
            display: inline-block;
        }

        .btn-enroll:hover {
            background-color: #990000;
        }

        .total-courses {
            margin: 15px 0;
            font-weight: bold;
            color: #333;
            font-size: 16px;
        }

        /* Existing header and navigation styles remain the same */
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

        /* Bank Information Section */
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

        /* Form Layout */
        .form-row {
            display: flex;
            align-items: flex-start;
            margin-bottom: 15px;
            gap: 10px;
        }

        .form-label {
            width: 180px;
            font-weight: bold;
            padding-top: 5px;
        }

        .form-field {
            flex: 1;
            max-width: 400px;
        }

        /* Form Controls */
        .form-control {
            width: 100%;
            padding: 6px 8px;
            border: 1px solid #ccc;
            border-radius: 3px;
        }

        .file-upload-container {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .view-file-link {
            color: blue;
            text-decoration: underline;
        }

        /* File Format Info */
        .file-format-info {
            margin-top: 5px;
            font-size: 0.9em;
        }

        .max-size-warning {
            color: red;
        }

        /* Important Notice */
        .important-notice {
            margin-top: 20px;
            color: red;
            font-style: italic;
        }

        /* Buttons */
        .button-container {
            margin-top: 20px;
            text-align: center;
        }

        .btn {
            padding: 8px 20px;
            border: none;
            border-radius: 3px;
            cursor: pointer;
            font-weight: bold;
            margin: 0 5px;
        }

        .btn-primary {
            background-color: #f0f0f0;
            color: #333;
        }

        .btn-primary:hover {
            background-color: #e0e0e0;
        }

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
            <div class="bank-info-container">
                <div class="bank-info-header">
                    <h2>Bank Information</h2>
                </div>
                
                <div class="bank-info-content">
                    <div class="form-row">
                        <div class="form-label">Bank Name</div>
                        <div class="form-field">
<asp:DropDownList ID="ddlBankName" runat="server" CssClass="form-control">
    <asp:ListItem Text="AMB : AMBANK BERHAD" Value="AMB" />
    <asp:ListItem Text="MBB : MALAYAN BANKING BERHAD (MAYBANK)" Value="MBB" />
    <asp:ListItem Text="CIMB : CIMB BANK BERHAD" Value="CIMB" />
    <asp:ListItem Text="RHB : RHB BANK BERHAD" Value="RHB" />
    <asp:ListItem Text="PBB : PUBLIC BANK BERHAD" Value="PBB" />
    <asp:ListItem Text="HLB : HONG LEONG BANK BERHAD" Value="HLB" />
    <asp:ListItem Text="BSN : BANK SIMPANAN NASIONAL" Value="BSN" />
    <asp:ListItem Text="OCBC : OCBC BANK (MALAYSIA) BERHAD" Value="OCBC" />
    <asp:ListItem Text="UOB : UNITED OVERSEAS BANK (MALAYSIA) BERHAD" Value="UOB" />
    <asp:ListItem Text="SCB : STANDARD CHARTERED BANK MALAYSIA BERHAD" Value="SCB" />
    <asp:ListItem Text="HSBC : HSBC BANK MALAYSIA BERHAD" Value="HSBC" />
    <asp:ListItem Text="AGRO : AGROBANK" Value="AGRO" />
    <asp:ListItem Text="ISLAM : BANK ISLAM MALAYSIA BERHAD" Value="ISLAM" />
    <asp:ListItem Text="MBSB : MALAYSIA BUILDING SOCIETY BERHAD" Value="MBSB" />
    <asp:ListItem Text="AFFIN : AFFIN BANK BERHAD" Value="AFFIN" />
    <asp:ListItem Text="BMMB : BANK MUAMALAT MALAYSIA BERHAD" Value="BMMB" />
    <asp:ListItem Text="ALLIANCE : ALLIANCE BANK MALAYSIA BERHAD" Value="ALLIANCE" />
    <asp:ListItem Text="CITI : CITIBANK BERHAD" Value="CITI" />
    <asp:ListItem Text="JPM : JP MORGAN CHASE BANK BERHAD" Value="JPM" />
    <asp:ListItem Text="BOC : BANK OF CHINA (MALAYSIA) BERHAD" Value="BOC" />
    <asp:ListItem Text="ICBC : INDUSTRIAL AND COMMERCIAL BANK OF CHINA (MALAYSIA) BERHAD" Value="ICBC" />
    <asp:ListItem Text="SMBC : SUMITOMO MITSUI BANKING CORPORATION MALAYSIA BERHAD" Value="SMBC" />
    <asp:ListItem Text="BNP : BNP PARIBAS MALAYSIA BERHAD" Value="BNP" />
    <asp:ListItem Text="MUFG : MUFG BANK (MALAYSIA) BERHAD" Value="MUFG" />
    <asp:ListItem Text="DB : DEUTSCHE BANK (MALAYSIA) BERHAD" Value="DB" />
</asp:DropDownList>

                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-label">Bank Account No.</div>
                        <div class="form-field">
                            <asp:TextBox ID="txtBankAccountNo" runat="server" CssClass="form-control" />
                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-label">Bank Holder Name</div>
                        <div class="form-field">
                            <asp:TextBox ID="txtBankHolderName" runat="server" CssClass="form-control" />
                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-label">Upload Doc for Account Verification</div>
                        <div class="form-field">
                            <div class="file-upload-container">
                                <asp:FileUpload ID="fileUploadDocument" runat="server" />
                            </div>
                            <div class="file-format-info">
                                .jpeg | .jpg | .bmp | .gif | .pdf&nbsp;
                                <span class="max-size-warning">Maximum file size upload is 1MB</span>
                            </div>
                        </div>
                    </div>

                    <div class="important-notice">
                        IMPORTANT - Please ensure the Bank Account No. and Bank Holder Name is entered correctly. The Institution cannot be held liable for any outdated or incorrect information.
                    </div>

                    <div class="button-container">
                        <asp:Button ID="btnSave" runat="server" Text="UPLOAD AND SAVE BANK DETAILS" CssClass="btn btn-primary" OnClick="btnSave_Click" />
                        <asp:Button ID="btnExit" runat="server" Text="EXIT WITHOUT SAVING" CssClass="btn btn-primary" OnClick="btnExit_Click" />
                    </div>
                </div>
            </div>
        </div>
    </form>

</body>
</html>
