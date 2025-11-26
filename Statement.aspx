<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Statement.aspx.cs" Inherits="Statement" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Student Enrollment Statement</title>
    <style type="text/css">

        .student-info, .date-selection, .statement-period, .summary-section {
            margin-top: 15px;
        }
        .error-message {
            color: #cc0000;
            font-weight: bold;
            margin-top: 10px;
        }
        .gridview {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
        }
        .gridview th, .gridview td {
            padding: 8px;
            border: 1px solid #ddd;
            text-align: left;
        }
        .gridview th {
            background-color: #f1f1f1;
        }
        .summary-section {
            margin-top: 15px;
            font-weight: bold;
        }
        .summary-section td {
            padding: 8px;
            border-top: 1px solid #ddd;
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

        .student-details {
            text-align: right;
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

        .logout-btn {
            background-color: #cc0000;
            color: white;
            border: none;
            padding: 5px 15px;
            margin-left: 15px;
            cursor: pointer;
        }

        .navbar {
            background-color: #f5f5f5;
            padding: 10px;
            text-align: center;
            border-bottom: 1px solid #ddd;
        }

        .nav-item {
            padding: 5px 15px;
            margin: 0 5px;
            text-decoration: none;
            color: #333;
        }

        .container {
            width: 90%;
            margin: 0 auto;
            padding: 20px;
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

        .info-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 20px;
        }

        .info-item {
            display: flex;
            gap: 15px;
        }

        .info-label {
            font-weight: bold;
            min-width: 150px;
            color: #666;
        }

        .info-value {
            color: #333;
        }
        .inti-table-header {
            background-color: #f5f5f5;
            padding: 15px;
            border: 1px solid #e0e0e0;
            border-bottom: none;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .inti-table-title {
            color: #cc0000;
            font-size: 18px;
            font-weight: bold;
            margin: 0;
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
            <div class="student-info-container">
                <h2 class="section-title">Registration Summary</h2>
                <div class="info-grid">
                    <div class="info-item">
                        <span class="info-label">Matriculation No:</span>
                        <asp:Label ID="lblMatricNo" runat="server" CssClass="info-value" />
                    </div>
                    <div class="info-item">
                        <span class="info-label">School:</span>
                        <asp:Label ID="lblSchool" runat="server" CssClass="info-value" />
                    </div>
                    <div class="info-item">
                        <span class="info-label">Student Name:</span>
                        <asp:Label ID="lblStudentName2" runat="server" CssClass="info-value" />
                    </div>
                    <div class="info-item">
                        <span class="info-label">Level:</span>
                        <asp:Label ID="lblLevel" runat="server" CssClass="info-value" />
                    </div>
                    <div class="info-item">
                        <span class="info-label">Session:</span>
                        <asp:Label ID="lblSession" runat="server" CssClass="info-value" />
                    </div>
                    <div class="info-item">
                        <span class="info-label">Program:</span>
                        <asp:Label ID="lblProgram" runat="server" CssClass="info-value" />
                    </div>
                    <div class="info-item">
                        <span class="info-label">Mode of Study:</span>
                        <asp:Label ID="lblModeStudy" runat="server" CssClass="info-value" />
                    </div>
                    <div class="info-item">
                        <span class="info-label">Major:</span>
                        <asp:Label ID="lblMajor" runat="server" CssClass="info-value" />
                    </div>
                    <div class="info-item">
                        <span class="info-label">Year:</span>
                        <asp:Label ID="lblYear" runat="server" CssClass="info-value" />
                    </div>
                    <div class="info-item">
                        <span class="info-label">Semester:</span>
                        <asp:Label ID="lblSemester" runat="server" CssClass="info-value" />
                    </div>
                </div>
            </div>

            <h2 class="section-title">Your Add / Drop history is as follows:</h2>
                        <div class="student-info-container">

            <div class="inti-table-header">
                <h3 class="inti-table-title">Filter Course History</h3>
                <asp:Label ID="lblFromDate" runat="server" Text="Filter by Date: " />
                <asp:TextBox ID="txtFromDate" runat="server" TextMode="Date" CssClass="filter-input"></asp:TextBox>
                <asp:Label ID="lblToDate" runat="server" Text="to" CssClass="filter-label"></asp:Label>
                <asp:TextBox ID="txtToDate" runat="server" TextMode="Date" CssClass="filter-input"></asp:TextBox>

                <asp:Button ID="btnViewStatement" runat="server" Text="View Statement" 
                    OnClick="btnViewStatement_Click" CssClass="btn btn-add" />
            </div>

            <asp:Label ID="lblError" runat="server" Text="" CssClass="error-message" Visible="false"></asp:Label>

            <div class="statement-period">
                <asp:Label ID="lblStatementDate" runat="server" Text=""></asp:Label>
            </div>

            <asp:GridView ID="gvStatement" runat="server" AutoGenerateColumns="False" CssClass="gridview">
                <Columns>
                    <asp:BoundField DataField="TransactionDate" HeaderText="Date" DataFormatString="{0:MM/dd/yyyy}" />
                    <asp:BoundField DataField="Process" HeaderText="Process" />
                    <asp:BoundField DataField="Description" HeaderText="Description" />
                    <asp:BoundField DataField="AmountDue" HeaderText="Amount Due" DataFormatString="{0:N2}" />
                    <asp:BoundField DataField="AmountPaid" HeaderText="Amount Paid" DataFormatString="{0:N2}" />
                    <asp:BoundField DataField="RunningBalance" HeaderText="Balance" DataFormatString="{0:N2}" />
                </Columns>
            </asp:GridView>

            <h3>Payment History</h3>
<asp:GridView ID="gvPayments" runat="server" AutoGenerateColumns="False" CssClass="gridview">
    <Columns>
        <asp:BoundField DataField="TransactionDate" HeaderText="Date" DataFormatString="{0:MM/dd/yyyy}" />
        <asp:BoundField DataField="Process" HeaderText="Process" />
        <asp:BoundField DataField="Description" HeaderText="Description" />
        <asp:BoundField DataField="AmountDue" HeaderText="Amount Due" DataFormatString="{0:N2}" />
        <asp:BoundField DataField="AmountPaid" HeaderText="Amount Paid" DataFormatString="{0:N2}" />
        <asp:BoundField DataField="RunningBalance" HeaderText="Balance" DataFormatString="{0:N2}" />
    </Columns>
</asp:GridView>

            <table class="summary-section">
                <tr>
                    <td>Total Amount Due:</td>
                    <td><asp:Label ID="lblTotalDue" runat="server"></asp:Label></td>
                </tr>
                <tr>
                    <td>Total Amount Paid:</td>
                    <td><asp:Label ID="lblTotalPaid" runat="server"></asp:Label></td>
                </tr>
                <tr>
                    <td>Final Balance:</td>
                    <td><asp:Label ID="lblFinalBalance" runat="server"></asp:Label></td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>
