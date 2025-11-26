<%@ Page Language="C#" AutoEventWireup="true" CodeFile="manageStudent.aspx.cs" Inherits="manageStudent" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Manage Students</title>
    <style>
        .container {
            display: flex;
            height: 100vh;
        }

        .sidebar {
            width: 250px;
            background-color: #333;
            color: #fff;
            padding: 20px;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .sidebar h1 {
            margin-top: 0;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .sidebar h1 img {
            max-width: 100px;
            margin-right: 10px;
        }

        .sidebar-content {
            display: flex;
            flex-direction: column;
        }

        .sidebar-button {
            display: block;
            color: #fff;
            text-decoration: none;
            padding: 10px;
            border-radius: 3px;
            transition: background-color 0.3s;
            margin-bottom: 10px;
        }

        .sidebar-button:hover {
            background-color: #444;
        }

        .content {
            flex-grow: 1;
            padding: 20px;
        }

        .content h1 {
            margin-top: 0;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            font-weight: bold;
        }

        .form-group input,
        .form-group select {
            width: 100%;
            padding: 5px;
            border: 1px solid #ccc;
            border-radius: 3px;
        }

        .form-group button {
            background-color: #4CAF50;
            color: #fff;
            padding: 10px 20px;
            border: none;
            border-radius: 3px;
            cursor: pointer;
        }
        .sidebar-button.active {
            background-color: brown; 
            color: white; 
            font-weight: bold;
            box-shadow: 0 0 5px rgba(0, 0, 0, 0.2);
        }

        .section-title {
            color: #cc0000;
            font-size: 24px;
            margin: 30px 0 20px;
            padding-bottom: 10px;
            border-bottom: 2px solid #cc0000;
        }

                .student-grid {
            width: 100%;
            border-collapse: collapse;
            margin: 20px 0;
            background-color: white;
            box-shadow: 0 1px 3px rgba(0,0,0,0.2);
        }

        .student-grid th {
            background-color: #cc0000;
            color: white;
            padding: 12px 15px;
            text-align: left;
            font-weight: 600;
            border: none;
        }

        .student-grid td {
            padding: 12px 15px;
            border-bottom: 1px solid #ddd;
            color: #333;
        }

        .student-grid tr:nth-child(even) {
            background-color: #f8f8f8;
        }

        .student-grid tr:hover {
            background-color: #f5f5f5;
        }

        .info-button {
            background-color: #4CAF50;
            color: white;
            padding: 6px 12px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 14px;
        }

        .info-button:hover {
            background-color: #45a049;
        }

        /* Modal Styles */
        .modal {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0,0,0,0.5);
            z-index: 1000;
        }

        .modal-content {
            background-color: white;
            margin: 2% auto;
            padding: 20px;
            width: 70%;
            max-width: 800px;
            border-radius: 8px;
            position: relative;
        }

        .modal-close {
            position: absolute;
            right: 20px;
            top: 10px;
            font-size: 28px;
            font-weight: bold;
            cursor: pointer;
            color: #666;
        }

        .modal-close:hover {
            color: #cc0000;
        }

        .info-grid {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
        }

        .info-grid td {
            padding: 10px;
            border-bottom: 1px solid #eee;
        }

        .info-grid td:first-child {
            width: 30%;
            font-weight: bold;
            color: #555;
            background-color: #f8f8f8;
        }

        .modal h3 {
            color: #cc0000;
            margin-top: 0;
            padding-bottom: 10px;
            border-bottom: 2px solid #cc0000;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
        <div class="container">
            <div class="sidebar">
                <div>
                    <h1><img src="inti_lg.png" alt="INTI Logo"/> INTI Admin</h1>
                    <div class="sidebar-content">
                        <a href="adminpage.aspx" class="sidebar-button">New Course</a>
                        <a href="manageCourses.aspx" class="sidebar-button">Course List</a>
                        <a href="assign_lecturer.aspx" class="sidebar-button">Assign Lecturer</a>
                        <a href="manageLecturers.aspx" class="sidebar-button">Lecturer List</a>
                        <a href="manageStudent.aspx" class="sidebar-button active">Student List</a>
                    </div>
                </div>
                <div>
                    <a href="loginpage.aspx" class="sidebar-button">Logout</a>
                </div>
            </div>
            
            <div class="content">
                <h2 class="section-title">Manage Students</h2>
                                <h2>Student List</h2>

                
                <asp:Panel ID="AddStudentPanel" runat="server" CssClass="add-student-panel">
                    <!-- Add Student Form (Same as before) -->
                    <!-- ... -->
                </asp:Panel>

                <!-- Simplified GridView -->
                <asp:GridView ID="StudentGrid" runat="server" AutoGenerateColumns="False" 
                    CssClass="student-grid" DataKeyNames="student_id"
                    OnRowCommand="StudentGrid_RowCommand">
                    <Columns>
                        <asp:BoundField DataField="student_id" HeaderText="Student ID" ReadOnly="True" />
                        <asp:BoundField DataField="student_name" HeaderText="Name" />
                        <asp:TemplateField HeaderText="Actions">
                            <ItemTemplate>
                                <asp:Button ID="btnInfo" runat="server" Text="Info" CssClass="info-button"
                                    CommandName="ShowInfo" CommandArgument='<%# Eval("student_id") %>'/>

                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>

                <!-- Student Info Modal -->
                <asp:Panel ID="StudentInfoModal" runat="server" CssClass="modal" ClientIDMode="Static">
                    <div class="modal-content">
                        <span class="modal-close" onclick="closeModal()">&times;</span>
                        <h3>Student Information</h3>
                        <table class="info-grid">
                            <tr>
                                <td>Student ID:</td>
                                <td><asp:Label ID="lblStudentId" runat="server"></asp:Label></td>
                            </tr>
                            <tr>
                                <td>Name:</td>
                                <td><asp:Label ID="lblName" runat="server"></asp:Label></td>
                            </tr>
                            <tr>
                                <td>Email:</td>
                                <td><asp:Label ID="lblEmail" runat="server"></asp:Label></td>
                            </tr>
                            <tr>
                                <td>Matriculation:</td>
                                <td><asp:Label ID="lblMatriculation" runat="server"></asp:Label></td>
                            </tr>
                            <tr>
                                <td>Session:</td>
                                <td><asp:Label ID="lblSession" runat="server"></asp:Label></td>
                            </tr>
                            <tr>
                                <td>Mode of Study:</td>
                                <td><asp:Label ID="lblModeStudy" runat="server"></asp:Label></td>
                            </tr>
                            <tr>
                                <td>Year:</td>
                                <td><asp:Label ID="lblYear" runat="server"></asp:Label></td>
                            </tr>
                            <tr>
                                <td>School:</td>
                                <td><asp:Label ID="lblSchool" runat="server"></asp:Label></td>
                            </tr>
                            <tr>
                                <td>Level:</td>
                                <td><asp:Label ID="lblLevel" runat="server"></asp:Label></td>
                            </tr>
                            <tr>
                                <td>Program:</td>
                                <td><asp:Label ID="lblProgram" runat="server"></asp:Label></td>
                            </tr>
                            <tr>
                                <td>Semester:</td>
                                <td><asp:Label ID="lblSemester" runat="server"></asp:Label></td>
                            </tr>
                            <tr>
                                <td>Major:</td>
                                <td><asp:Label ID="lblMajor" runat="server"></asp:Label></td>
                            </tr>
                            <tr>
                                <td>Bank Name:</td>
                                <td><asp:Label ID="lblBankName" runat="server"></asp:Label></td>
                            </tr>
                            <tr>
                                <td>Bank Account:</td>
                                <td><asp:Label ID="lblBankAccount" runat="server"></asp:Label></td>
                            </tr>
                            <tr>
                                <td>Account Holder:</td>
                                <td><asp:Label ID="lblBankHolder" runat="server"></asp:Label></td>
                            </tr>
                        </table>
                    </div>
                </asp:Panel>
            </div>
        </div>

        <!-- JavaScript for Modal -->
        <script type="text/javascript">
            function showModal() {
                document.getElementById('StudentInfoModal').style.display = 'block';
            }

            function closeModal() {
                document.getElementById('StudentInfoModal').style.display = 'none';
            }

            // Close modal when clicking outside
            window.onclick = function (event) {
                var modal = document.getElementById('StudentInfoModal');
                if (event.target == modal) {
                    modal.style.display = 'none';
                }
            }
        </script>
    </form>
</body>
</html>