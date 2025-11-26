<%@ Page Language="C#" AutoEventWireup="true" CodeFile="MainPage.aspx.cs" Inherits="MainPage" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Online Enrolment Portal</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f5f5f5;
            min-height: 100vh;
        }

        .header {
            background-color: white;
            padding: 15px 30px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 3px solid #cc0000;
        }

        .logo-container {
            display: flex;
            align-items: center;
        }

        .logo-container img {
            height: 100px;
            margin-right: 20px;
        }

        .user-info {
            text-align: right;
            background-color: #f9f9f9;
            padding: 10px 20px;
            border-radius: 5px;
            border: 1px solid #eee;
        }

        .home-icon {
            color: #cc0000;
            font-size: 20px;
            margin-right: 8px;
        }

        .student-name {
            font-weight: bold;
            color: #333;
            font-size: 16px;
        }

        .student-id {
            color: #666;
            font-size: 14px;
            display: block;
            margin: 5px 0;
        }

        .student-program {
            color: #666;
            font-size: 13px;
            display: block;
        }

        .logout-btn {
            background-color: #cc0000;
            color: white;
            border: none;
            padding: 8px 20px;
            border-radius: 4px;
            cursor: pointer;
            margin-left: 20px;
            font-weight: bold;
            transition: background-color 0.3s;
        }

        .logout-btn:hover {
            background-color: #aa0000;
        }

        .welcome-text {
            text-align: center;
            color: #cc0000;
            font-size: 28px;
            margin: 30px 0;
            font-weight: bold;
            text-decoration: underline;
            text-underline-offset: 10px;
        }

        .main-content {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
        }

        .cards-container {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 25px;
            margin-bottom: 60px;
        }

        .card {
            background: linear-gradient(to bottom, #ffffff, #f5f5f5);
            border-radius: 10px;
            padding: 20px;
            box-shadow: 0 3px 10px rgba(0,0,0,0.1);
            position: relative;
            min-height: 180px;
            border: 1px solid #e0e0e0;
            transition: transform 0.3s, box-shadow 0.3s;
        }

        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        }

        .card-title {
            color: #cc0000;
            font-size: 22px;
            font-weight: bold;
            margin-bottom: 25px;
            padding-bottom: 10px;
            border-bottom: 2px solid rgba(204, 0, 0, 0.2);
            display: flex;
            align-items: center;
        }

        .card-icon {
            width: 32px;
            height: 32px;
            margin-right: 10px;
            background-color: #cc0000;
            border-radius: 5px;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .card-icon img {
            width: 20px;
            height: 20px;
            filter: brightness(0) invert(1);
        }

        .menu-item {
            color: #444;
            margin: 15px 0;
            padding-left: 25px;
            position: relative;
            cursor: pointer;
            transition: all 0.3s;
            font-size: 14px;
            line-height: 1.4;
        }

        .menu-item:before {
            content: '✱';
            color: #cc0000;
            position: absolute;
            left: 0;
            font-size: 16px;
        }

        .menu-item:hover {
            color: #cc0000;
            transform: translateX(5px);
        }

        .footer {
            text-align: center;
            color: #666;
            padding: 20px;
            font-size: 12px;
            background-color: white;
            border-top: 1px solid #eee;
            position: fixed;
            bottom: 0;
            width: 100%;
            box-shadow: 0 -2px 10px rgba(0,0,0,0.05);
        }

        .hidden-buttons {
            display: none;
        }
        .student-id {
            font-size: 14px;
            color: #6c757d;
            margin: 0;
        }

        .student-program {
            font-size: 13px;
            color: #6c757d;
            margin: 0;
        }

        .logout-btn {
            background-color: #dc3545;
            color: white;
            border: none;
            padding: 8px 20px;
            border-radius: 4px;
            cursor: pointer;
            font-weight: 500;
            text-transform: uppercase;
            margin-left: auto;
            transition: background-color 0.2s;
        }

        .logout-btn:hover {
            background-color: #c82333;
        }

        /* Card-specific styling */
        .card[data-type="enrolment"] .card-icon { background-color: #cc0000; }
        .card[data-type="adddrop"] .card-icon { background-color: #d64000; }
        .card[data-type="attendance"] .card-icon { background-color: #de6500; }
        .card[data-type="statement"] .card-icon { background-color: #e48900; }
        .card[data-type="payment"] .card-icon { background-color: #cc0000; }
        .card[data-type="account"] .card-icon { background-color: #b30000; }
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
                <asp:Label ID="lblStudentName" runat="server" CssClass="student-name" />
                <br />
                <asp:Label ID="lblStudentEmail" runat="server" CssClass="student_matriculation"  />
    <asp:Label ID="lblStudentProgram" runat="server" CssClass="student-program" /> <!-- New label for student program -->

                <asp:Button ID="btnLogout" runat="server" Text="LOGOUT" OnClick="btnLogout_Click" CssClass="logout-btn" />
            </div>
        </div>

        <div class="main-content">
            <div class="welcome-text">Welcome to Online Enrolment Portal!</div>

            <div class="cards-container">
                <!-- Enrolment Card -->
                <div class="card" data-type="enrolment">
                    <div class="card-title">
                        <div class="card-icon">
                            <img src="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24'%3E%3Cpath d='M12 3L1 9l11 6l11-6L12 3z M3.5 11v6L12 23l8.5-6v-6'/%3E%3C/svg%3E" alt="enrolment" />
                        </div>
                        Enrolment
                    </div>
                    <div class="menu-item" onclick="document.getElementById('<%= btnEnroll.ClientID %>').click();">Course Enrolment</div>
                </div>

                <!-- Add/Drop Card -->
                <div class="card" data-type="adddrop">
                    <div class="card-title">
                        <div class="card-icon">
                            <img src="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24'%3E%3Cpath d='M19 13h-6v6h-2v-6H5v-2h6V5h2v6h6v2z'/%3E%3C/svg%3E" alt="add-drop" />
                        </div>
                        Add / Drop
                    </div>
                    <div class="menu-item" onclick="document.getElementById('<%= btnAdddrop.ClientID %>').click();">Course Add / Drop</div>
                    <div class="menu-item" onclick="window.location.href='CourseHistoryManager.aspx';">Add / Drop History</div>
                </div>

                <!-- Attendance Card (Replaced Enquiry) -->
                <div class="card" data-type="attendance">
                    <div class="card-title">
                        <div class="card-icon">
                            <img src="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24'%3E%3Cpath d='M9 16.17L4.83 12l-1.42 1.41L9 19 21 7l-1.41-1.41L9 16.17z'/%3E%3C/svg%3E" alt="attendance" />
                        </div>
                        Attendance
                    </div>
                    <div class="menu-item" onclick="document.getElementById('<%= btnStudentAttendance.ClientID %>').click();">Take Attendance</div>
                </div>

                <!-- Statement Card -->
                <div class="card" data-type="statement">
                    <div class="card-title">
                        <div class="card-icon">
                            <img src="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24'%3E%3Cpath d='M14 2H6c-1.1 0-2 .9-2 2v16c0 1.1.9 2 2 2h12c1.1 0 2-.9 2-2V8l-6-6zm2 16H8v-2h8v2zm0-4H8v-2h8v2zm-3-5V3.5L18.5 9H13z'/%3E%3C/svg%3E" alt="statement" />
                        </div>
                        TimeTable
                    </div>
                    <div class="menu-item" onclick="window.location.href='Timetable.aspx';">Registration Summary / Class Timetable</div>
                </div>

                <!-- Payment Card -->
                <div class="card" data-type="payment">
                    <div class="card-title">
                        <div class="card-icon">
                            <img src="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24'%3E%3Cpath d='M20 4H4c-1.11 0-1.99.89-1.99 2L2 18c0 1.11.89 2 2 2h16c1.11 0 2-.89 2-2V6c0-1.11-.89-2-2-2zm0 14H4v-6h16v6zm0-10H4V6h16v2z'/%3E%3C/svg%3E" alt="payment" />
                        </div>
                        Payment
                    </div>
                    <div class="menu-item" onclick="document.getElementById('<%= btnPayment.ClientID %>').click();">Payment</div>
                    <div class="menu-item" onclick="document.getElementById('<%= btnStatement.ClientID %>').click();">Student Statement</div>
                </div>

                <!-- Account Card -->
                <div class="card" data-type="account">
                    <div class="card-title">
                        <div class="card-icon">
                            <img src="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24'%3E%3Cpath d='M12 12c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm0 2c-2.67 0-8 1.34-8 4v2h16v-2c0-2.66-5.33-4-8-4z'/%3E%3C/svg%3E" alt="account" />
                        </div>
                        Account
                    </div>
                    <div class="menu-item" onclick="window.location.href='changepasswordpage.aspx';">Change Password</div>
                    <div class="menu-item" onclick="window.location.href='studentaccount.aspx';">Update Bank Details</div>
                </div>
            </div>
        </div>

        <div class="footer">
            © Copyright 2024 INTI International University & Colleges. All Rights Reserved.
        </div>

        <!-- Hidden original buttons to maintain functionality -->
        <div class="hidden-buttons">
            <asp:Button ID="btnEnroll" runat="server" Text="Course Enrolment" OnClick="btnEnroll_Click" />
            <asp:Button ID="btnAdddrop" runat="server" Text="Add / Drop" OnClick="btnAdddrop_Click" />
            <asp:Button ID="btnPayment" runat="server" Text="Payments" OnClick="btnPayment_Click" />
            <asp:Button ID="btnStatement" runat="server" Text="Statement" OnClick="btnStatement_Click" />
            <asp:Button ID="btnTimetable" runat="server" Text="Time Table" OnClick="btnTimetable_Click" />
            <asp:Button ID="btnStudentAttendance" runat="server" Text="Take Attendance" OnClick="btnStudentAttendance_Click" />
        </div>
    </form>
</body>
</html>