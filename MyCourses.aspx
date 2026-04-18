<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MyCourses.aspx.cs" Inherits="PixelPath_Academy.MyCourses" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8">
    <title>My Learning Library - PixelPath</title>
    <style>
        /* 🌟 Clean Light Theme 🌟 */
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background: #f4f7f6; color: #333; margin: 0; padding: 0; overflow-x: hidden; display: flex; min-height: 100vh; }
        
        .sidebar { position: fixed; top: 0; left: 0; width: 260px; height: 100vh; background: #ffffff; padding: 20px 15px; box-shadow: 2px 0 10px rgba(0,0,0,0.05); display: flex; flex-direction: column; overflow-y: auto; box-sizing: border-box; z-index: 1000; border-right: 1px solid #e3e6f0; }
        .sidebar h2 { color: #2c3e50; margin-top: 0; font-size: 1.5em; border-bottom: 2px solid #f8f9fa; padding-bottom: 15px; text-align: center; }
        .sidebar a { color: #555; text-decoration: none; padding: 10px 15px; margin-bottom: 5px; border-radius: 5px; transition: 0.3s; display: block; font-weight: 600; font-size: 0.95em; position: relative; }
        .sidebar a:hover, .sidebar a.active { background: #eef2f7; color: #007bff; border-left: 4px solid #007bff; }
        .sidebar hr { border: 0; border-top: 1px solid #e3e6f0; width: 100%; margin: 15px 0; }
        .btn-logout { background: #dc3545; color: white; border: none; padding: 10px; width: 100%; border-radius: 5px; cursor: pointer; font-weight: bold; margin-top: auto; transition: 0.3s; }
        .btn-logout:hover { background: #c82333; }

        .notification-badge { background: #dc3545; color: white; font-size: 0.75em; padding: 2px 6px; border-radius: 50%; position: absolute; right: 15px; top: 12px; font-weight: bold; box-shadow: 0 0 5px rgba(220,53,69,0.3); }

        .main-content { margin-left: 260px; width: calc(100% - 260px); min-height: 100vh; padding: 30px 40px; background: #f4f7f6; box-sizing: border-box; }
        .header-flex { border-bottom: 2px solid #e3e6f0; padding-bottom: 15px; margin-bottom: 25px; }
        .header-flex h2 { margin: 0; color: #2c3e50; font-size: 1.8em; }

        .layout-grid { display: grid; grid-template-columns: 2.5fr 1fr; gap: 25px; align-items: start; }
        .course-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(280px, 1fr)); gap: 20px; }
        
        .course-card { background: #ffffff; border-radius: 10px; border: 1px solid #e3e6f0; padding: 25px; transition: 0.3s; box-shadow: 0 4px 6px rgba(0,0,0,0.03); display: flex; flex-direction: column; }
        .course-card:hover { transform: translateY(-3px); box-shadow: 0 8px 15px rgba(0,0,0,0.08); }
        
        .card-approved { border-top: 4px solid #28a745; }
        .card-pending { border-top: 4px solid #ffc107; }
        .card-rejected { border-top: 4px solid #dc3545; }

        .course-title { font-size: 1.25em; font-weight: bold; color: #2c3e50; margin-bottom: 10px; line-height: 1.4;}
        
        .course-status { padding: 5px 12px; border-radius: 15px; font-size: 0.85em; font-weight: bold; display: inline-block; margin-bottom: 15px; align-self: flex-start;}
        .status-approved { background: #d4edda; border: 1px solid #c3e6cb; color: #155724; }
        .status-pending { background: #fff3cd; border: 1px solid #ffeeba; color: #856404; }
        .status-rejected { background: #f8d7da; border: 1px solid #f5c6cb; color: #721c24; }
        
        .course-date { color: #6c757d; font-size: 0.9em; margin-bottom: 20px; font-weight: 500;}
        
        .btn-go { background: #007bff; color: #fff; padding: 12px; border: none; border-radius: 5px; font-weight: bold; cursor: pointer; text-align: center; text-decoration: none; transition: 0.3s; margin-top: auto; font-size: 1em;}
        .btn-go:hover { background: #0056b3; box-shadow: 0 4px 8px rgba(0,123,255,0.2); }
        .btn-disabled { background: #e9ecef; color: #6c757d; padding: 12px; border: 1px solid #ced4da; border-radius: 5px; font-weight: bold; text-align: center; cursor: not-allowed; margin-top: auto; }
        .btn-reject-action { background: transparent; color: #dc3545; border: 1px solid #dc3545; padding: 12px; border-radius: 5px; font-weight: bold; text-align: center; text-decoration: none; transition: 0.3s; margin-top: auto; }
        .btn-reject-action:hover { background: #dc3545; color: white; }

        .side-widget { background: #ffffff; padding: 20px; border-radius: 10px; border: 1px solid #e3e6f0; margin-bottom: 20px; box-shadow: 0 2px 5px rgba(0,0,0,0.02); }
        .side-widget h3 { margin-top: 0; border-bottom: 2px solid #f8f9fa; padding-bottom: 10px; font-size: 1.1em; color: #2c3e50;}
        .side-widget p { color: #495057; font-size: 0.9em; line-height: 1.6; margin-bottom: 0; }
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
            <a href="MyCourses.aspx" class="active" style="color: #007bff;">📚 My Courses (Test)</a>
            <a href="CoursePlayer.aspx">📺 Course Player (Test)</a>
            <a href="Default.aspx">🌐 View Site</a>
            <asp:Button ID="btnLogoutAdmin" runat="server" Text="Log Out" CssClass="btn-logout" OnClick="btnLogout_Click" />
        </asp:Panel>

        <asp:Panel ID="pnlStudentSidebar" runat="server" Visible="false" CssClass="sidebar">
            <h2>Student Portal</h2>
            <a href="MyCourses.aspx" class="active">📚 My Courses</a>
            <a href="CoursePlayer.aspx">📺 Course Player</a>
            <a href="StudentLiveClasses.aspx">📅 Live Classes</a>
            <a href="StudentSupport.aspx">💬 Support & Inquiry</a>
            <a href="StudentReview.aspx">⭐️ Rate a Course</a>
            <a href="StudentInbox.aspx">
                📥 Inbox (Messages) 
                <asp:Label ID="lblMsgBadge" runat="server" CssClass="notification-badge" Visible="false"></asp:Label>
            </a>
            <a href="Profile.aspx">👤 Profile</a>
            <hr />
            <a href="Default.aspx">🌐 View Site</a>
            <asp:Button ID="btnLogoutStudent" runat="server" Text="Log Out" CssClass="btn-logout" OnClick="btnLogout_Click" />
        </asp:Panel>

        <div class="main-content">
            <div class="header-flex">
                <h2>My Learning Library 📚</h2>
            </div>

            <div class="layout-grid">
                
                <div>
                    <asp:Label ID="lblNoCourses" runat="server" Text="You haven't enrolled in any courses yet." ForeColor="Gray" Font-Size="1.2em" Visible="false"></asp:Label>

                    <div class="course-grid">
                        <asp:Repeater ID="rptMyCourses" runat="server">
                            <ItemTemplate>
                                <div class='<%# "course-card " + (Eval("Status").ToString() == "Approved" ? "card-approved" : (Eval("Status").ToString() == "Rejected" ? "card-rejected" : "card-pending")) %>'>
                                    <div class="course-title"><%# Eval("CourseName") %></div>
                                    <span class='<%# Eval("Status").ToString() == "Approved" ? "course-status status-approved" : (Eval("Status").ToString() == "Rejected" ? "course-status status-rejected" : "course-status status-pending") %>'>
                                        <%# Eval("Status").ToString() == "Approved" ? "✔ Approved" : (Eval("Status").ToString() == "Rejected" ? "✖ Rejected" : "⏳ Pending Approval") %>
                                    </span>
                                    <div class="course-date">Enrolled on: <%# Eval("EnrollDate", "{0:dd MMM yyyy}") %></div>
                                    
                                    <%# Eval("Status").ToString() == "Approved" ? "<a href='CoursePlayer.aspx' class='btn-go'>Go to Course 🚀</a>" : "" %>
                                    <%# Eval("Status").ToString() == "Pending" ? "<div class='btn-disabled'>Waiting for Admin...</div>" : "" %>
                                    <%# Eval("Status").ToString() == "Rejected" ? "<a href='StudentInbox.aspx' class='btn-reject-action'>View Reason in Inbox 📥</a>" : "" %>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                </div>

                <div>
                    <div class="side-widget" style="border-top: 4px solid #28a745;">
                        <h3 style="color: #28a745;">🚀 Welcome Back!</h3>
                        <p>Keep up the momentum. Consistency is the key to mastering new skills. Jump back into your course and continue learning.</p>
                    </div>
                    
                    <div class="side-widget" style="border-top: 4px solid #007bff;">
                        <h3 style="color: #007bff;">📢 Updates</h3>
                        <p>Don't forget to check the <strong>Live Classes</strong> schedule to join interactive sessions with your instructors.</p>
                    </div>
                </div>

            </div>
        </div>
    </form>
</body>
</html>