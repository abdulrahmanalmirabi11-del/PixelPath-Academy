<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CoursePlayer.aspx.cs" Inherits="PixelPath_Academy.CoursePlayer" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8">
    <title>Course Player - PixelPath</title>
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

        .form-control { padding: 12px; background: #ffffff; border: 1px solid #ced4da; color: #495057; border-radius: 5px; font-weight: bold; font-size: 1.05em; outline: none; width: 100%; max-width: 400px; box-shadow: 0 2px 5px rgba(0,0,0,0.02); }
        .form-control:focus { border-color: #80bdff; box-shadow: 0 0 0 0.2rem rgba(0,123,255,.25); }

        .progress-container { background: #ffffff; border-radius: 10px; padding: 25px; margin-bottom: 30px; border: 1px solid #e3e6f0; box-shadow: 0 4px 6px rgba(0,0,0,0.03); }
        .progress-bar-bg { background: #e9ecef; border-radius: 10px; height: 20px; width: 100%; overflow: hidden; margin-top: 15px; }
        .progress-bar-fill { background: linear-gradient(90deg, #007bff, #00c6ff); height: 100%; width: 0%; transition: width 0.5s ease-in-out; }

        .task-card { background: #ffffff; border-radius: 10px; border: 1px solid #e3e6f0; border-left: 4px solid #007bff; padding: 25px; margin-bottom: 20px; transition: 0.3s; box-shadow: 0 2px 5px rgba(0,0,0,0.02); }
        .task-card:hover { transform: translateY(-3px); box-shadow: 0 6px 12px rgba(0,0,0,0.08); }
        .task-card h3 { margin-top: 0; color: #2c3e50; font-size: 1.3em; margin-bottom: 15px; }
        .task-card p { color: #495057; line-height: 1.7; font-size: 1em; white-space: pre-wrap; }
        
        .btn-complete { background: #007bff; color: #fff; padding: 12px 25px; border: none; border-radius: 5px; font-weight: bold; cursor: pointer; transition: 0.3s; margin-top: 15px; font-size: 0.95em; }
        .btn-complete:hover { background: #0056b3; transform: translateY(-1px); box-shadow: 0 4px 8px rgba(0,123,255,0.2); }
        
        .completed-badge { background: #d4edda; color: #155724; padding: 10px 20px; border-radius: 5px; font-weight: bold; display: inline-block; border: 1px solid #c3e6cb; margin-top: 15px; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        
        <asp:Panel ID="pnlAdminSidebar" runat="server" Visible="false" CssClass="sidebar">
            <h2>Admin Center</h2>
            <a href="Dashboard.aspx">🧭 Dashboard</a>
            <a href="ManageUsers.aspx">👥 Manage Users</a>
            <a href="ManageInstructors.aspx">👨‍🏫 Instructors</a>
            <a href="ManageCategories.aspx">📂 Categories</a>
            <a href="ManageCourses.aspx">📚 Courses</a>
            <a href="ManageTasks.aspx">📝 Course Tasks QA</a>
            <a href="ManageLiveClasses.aspx">📅 Live Classes</a>
            <a href="ManagePayments.aspx">💳 Payments</a>
            <a href="ManageSupport.aspx">🎧 Support Tickets</a>
            <a href="ManageReviews.aspx">⭐ Reviews</a>
            <a href="ManageVisitors.aspx">👁️ Site Visitors</a>
            <hr />
            <a href="CoursePlayer.aspx" class="active" style="color: #007bff;">📺 Student Portal (Test)</a>
            <a href="Default.aspx">🌐 View Site</a>
            <asp:Button ID="btnLogoutAdmin" runat="server" Text="Log Out" CssClass="btn-logout" OnClick="btnLogout_Click" />
        </asp:Panel>

        <asp:Panel ID="pnlStudentSidebar" runat="server" Visible="false" CssClass="sidebar">
            <h2>Student Portal</h2>
            <a href="MyCourses.aspx">📚 My Courses</a>
            <a href="CoursePlayer.aspx" class="active">📺 Course Player</a>
            <a href="StudentLiveClasses.aspx">📅 Live Classes</a>
            <a href="StudentSupport.aspx">💬 Support & Inquiry</a>
            <a href="StudentReview.aspx">⭐️ Rate a Course</a>
            <a href="StudentInbox.aspx">📥 Inbox (Messages)</a>
            <a href="Profile.aspx">👤 Profile</a>
            <hr />
            <a href="Default.aspx">🌐 View Site</a>
            <asp:Button ID="btnLogoutStudent" runat="server" Text="Log Out" CssClass="btn-logout" OnClick="btnLogout_Click" />
        </asp:Panel>

        <div class="main-content">
            <div class="header-flex">
                <asp:DropDownList ID="ddlTestCourses" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlTestCourses_SelectedIndexChanged" Visible="false"></asp:DropDownList>
            </div>

            <asp:Label ID="lblNoTasks" runat="server" Text="No tasks available for this course yet. Check back later! 📚" ForeColor="#6c757d" Font-Size="1.2em" Visible="false" style="display:block; text-align:center; margin-top:50px; font-weight:bold;"></asp:Label>

            <div class="progress-container" id="ProgressDiv" runat="server">
                <div style="display:flex; justify-content:space-between; font-weight:bold; font-size:1.1em; color:#2c3e50;">
                    <span>Course Progress</span>
                    <asp:Label ID="lblProgressPercent" runat="server" ForeColor="#007bff" Text="0%"></asp:Label>
                </div>
                <div class="progress-bar-bg">
                    <div id="ProgressBarFill" runat="server" class="progress-bar-fill"></div>
                </div>
            </div>

            <asp:Repeater ID="rptTasks" runat="server" OnItemCommand="rptTasks_ItemCommand">
                <ItemTemplate>
                    <div class="task-card" style='<%# Eval("IsCompleted").ToString() == "True" ? "border-left-color: #28a745; background: #f8f9fa;" : "" %>'>
                        <h3><%# Container.ItemIndex + 1 %>. <%# Eval("TaskTitle") %></h3>
                        <p><%# Eval("TaskContent") %></p>
                        
                        <asp:Button ID="btnComplete" runat="server" Text="Mark as Complete ✅" CommandName="CompleteTask" CommandArgument='<%# Eval("Id") %>' CssClass="btn-complete" Visible='<%# Eval("IsCompleted").ToString() == "False" %>' />
                        <asp:Label ID="lblCompleted" runat="server" Text="Completed 🎉" CssClass="completed-badge" Visible='<%# Eval("IsCompleted").ToString() == "True" %>'></asp:Label>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </form>
</body>
</html>