<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ManageVisitors.aspx.cs" Inherits="PixelPath_Academy.ManageVisitors" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8">
    <title>Site Visitors - PixelPath Admin</title>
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
        .header-flex h2 { margin: 0; color: #2c3e50; font-size: 1.8em; }
        
        .section-box { background: #ffffff; padding: 25px; border-radius: 10px; border: 1px solid #e3e6f0; margin-bottom: 25px; box-shadow: 0 4px 6px rgba(0,0,0,0.03); }
        
        .admin-table { width: 100%; border-collapse: collapse; background: #ffffff; border-radius: 8px; overflow: hidden; margin-top: 10px; border: 1px solid #e3e6f0; box-shadow: 0 2px 5px rgba(0,0,0,0.05); }
        .admin-table th { background: #f8f9fa; color: #495057; padding: 15px; text-align: left; font-size: 1.05em; border-bottom: 2px solid #e3e6f0;}
        .admin-table td { padding: 15px; border-bottom: 1px solid #e3e6f0; color: #333; vertical-align: middle; }
        .admin-table tr:hover { background: #f1f3f5; }
        
        .stats-container { display: flex; gap: 20px; margin-bottom: 30px; }
        .stat-card { background: #ffffff; padding: 25px; border-radius: 10px; flex: 1; border: 1px solid #e3e6f0; border-left: 4px solid #007bff; box-shadow: 0 2px 4px rgba(0,0,0,0.04); transition: 0.3s; }
        .stat-card:hover { transform: translateY(-3px); box-shadow: 0 6px 12px rgba(0,0,0,0.08); }
        .stat-card h3 { margin: 0; color: #6c757d; font-size: 0.9em; font-weight: bold; text-transform: uppercase; letter-spacing: 1px; }
        .stat-card h1 { margin: 15px 0 0 0; color: #2c3e50; font-size: 2.5em; font-weight: bold; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="sidebar">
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
            <a href="ManageVisitors.aspx" class="active">👁️ Site Visitors</a>
            <hr />
            <a href="CoursePlayer.aspx" style="color: #ffc107;">📺 Student Portal</a>
            <a href="Default.aspx">🌐 View Site</a>
            <asp:Button ID="btnLogout" runat="server" Text="Log Out" CssClass="btn-logout" OnClick="btnLogout_Click" />
        </div>

        <div class="main-content">
            <div class="header-flex"><h2>Traffic & Visitors Analytics</h2></div>
            
            <div class="stats-container">
                <div class="stat-card">
                    <h3>Total Lifetime Views</h3>
                    <h1><asp:Label ID="lblTotalViews" runat="server" Text="0"></asp:Label></h1>
                </div>
                <div class="stat-card" style="border-left-color: #17a2b8;">
                    <h3>Views Today</h3>
                    <h1 style="color: #17a2b8;"><asp:Label ID="lblTodayViews" runat="server" Text="0"></asp:Label></h1>
                </div>
            </div>

            <div style="display: grid; grid-template-columns: 2fr 1fr; gap: 20px;">
                
                <div>
                    <asp:GridView ID="GridVisitors" runat="server" CssClass="admin-table" AutoGenerateColumns="False" GridLines="None" EmptyDataText="No visitor data recorded yet.">
                        <Columns>
                            <asp:BoundField DataField="Id" HeaderText="Visit ID" />
                            <asp:BoundField DataField="IPAddress" HeaderText="IP Address" />
                            <asp:BoundField DataField="PageVisited" HeaderText="Page Visited" />
                            <asp:BoundField DataField="VisitDate" HeaderText="Date & Time" DataFormatString="{0:dd MMM yyyy - hh:mm tt}" />
                        </Columns>
                    </asp:GridView>
                </div>

                <div>
                    <div class="section-box" style="border-top: 4px solid #007bff;">
                        <h3 style="color: #007bff;">👁️ Traffic Insights</h3>
                        <p style="color: #495057; font-size: 0.9em; line-height: 1.6;">
                            • This table tracks all unique hits to your main website pages.<br /><br />
                            • Use this data to understand which courses are getting the most attention.<br /><br />
                            • High traffic but low enrollments? Consider adjusting course prices or improving the descriptions.
                        </p>
                    </div>
                </div>

            </div>
        </div>
    </form>
</body>
</html>