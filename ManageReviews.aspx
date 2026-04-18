<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ManageReviews.aspx.cs" Inherits="PixelPath_Academy.ManageReviews" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8">
    <title>Manage Reviews - PixelPath Admin</title>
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
        
        .status-badge { padding: 5px 12px; border-radius: 15px; font-size: 0.85em; font-weight: bold; display: inline-block; white-space: nowrap;}
        .comment-box { background: #f8f9fa; padding: 12px; border-radius: 5px; border: 1px solid #e3e6f0; font-size: 0.95em; max-width: 300px; overflow-wrap: break-word; line-height: 1.5; color: #495057; }
        .star-rating { color: #ffc107; font-weight: bold; font-size: 1.2em; text-shadow: 0 0 2px rgba(255,193,7,0.3); }
        
        .btn-publish { background: #28a745; color: #fff; padding: 8px 12px; border: none; border-radius: 4px; font-weight: bold; cursor: pointer; font-size: 0.85em; transition: 0.3s; margin-right: 5px; }
        .btn-publish:hover { background: #218838; transform: translateY(-1px); box-shadow: 0 2px 5px rgba(40,167,69,0.3); }
        .btn-hide { background: #6c757d; color: #fff; padding: 8px 12px; border: none; border-radius: 4px; font-weight: bold; cursor: pointer; font-size: 0.85em; transition: 0.3s; }
        .btn-hide:hover { background: #5a6268; transform: translateY(-1px); box-shadow: 0 2px 5px rgba(108,117,125,0.3); }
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
            <a href="ManageReviews.aspx" class="active">⭐ Reviews</a>
            <a href="ManageVisitors.aspx">👁️ Site Visitors</a>
            <hr />
            <a href="CoursePlayer.aspx" style="color: #ffc107;">📺 Student Portal</a>
            <a href="Default.aspx">🌐 View Site</a>
            <asp:Button ID="btnLogout" runat="server" Text="Log Out" CssClass="btn-logout" OnClick="btnLogout_Click" />
        </div>

        <div class="main-content">
            <div class="header-flex"><h2>Course Reviews Moderation</h2></div>
            <asp:Label ID="lblMessage" runat="server" style="display:block; margin-bottom:15px; font-weight:bold;"></asp:Label>

            <div style="display: grid; grid-template-columns: 2.5fr 1fr; gap: 20px;">
                
                <div style="overflow-x: auto;">
                    <asp:GridView ID="GridReviews" runat="server" CssClass="admin-table" AutoGenerateColumns="False" DataKeyNames="Id" OnRowCommand="GridReviews_RowCommand" GridLines="None" EmptyDataText="No reviews yet! 🌟">
                        <Columns>
                            <asp:BoundField DataField="CourseName" HeaderText="Course" />
                            <asp:BoundField DataField="UserEmail" HeaderText="Student" />
                            <asp:TemplateField HeaderText="Rating">
                                <ItemTemplate><span class="star-rating"><%# Eval("Rating") %> / 5 ⭐</span></ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Comment">
                                <ItemTemplate><div class="comment-box"><%# Eval("Comment") %></div></ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Status">
                                <ItemTemplate>
                                    <span class="status-badge" style='<%# Eval("Status").ToString() == "Pending" ? "background:#fff3cd; color:#856404; border:1px solid #ffeeba;" : (Eval("Status").ToString() == "Approved" ? "background:#d4edda; color:#155724; border:1px solid #c3e6cb;" : "background:#e2e3e5; color:#383d41; border:1px solid #d6d8db;") %>'>
                                        <%# Eval("Status").ToString() == "Approved" ? "Published 🌐" : (Eval("Status").ToString() == "TextHidden" ? "Text Hidden 🙈" : Eval("Status")) %>
                                    </span>
                                </ItemTemplate>
                            </asp:TemplateField>
                            
                            <asp:TemplateField HeaderText="Moderation Actions">
                                <ItemTemplate>
                                    <asp:Button ID="btnApprove" runat="server" Text="Publish 🌐" CommandName="PublishReview" CommandArgument='<%# Eval("Id") %>' CssClass="btn-publish" Visible='<%# Eval("Status").ToString() != "Approved" %>' />
                                    <asp:Button ID="btnHide" runat="server" Text="Hide Comment 🙈" CommandName="HideReview" CommandArgument='<%# Eval("Id") %>' CssClass="btn-hide" Visible='<%# Eval("Status").ToString() == "Approved" %>' />
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>

                <div>
                    <div class="section-box" style="border-top: 4px solid #ffc107;">
                        <h3 style="color: #ffc107;">⭐ Moderation Rules</h3>
                        <p style="color: #495057; font-size: 0.9em; line-height: 1.6;">
                            • Click <strong>Publish</strong> to make the review visible on the course's public page.<br /><br />
                            • If a published review violates guidelines, you can click <strong>Hide Comment</strong> at any time to remove the text from the public view without deleting the student's rating.
                        </p>
                    </div>
                </div>

            </div>
        </div>
    </form>
</body>
</html>