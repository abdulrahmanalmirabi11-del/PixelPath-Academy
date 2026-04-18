<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="PixelPath_Academy.Dashboard" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8">
    <title>Dashboard - Admin Center</title>
    <style>
        /* 🌟 Clean Light Theme 🌟 */
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background: #f4f7f6; color: #333; margin: 0; padding: 0; overflow-x: hidden; display: flex; min-height: 100vh; }
        .sidebar { position: fixed; top: 0; left: 0; width: 260px; height: 100vh; background: #ffffff; padding: 20px 15px; box-shadow: 2px 0 10px rgba(0,0,0,0.05); display: flex; flex-direction: column; overflow-y: auto; box-sizing: border-box; z-index: 1000; border-right: 1px solid #e3e6f0; }
        .sidebar h2 { color: #2c3e50; margin-top: 0; font-size: 1.5em; border-bottom: 2px solid #f8f9fa; padding-bottom: 15px; text-align: center; }
        .sidebar a { color: #555; text-decoration: none; padding: 10px 15px; margin-bottom: 5px; border-radius: 5px; transition: 0.3s; display: block; font-weight: 600; font-size: 0.95em; }
        .sidebar a:hover, .sidebar a.active { background: #eef2f7; color: #007bff; border-left: 4px solid #007bff; }
        .sidebar hr { border: 0; border-top: 1px solid #e3e6f0; width: 100%; margin: 15px 0; }
        .btn-logout { background: #dc3545; color: white; border: none; padding: 10px; width: 100%; border-radius: 5px; cursor: pointer; font-weight: bold; margin-top: auto; transition: 0.3s; }
        .btn-logout:hover { background: #c82333; }
        
        .main-content { margin-left: 260px; width: calc(100% - 260px); min-height: 100vh; padding: 30px 40px; background: #f4f7f6; box-sizing: border-box; }
        .header-flex { display: flex; justify-content: space-between; align-items: center; border-bottom: 2px solid #e3e6f0; padding-bottom: 15px; margin-bottom: 25px; }
        
        .section-box { background: #ffffff; padding: 25px; border-radius: 10px; border: 1px solid #e3e6f0; margin-bottom: 30px; box-shadow: 0 4px 6px rgba(0,0,0,0.03); }
        .section-box h3 { margin-top: 0; color: #007bff; border-bottom: 1px solid #e3e6f0; padding-bottom: 10px; margin-bottom: 20px; font-size: 1.3em; }
        
        .form-group { margin-bottom: 15px; display: flex; flex-direction: column; }
        .form-control { width: 100%; padding: 10px; background: #ffffff; border: 1px solid #ced4da; color: #495057; border-radius: 5px; box-sizing: border-box; transition: 0.3s; font-family: inherit;}
        .form-control:focus { border-color: #80bdff; outline: none; box-shadow: 0 0 0 0.2rem rgba(0,123,255,.25); }
        .btn-action, .btn-send { background: #007bff; color: #fff; padding: 12px 20px; border: none; border-radius: 5px; font-weight: bold; cursor: pointer; transition: 0.3s; width: 100%; margin-top: 10px; font-size: 1em; }
        .btn-action:hover, .btn-send:hover { background: #0056b3; transform: translateY(-2px); }
        .btn-send { width: auto; padding: 10px 25px; }
        
        .grid-view { width: 100%; border-collapse: collapse; background: #ffffff; border-radius: 8px; overflow: hidden; margin-bottom: 15px; border: 1px solid #e3e6f0;}
        .grid-view th { background: #f8f9fa; color: #495057; padding: 15px; text-align: left; font-size: 0.95em; border-bottom: 2px solid #e3e6f0;}
        .grid-view td { padding: 15px; border-bottom: 1px solid #e3e6f0; color: #333; vertical-align: middle; }
        
        .stats-container { display: flex; gap: 20px; margin-bottom: 30px; flex-wrap: wrap; }
        .stat-card { background: #ffffff; padding: 25px; border-radius: 10px; flex: 1; min-width: 200px; border: 1px solid #e3e6f0; border-left: 4px solid #007bff; box-shadow: 0 2px 5px rgba(0,0,0,0.04); transition: 0.3s; }
        .stat-card:hover { transform: translateY(-3px); box-shadow: 0 6px 12px rgba(0,0,0,0.08); }
        .stat-card h3 { margin: 0; color: #6c757d; font-size: 0.9em; font-weight: bold; text-transform: uppercase; }
        .stat-card h1 { margin: 15px 0 0 0; color: #2c3e50; font-size: 2.8em; font-weight: bold; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="sidebar">
            <h2>Admin Center</h2>
            <a href="Dashboard.aspx" class="active">🧭 Dashboard</a>
            <a href="ManageUsers.aspx">👥 Manage Users</a>
            <a href="ManageInstructors.aspx">👨‍🏫 Instructors</a>
            <a href="ManageCategories.aspx">📂 Categories</a>
            <a href="ManageCourses.aspx">📚 Courses</a>
            <a href="ManageTasks.aspx">📝 Course Tasks</a>
            <a href="ManageLiveClasses.aspx">📅 Live Classes</a>
            <a href="ManagePayments.aspx">💳 Payments</a>
            <a href="ManageSupport.aspx">🎧 Support Tickets</a>
            <a href="ManageReviews.aspx">⭐ Reviews</a>
            <a href="ManageVisitors.aspx">👁️ Site Visitors</a>
            <hr />
            <a href="CoursePlayer.aspx" style="color: #ffc107;">📺 Student Portal</a>
            <a href="Default.aspx">🌐 View Site</a>
            <asp:Button ID="btnLogout" runat="server" Text="Log Out" CssClass="btn-logout" OnClick="btnLogout_Click" />
        </div>

        <div class="main-content">
            <h2 style="margin-top:0; font-size:2em; border-bottom:2px solid #e3e6f0; padding-bottom:15px; color:#2c3e50;">Welcome, <asp:Label ID="lblName" runat="server" style="color:#007bff;"></asp:Label>!</h2>

            <asp:Panel ID="pnlAdmin" runat="server" Visible="false">
                <div class="stats-container">
                    <div class="stat-card">
                        <h3>Total Students</h3>
                        <h1><asp:Label ID="lblTotalUsers" runat="server" Text="0"></asp:Label></h1>
                    </div>
                    <div class="stat-card" style="border-left-color: #28a745;">
                        <h3>Active Courses</h3>
                        <h1 style="color:#28a745;"><asp:Label ID="lblTotalCourses" runat="server" Text="0"></asp:Label></h1>
                    </div>
                    <div class="stat-card" style="border-left-color: #ffc107;">
                        <h3>Pending Enrollments</h3>
                        <h1 style="color:#ffc107;"><asp:Label ID="lblPending" runat="server" Text="0"></asp:Label></h1>
                    </div>
                </div>

                <div style="display: grid; grid-template-columns: 2fr 1fr; gap: 20px;">
                    <div>
                        <div class="section-box" style="margin-bottom: 20px;">
                            <h3>Recent Enrollment Requests</h3>
                            <asp:GridView ID="GridEnrollments" runat="server" CssClass="grid-view" AutoGenerateColumns="False" EmptyDataText="No pending enrollments.">
                                <Columns>
                                    <asp:BoundField DataField="UserEmail" HeaderText="Student Email" />
                                    <asp:BoundField DataField="CourseName" HeaderText="Course" />
                                    <asp:BoundField DataField="CardName" HeaderText="Card Holder" />
                                    <asp:BoundField DataField="Status" HeaderText="Status" />
                                </Columns>
                            </asp:GridView>
                        </div>

                        <div class="section-box">
                            <h3>Send Notification to Student</h3>
                            <div class="form-group"><asp:TextBox ID="txtReceiver" runat="server" CssClass="form-control" placeholder="Student Email"></asp:TextBox></div>
                            <div class="form-group"><asp:TextBox ID="txtSubject" runat="server" CssClass="form-control" placeholder="Subject"></asp:TextBox></div>
                            <div class="form-group"><asp:TextBox ID="txtMessage" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="4" placeholder="Message..."></asp:TextBox></div>
                            <asp:Button ID="btnSendMessage" runat="server" Text="Send Message ✉️" CssClass="btn-send" OnClick="btnSendMessage_Click" />
                            <asp:Label ID="lblMsgStatus" runat="server" Font-Bold="true" style="display:block; margin-top:10px; color:#28a745;"></asp:Label>
                        </div>
                    </div>

                    <div>
                        <div class="section-box" style="border-top: 4px solid #ffc107;">
                            <h3 style="color: #ffc107; text-align:center;">🚀 Quick Actions</h3>
                            <a href="ManageCourses.aspx" class="btn-action" style="display:block; text-align:center; background:#28a745; margin-bottom:10px; text-decoration:none;">+ Add New Course</a>
                            <a href="ManageLiveClasses.aspx" class="btn-action" style="display:block; text-align:center; background:#17a2b8; margin-bottom:10px; text-decoration:none;">📅 Schedule Live</a>
                            <a href="ManageSupport.aspx" class="btn-action" style="display:block; text-align:center; background:#dc3545; color:#fff; text-decoration:none;">💬 View Tickets</a>
                        </div>

                        <div class="section-box" style="border-top: 4px solid #007bff;">
                            <h3>📌 Admin Memo</h3>
                            <p style="color: #495057; font-size: 0.9em; line-height: 1.6;">
                                Welcome to the PixelPath admin portal. Remember to review pending support tickets and approve new student enrollments daily.
                            </p>
                            <hr style="border-color: #e3e6f0; margin:15px 0;" />
                            <p style="color: #6c757d; font-size: 0.85em;">
                                💡 <strong>Pro Tip:</strong> Keep course content updated to increase student engagement and positive reviews.
                            </p>
                        </div>
                    </div>
                </div>
            </asp:Panel>

            <asp:Panel ID="pnlMember" runat="server" Visible="false">
                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px;">
                    <div class="section-box">
                        <h3>My Course Enrollments</h3>
                        <asp:GridView ID="GridMyCourses" runat="server" CssClass="grid-view" AutoGenerateColumns="False" EmptyDataText="You haven't enrolled in any courses yet.">
                            <Columns>
                                <asp:BoundField DataField="CourseName" HeaderText="Course Name" />
                                <asp:BoundField DataField="EnrollDate" HeaderText="Date Applied" DataFormatString="{0:dd/MM/yyyy}" />
                                <asp:BoundField DataField="Status" HeaderText="Status" />
                            </Columns>
                        </asp:GridView>
                    </div>

                    <div class="section-box">
                        <h3>My Inbox (Messages from Admin)</h3>
                        <asp:GridView ID="GridMyMessages" runat="server" CssClass="grid-view" AutoGenerateColumns="False" EmptyDataText="No new messages in your inbox.">
                            <Columns>
                                <asp:BoundField DataField="Subject" HeaderText="Subject" />
                                <asp:BoundField DataField="Body" HeaderText="Message Content" />
                                <asp:BoundField DataField="DateSent" HeaderText="Date Received" DataFormatString="{0:dd/MM/yyyy}" />
                            </Columns>
                        </asp:GridView>
                    </div>
                </div>
            </asp:Panel>
        </div>
    </form>
</body>
</html>