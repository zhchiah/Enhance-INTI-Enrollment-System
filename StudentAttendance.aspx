<%@ Page Language="C#" AutoEventWireup="true" CodeFile="StudentAttendance.aspx.cs" Inherits="StudentAttendance" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Student Attendance Scanner</title>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/html5-qrcode/2.3.4/html5-qrcode.min.js"></script>
    <script type="text/javascript">
        let html5QrcodeScanner;

        window.onload = function () {
            html5QrcodeScanner = new Html5QrcodeScanner(
                "qr-reader", { fps: 10, qrbox: 250 });
            html5QrcodeScanner.render(onScanSuccess, onScanError);
        };

        function onScanSuccess(qrCodeMessage) {
            document.getElementById('hdnQRData').value = qrCodeMessage;
            document.getElementById('btnProcessQR').click();
        }

        function onScanError(errorMessage) {
            // Handle scan error if needed
            console.error(errorMessage);
        }
    </script>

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
        .nav-item:hover {
            color: #cc0000;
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

        .scanner-section {
            background: #ffffff;
            padding: 2rem;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
            margin: 2rem 0;
        }

        .scanner-container {
            display: flex;
            flex-direction: column;
            align-items: center;
            gap: 1.5rem;
            max-width: 600px;
            margin: 0 auto;
        }

        .scanner-title {
            color: #333;
            font-size: 1.5rem;
            font-weight: 600;
            margin-bottom: 1rem;
            text-align: center;
        }

        #qr-reader {
            border: 2px solid #eaeaea;
            border-radius: 8px;
            overflow: hidden;
            background: #f8f8f8;
        }

        .classes-section {
            margin-top: 3rem;
            background: #ffffff;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }

        .classes-header {
            background: #f8f8f8;
            padding: 1rem 1.5rem;
            border-bottom: 1px solid #eaeaea;
            border-radius: 8px 8px 0 0;
        }

        .classes-title {
            color: #333;
            font-size: 1.2rem;
            font-weight: 600;
            margin: 0;
        }

        .attendance-status {
            background: #f0f7ff;
            padding: 0.75rem 1.5rem;
            border-radius: 4px;
            color: #0066cc;
            font-size: 0.9rem;
            margin: 1rem 0;
        }

        .classes-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 1rem;
        }

        .classes-table th {
            background: #f8f8f8;
            padding: 1rem;
            text-align: left;
            font-weight: 600;
            color: #333;
            border-bottom: 2px solid #eaeaea;
        }

        .classes-table td {
            padding: 1rem;
            border-bottom: 1px solid #eaeaea;
            color: #444;
        }

        .status-badge {
            padding: 0.4rem 0.8rem;
            border-radius: 4px;
            font-size: 0.85rem;
            font-weight: 500;
        }

        .status-absence {
            background: #fff1f0;
            color: #cf1322;
        }

        .status-present {
            background: #f6ffed;
            color: #389e0d;
        }

        @media (max-width: 768px) {
            .scanner-section {
                padding: 1rem;
            }

            #qr-reader {
                width: 100% !important;
            }

            .classes-table {
                display: block;
                overflow-x: auto;
            }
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
                <span class="home-icon">⌂</span>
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

        <div>
    <div class="scanner-container">
        <h2 class="scanner-title">Scan Attendance QR Code</h2>
        <div id="qr-reader"></div>
        <asp:HiddenField ID="hdnQRData" runat="server" />
        <asp:Button ID="btnProcessQR" runat="server" Text="Process" OnClick="btnProcessQR_Click" Style="display: none;" />
        <div>
            <asp:Label ID="lblStatus" runat="server" ForeColor="Green" />
        </div>
    </div>

    <div class="classes-section">
        <div class="classes-header">
            <h3 class="classes-title">Course of the Day</h3>
        </div>
        <div style="padding: 1.5rem;">
            <div class="attendance-status">
                <asp:Label ID="lblTodayStatus" runat="server"></asp:Label>
            </div>
            <asp:GridView ID="gvTodayCourses" runat="server" CssClass="classes-table"
                AutoGenerateColumns="false" Width="100%">
                <Columns>
                    <asp:BoundField DataField="course_name" HeaderText="Course Name" />
                    <asp:BoundField DataField="course_start" HeaderText="Start Time" />
                    <asp:BoundField DataField="course_end" HeaderText="End Time" />
                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate>
                            <asp:Label ID="lblStatus" runat="server" 
                                Text='<%# Eval("attendance_status") %>'
                                CssClass='<%# "status-badge " + (Eval("attendance_status").ToString() == "Completed" ? "status-present" : "status-absence") %>'>
                            </asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>

        </div>
        </div>
        </div>
        </div>
    </form>
</body>
</html>