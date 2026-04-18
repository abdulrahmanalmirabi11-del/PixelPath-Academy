<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ManageLiveClasses.aspx.cs" Inherits="PixelPath_Academy.ManageLiveClasses" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8">
    <title>Live Classes QA - Admin Center</title>
    <style>
        /* 🌟 Clean & Comfortable Light Theme 🌟 */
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
        
        .admin-box, .section-box { background: #ffffff; padding: 25px; border-radius: 10px; border: 1px solid #e3e6f0; margin-bottom: 30px; box-shadow: 0 4px 6px rgba(0,0,0,0.03); }
        .section-box h3 { margin-top: 0; color: #007bff; border-bottom: 1px solid #e3e6f0; padding-bottom: 10px; margin-bottom: 20px; font-size: 1.3em; }
        
        .admin-table { width: 100%; border-collapse: collapse; background: #ffffff; border-radius: 8px; overflow: hidden; box-shadow: 0 2px 5px rgba(0,0,0,0.05); margin-bottom: 30px; border: 1px solid #e3e6f0; }
        .admin-table th { background: #f8f9fa; color: #495057; padding: 15px; text-align: left; font-size: 1.05em; border-bottom: 2px solid #e3e6f0; }
        .admin-table td { padding: 15px; border-bottom: 1px solid #e3e6f0; color: #333; vertical-align: top; }
        .admin-table tr:hover { background: #f1f3f5; }
        
        /* أزرار وتنسيقات الجودة المراقبة (محدثة للستايل الفاتح) */
        .btn-join { display: inline-block; background: #eef2f7; color: #007bff; border: 1px solid #007bff; padding: 8px 15px; border-radius: 5px; text-decoration: none; font-weight: bold; transition: 0.3s; }
        .btn-join:hover { background: #007bff; color: #fff; transform: translateY(-2px); box-shadow: 0 2px 5px rgba(0,123,255,0.3); }
        
        .feedback-box { width: 100%; background: #ffffff; border: 1px solid #ced4da; color: #495057; padding: 10px; border-radius: 5px; box-sizing: border-box; margin-bottom: 8px; resize: vertical; font-family: inherit; }
        .feedback-box:focus { outline: none; border-color: #80bdff; box-shadow: 0 0 0 0.2rem rgba(0,123,255,.25); }
        
        .btn-note { background: #ffc107; color: #212529; border: none; padding: 8px 15px; border-radius: 5px; font-weight: bold; cursor: pointer; transition: 0.3s; width: 100%; }
        .btn-note:hover { background: #e0a800; box-shadow: 0 2px 5px rgba(224,168,0,0.3); }

        /* شارة الانتهاء */
        .badge-expired { background-color: #f8d7da; color: #dc3545; padding: 4px 8px; border-radius: 4px; font-size: 0.85em; font-weight: bold; display: inline-block; margin-top: 5px; border: 1px solid #f5c6cb; }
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
            <a href="ManageTasks.aspx">📝 Course Tasks</a>
            <a href="ManageLiveClasses.aspx" class="active">🕵️ Live Classes QA</a>
            <a href="ManagePayments.aspx">💳 Payments</a>
            <a href="ManageSupport.aspx">🎧 Support Tickets</a>
            <a href="ManageReviews.aspx">⭐ Reviews</a>
            <a href="ManageVisitors.aspx">👁️ Site Visitors</a>
            <hr />
            <a href="CoursePlayer.aspx" style="color: #ffc107;">📺 Student Portal</a>
            <a href="Courses.aspx">🌐 View Site</a>
            <asp:Button ID="btnLogout" runat="server" Text="Log Out" CssClass="btn-logout" OnClick="btnLogout_Click" />
        </div>

        <div class="main-content">
            <div class="header-flex"><h2>Quality Assurance: Live Classes 🕵️</h2></div>

            <asp:Label ID="lblGlobalMessage" runat="server" style="display:block; margin-bottom:15px; font-weight:bold; font-size:1.1em;"></asp:Label>

            <div style="display: grid; grid-template-columns: 2.5fr 1fr; gap: 20px;">
                
                <div style="overflow-x: auto;">
                    <asp:GridView ID="GridLiveClasses" runat="server" CssClass="admin-table" AutoGenerateColumns="False" DataKeyNames="Id,InstructorName,Topic"
                        OnRowCommand="GridLiveClasses_RowCommand" GridLines="None" EmptyDataText="No live classes scheduled by instructors yet.">
                        <Columns>
                            <asp:BoundField DataField="Topic" HeaderText="Course / Topic" />
                            <asp:BoundField DataField="InstructorName" HeaderText="Instructor" />
                            
                            <asp:TemplateField HeaderText="Date & Time">
                                <ItemTemplate>
                                    <%# Eval("SessionDate", "{0:dd MMM yyyy - hh:mm tt}") %>
                                    <br />
                                    <asp:Label ID="lblExpired" runat="server" Visible='<%# Convert.ToDateTime(Eval("SessionDate")) < DateTime.Now %>' Text="🔴 Ended" CssClass="badge-expired"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Monitor">
                                <ItemTemplate>
                                    <a href='<%# Eval("MeetingLink") %>' target="_blank" class="btn-join" runat="server" visible='<%# Convert.ToDateTime(Eval("SessionDate")) >= DateTime.Now %>'>👁️ Join Class</a>
                                    
                                    <span runat="server" visible='<%# Convert.ToDateTime(Eval("SessionDate")) < DateTime.Now %>' style="color: #6c757d; font-size: 0.9em; font-style: italic;">Class Finished</span>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Send Feedback">
                                <ItemTemplate>
                                    <div style="display:flex; flex-direction:column;">
                                        <asp:TextBox ID="txtFeedback" runat="server" CssClass="feedback-box" TextMode="MultiLine" Rows="2" placeholder="Write QA notes here..."></asp:TextBox>
                                        <asp:Button ID="btnSendNote" runat="server" Text="Send Note ✉️" CssClass="btn-note" CommandName="SendNote" CommandArgument="<%# Container.DataItemIndex %>" />
                                    </div>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>

                <div>
                    <div class="section-box" style="border-top: 4px solid #007bff;">
                        <h3>📋 QA Guidelines</h3>
                        <p style="color: #495057; font-size: 0.9em; line-height: 1.6;">
                            • <strong>You are the Auditor:</strong> Instructors are responsible for scheduling live sessions. Your job is to randomly join and review them.<br /><br />
                            • <strong>Checklist:</strong> Verify audio clarity, screen sharing quality, and student engagement.<br /><br />
                            • Use the feedback box to send private notes to the instructor. Notes are sent directly to their inbox even if the class has ended.
                        </p>
                    </div>
                </div>

            </div>
        </div>
    </form>
</body>
</html>