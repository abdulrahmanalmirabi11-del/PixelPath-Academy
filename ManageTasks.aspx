<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ManageTasks.aspx.cs" Inherits="PixelPath_Academy.ManageTasks" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8">
    <title>Review Course Tasks - Admin</title>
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
        .section-box h3 { margin-top: 0; color: #007bff; border-bottom: 1px solid #e3e6f0; padding-bottom: 10px; margin-bottom: 20px; font-size: 1.3em; }
        
        .admin-table { width: 100%; border-collapse: collapse; background: #ffffff; border-radius: 8px; overflow: hidden; margin-top: 10px; border: 1px solid #e3e6f0; box-shadow: 0 2px 5px rgba(0,0,0,0.05); }
        .admin-table th { background: #f8f9fa; color: #495057; padding: 15px; text-align: left; font-size: 1.05em; border-bottom: 2px solid #e3e6f0;}
        .admin-table td { padding: 15px; border-bottom: 1px solid #e3e6f0; color: #333; vertical-align: top; }
        .admin-table tr:hover { background: #f1f3f5; }
        
        .form-control { width: 100%; padding: 10px; background: #ffffff; border: 1px solid #ced4da; color: #495057; border-radius: 5px; box-sizing: border-box; transition: 0.3s; font-family: inherit;}
        .form-control:focus { border-color: #80bdff; outline: none; box-shadow: 0 0 0 0.2rem rgba(0,123,255,.25); }
        
        .btn-note { background: #ffc107; color: #212529; padding: 8px 12px; border: none; border-radius: 4px; font-weight: bold; cursor: pointer; transition: 0.3s; margin-top: 5px; font-size: 0.85em; }
        .btn-note:hover { background: #e0a800; }
        
        .task-content-preview { background: #f8f9fa; padding: 10px; border-radius: 5px; border: 1px solid #e3e6f0; font-size: 0.9em; max-height: 80px; overflow-y: auto; color: #495057; }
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
            <a href="ManageTasks.aspx" class="active">📝 Course Tasks QA</a>
            <a href="ManageLiveClasses.aspx">📅 Live Classes</a>
            <a href="ManagePayments.aspx">💳 Payments</a>
            <a href="ManageSupport.aspx">🎧 Support Tickets</a>
            <a href="ManageReviews.aspx">⭐ Reviews</a>
            <a href="ManageVisitors.aspx">👁️ Site Visitors</a>
            <hr />
            <a href="CoursePlayer.aspx" style="color: #ffc107;">📺 Student Portal (Test)</a>
            <a href="Default.aspx">🌐 View Site</a>
            <asp:Button ID="btnLogout" runat="server" Text="Log Out" CssClass="btn-logout" OnClick="btnLogout_Click" />
        </div>

        <div class="main-content">
            <div class="header-flex"><h2>Quality Assurance: Course Tasks 🕵️‍♂️</h2></div>

            <asp:Label ID="lblMessage" runat="server" style="display:block; margin-bottom:15px; font-weight:bold;"></asp:Label>

            <div style="display: grid; grid-template-columns: 2.5fr 1fr; gap: 20px;">
                
                <div style="overflow-x: auto;">
                    <asp:GridView ID="GridTasks" runat="server" CssClass="admin-table" AutoGenerateColumns="False" DataKeyNames="Id"
                        OnRowCommand="GridTasks_RowCommand" GridLines="None" EmptyDataText="Instructors haven't added any tasks yet.">
                        <Columns>
                            <asp:BoundField DataField="CourseName" HeaderText="Course" />
                            <asp:BoundField DataField="TaskTitle" HeaderText="Task Title" />
                            <asp:TemplateField HeaderText="Content Preview">
                                <ItemTemplate>
                                    <div class="task-content-preview"><%# Eval("TaskContent") %></div>
                                </ItemTemplate>
                            </asp:TemplateField>
                            
                            <asp:TemplateField HeaderText="Send Feedback to Instructor">
                                <ItemTemplate>
                                    <asp:TextBox ID="txtAdminNote" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="2" placeholder="Write QA notes here..." Text='<%# Eval("AdminNote") %>'></asp:TextBox>
                                    <asp:Button ID="btnSaveNote" runat="server" Text="Send Note ✉️" CommandName="SaveNote" CommandArgument='<%# Eval("Id") %>' CssClass="btn-note" />
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>

                <div>
                    <div class="section-box" style="border-top: 4px solid #007bff;">
                        <h3 style="color: #007bff;">📋 QA Guidelines</h3>
                        <p style="color: #495057; font-size: 0.9em; line-height: 1.6;">
                            • <strong>You are the Auditor:</strong> Instructors are responsible for adding content. Your job is to review it.<br /><br />
                            • Use the feedback box to ask instructors to fix typos, update links, or clarify instructions.<br /><br />
                            • Notes saved here will be visible on the Instructor's Dashboard.
                        </p>
                    </div>
                </div>

            </div>
        </div>
    </form>
</body>
</html>