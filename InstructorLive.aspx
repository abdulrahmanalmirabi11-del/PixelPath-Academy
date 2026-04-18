<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="InstructorLive.aspx.cs" Inherits="PixelPath_Academy.InstructorLive" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8">
    <title>Live Classes - Instructor Portal</title>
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

        .content-wrapper { margin-left: 260px; width: calc(100% - 260px); display: flex; min-height: 100vh; background: #f4f7f6; }
        .main-column { flex: 1; padding: 30px 40px; box-sizing: border-box; overflow-x: auto;}
        
        .header-flex { border-bottom: 2px solid #e3e6f0; padding-bottom: 15px; margin-bottom: 25px; }
        .header-flex h2 { margin: 0; color: #2c3e50; font-size: 1.8em; }

        .form-box { background: #ffffff; padding: 25px; border-radius: 10px; border: 1px solid #e3e6f0; margin-bottom: 25px; box-shadow: 0 4px 6px rgba(0,0,0,0.03); }
        .form-box h3 { margin-top: 0; color: #007bff; border-bottom: 1px solid #e3e6f0; padding-bottom: 10px; margin-bottom: 20px; font-size: 1.3em; }
        .form-group { margin-bottom: 15px; }
        .form-group label { display: block; margin-bottom: 5px; color: #495057; font-weight: bold; font-size: 0.9em; }
        .form-control { width: 100%; padding: 10px; background: #ffffff; border: 1px solid #ced4da; color: #495057; border-radius: 5px; box-sizing: border-box; font-family: inherit; transition: 0.3s;}
        .form-control:focus { border-color: #80bdff; outline: none; box-shadow: 0 0 0 0.2rem rgba(0,123,255,.25); }
        .btn-submit { background: #007bff; color: #fff; padding: 10px 20px; border: none; border-radius: 5px; font-weight: bold; cursor: pointer; transition: 0.3s; font-size: 1em; }
        .btn-submit:hover { background: #0056b3; transform: translateY(-1px); box-shadow: 0 4px 8px rgba(0,123,255,0.2); }
        
        /* تنسيق الجداول الجديد */
        .admin-table { width: 100%; border-collapse: collapse; background: #ffffff; border-radius: 8px; overflow: hidden; margin-top: 20px; border: 1px solid #e3e6f0; box-shadow: 0 2px 5px rgba(0,0,0,0.05); }
        .admin-table th { background: #f8f9fa; color: #495057; padding: 15px; text-align: left; border-bottom: 2px solid #e3e6f0; font-size: 1.05em;}
        .admin-table td { padding: 15px; border-bottom: 1px solid #e3e6f0; color: #333; }
        .admin-table tr:hover { background: #f1f3f5; }
        
        .btn-link { display: inline-block; background: #eef2f7; color: #007bff; border: 1px solid #007bff; padding: 6px 12px; border-radius: 4px; text-decoration: none; font-weight: bold; font-size: 0.85em; transition: 0.3s; }
        .btn-link:hover { background: #007bff; color: #fff; }
        
        .edit-btn { color: #007bff; text-decoration: none; font-weight: bold; margin-right: 10px; transition: 0.3s; font-size: 0.9em;}
        .edit-btn:hover { text-decoration: underline; }

        .badge-expired { background-color: #f8d7da; color: #dc3545; padding: 4px 8px; border-radius: 4px; font-size: 0.85em; font-weight: bold; display: inline-block; margin-top: 5px; border: 1px solid #f5c6cb; }

        /* الشريط الجانبي الأيمن */
        .right-sidebar { width: 320px; background: #ffffff; border-left: 1px solid #e3e6f0; padding: 25px 20px; box-sizing: border-box; display: flex; flex-direction: column; gap: 30px; }
        .widget { background: #ffffff; border: 1px solid #e3e6f0; border-radius: 10px; padding: 15px; box-shadow: 0 2px 5px rgba(0,0,0,0.02); }
        .widget h3 { margin-top: 0; font-size: 1.1em; border-bottom: 2px solid #f8f9fa; padding-bottom: 10px; color: #2c3e50; display: flex; justify-content: space-between; align-items: center;}
        .alert-card { background: #f8f9fa; border-left: 3px solid #007bff; padding: 10px; border-radius: 5px; margin-bottom: 10px; font-size: 0.9em; border: 1px solid #eee; border-left-width: 3px; }
        .alert-card.msg { border-left-color: #28a745; }
        .alert-title { font-weight: bold; color: #333; margin-bottom: 5px; display: block; }
        .alert-sub { color: #6c757d; font-size: 0.85em; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="sidebar">
            <h2>Instructor Portal</h2>
            <a href="InstructorTasks.aspx">📝 Manage Tasks</a>
            <a href="InstructorLive.aspx" class="active">🎥 Live Classes</a>
            <a href="InstructorMessages.aspx">💬 Messages & Inbox</a>
            <a href="InstructorProfile.aspx">👤 My Profile</a>
            <hr />
            <a href="Default.aspx">🌐 View Site</a>
            <asp:Button ID="btnLogout" runat="server" Text="Log Out" CssClass="btn-logout" OnClick="btnLogout_Click" />
        </div>

        <div class="content-wrapper">
            <div class="main-column">
                <div class="header-flex"><h2>Schedule Live Sessions 📡</h2></div>
                <div class="form-box">
                    <h3 style="margin-top:0;">Schedule a New Class</h3>
                    <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 15px;">
                        <div class="form-group"><label>Select Course</label><asp:DropDownList ID="ddlCourses" runat="server" CssClass="form-control"></asp:DropDownList></div>
                        <div class="form-group"><label>Date & Time</label><asp:TextBox ID="txtSessionDate" runat="server" CssClass="form-control" TextMode="DateTimeLocal"></asp:TextBox></div>
                    </div>
                    <div class="form-group"><label>Meeting Link</label><asp:TextBox ID="txtMeetingLink" runat="server" CssClass="form-control" placeholder="https://zoom.us/j/..."></asp:TextBox></div>
                    <asp:Button ID="btnSchedule" runat="server" Text="Schedule Class 📅" CssClass="btn-submit" OnClick="btnSchedule_Click" />
                    <asp:Label ID="lblMessage" runat="server" style="margin-left:15px; font-weight:bold;"></asp:Label>
                </div>

                <h3 style="color:#2c3e50;">All Scheduled Classes</h3>
                <asp:GridView ID="GridLiveClasses" runat="server" CssClass="admin-table" AutoGenerateColumns="False" DataKeyNames="Id" 
                    OnRowDeleting="GridLiveClasses_RowDeleting" OnRowEditing="GridLiveClasses_RowEditing" 
                    OnRowCancelingEdit="GridLiveClasses_RowCancelingEdit" OnRowUpdating="GridLiveClasses_RowUpdating" 
                    GridLines="None" EmptyDataText="No live classes scheduled.">
                    <Columns>
                        <asp:BoundField DataField="Topic" HeaderText="Course" ReadOnly="True" />
                        
                        <asp:TemplateField HeaderText="Date & Time">
                            <ItemTemplate>
                                <%# Eval("SessionDate", "{0:dd MMM yyyy - hh:mm tt}") %>
                                <br />
                                <asp:Label ID="lblExpired" runat="server" Visible='<%# Convert.ToDateTime(Eval("SessionDate")) < DateTime.Now %>' Text="🔴 Ended" CssClass="badge-expired"></asp:Label>
                            </ItemTemplate>
                            <EditItemTemplate><asp:TextBox ID="txtEditDate" runat="server" Text='<%# Eval("SessionDate") %>' CssClass="form-control"></asp:TextBox></EditItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Meeting Link">
                            <ItemTemplate><a href='<%# Eval("MeetingLink") %>' target="_blank" class="btn-link">Test Link 🔗</a></ItemTemplate>
                            <EditItemTemplate><asp:TextBox ID="txtEditLink" runat="server" Text='<%# Eval("MeetingLink") %>' CssClass="form-control"></asp:TextBox></EditItemTemplate>
                        </asp:TemplateField>
                        
                        <asp:TemplateField HeaderText="Actions">
                            <ItemTemplate>
                                <asp:LinkButton ID="btnEdit" runat="server" CommandName="Edit" CssClass="edit-btn" Visible='<%# Convert.ToDateTime(Eval("SessionDate")) >= DateTime.Now %>'>Edit ✏️</asp:LinkButton>
                                <asp:LinkButton ID="btnDelete" runat="server" CommandName="Delete" CssClass="edit-btn" style="color:#dc3545;" Visible='<%# Convert.ToDateTime(Eval("SessionDate")) >= DateTime.Now %>' OnClientClick="return confirm('Are you sure you want to cancel this scheduled class?');">Cancel ❌</asp:LinkButton>
                                
                                <span runat="server" visible='<%# Convert.ToDateTime(Eval("SessionDate")) < DateTime.Now %>' style="color:#6c757d; font-style:italic; font-size: 0.9em;">Archived 🔒</span>
                            </ItemTemplate>
                            <EditItemTemplate>
                                <asp:LinkButton ID="btnUpdate" runat="server" CommandName="Update" CssClass="edit-btn" style="color:#28a745;">Save ✔️</asp:LinkButton>
                                <asp:LinkButton ID="btnCancel" runat="server" CommandName="Cancel" CssClass="edit-btn" style="color:#6c757d;">Undo ↩️</asp:LinkButton>
                            </EditItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>

            <div class="right-sidebar">
                <div class="widget">
                    <h3>📅 Upcoming Classes</h3>
                    <asp:Repeater ID="rptUpcomingClasses" runat="server">
                        <ItemTemplate><div class="alert-card"><span class="alert-title"><%# Eval("Topic") %></span><span class="alert-sub">⏱ <%# Eval("SessionDate", "{0:dd MMM - hh:mm tt}") %></span></div></ItemTemplate>
                    </asp:Repeater>
                    <asp:Label ID="lblNoClasses" runat="server" Text="No upcoming classes." ForeColor="Gray" Font-Size="0.85em" Visible="false"></asp:Label>
                </div>
                <div class="widget">
                    <h3>📥 View Messages</h3>
                    <asp:Repeater ID="rptRecentMessages" runat="server">
                        <ItemTemplate><div class="alert-card msg"><span class="alert-title"><%# Eval("Sender") %></span><span class="alert-sub">📌 <%# Eval("Subject") %></span></div></ItemTemplate>
                    </asp:Repeater>
                    <asp:Label ID="lblNoMessages" runat="server" Text="Inbox is empty." ForeColor="Gray" Font-Size="0.85em" Visible="false"></asp:Label>
                </div>
            </div>
        </div>
    </form>
</body>
</html>