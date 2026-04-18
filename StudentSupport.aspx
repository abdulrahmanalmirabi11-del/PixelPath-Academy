<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="StudentSupport.aspx.cs" Inherits="PixelPath_Academy.StudentSupport" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8">
    <title>Technical Support - Student Portal</title>
    <style>
        /* 🌟 Clean Light Theme 🌟 */
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background: #f4f7f6; color: #333; margin: 0; padding: 0; overflow-x: hidden; display: flex; min-height: 100vh; }
        .sidebar { position: fixed; top: 0; left: 0; width: 260px; height: 100vh; background: #ffffff; padding: 20px 15px; box-shadow: 2px 0 10px rgba(0,0,0,0.05); display: flex; flex-direction: column; overflow-y: auto; box-sizing: border-box; z-index: 1000; border-right: 1px solid #e3e6f0; }
        .sidebar h2 { color: #2c3e50; margin-top: 0; font-size: 1.5em; border-bottom: 2px solid #f8f9fa; padding-bottom: 15px; text-align: center; }
        .sidebar a { color: #555; text-decoration: none; padding: 10px 15px; margin-bottom: 5px; border-radius: 5px; transition: 0.3s; display: block; font-weight: 600; font-size: 0.95em; position: relative;}
        .sidebar a:hover, .sidebar a.active { background: #eef2f7; color: #007bff; border-left: 4px solid #007bff; }
        .sidebar hr { border: 0; border-top: 1px solid #e3e6f0; width: 100%; margin: 15px 0; }
        .btn-logout { background: #dc3545; color: white; border: none; padding: 10px; width: 100%; border-radius: 5px; cursor: pointer; font-weight: bold; margin-top: auto; transition: 0.3s; }
        .btn-logout:hover { background: #c82333; }
        
        .main-content { margin-left: 260px; width: calc(100% - 260px); min-height: 100vh; padding: 30px 40px; background: #f4f7f6; box-sizing: border-box; }
        .header-flex { border-bottom: 2px solid #e3e6f0; padding-bottom: 15px; margin-bottom: 25px; }
        .header-flex h2 { margin: 0; color: #2c3e50; font-size: 1.8em; }
        
        .support-box { background: #ffffff; padding: 30px; border-radius: 10px; border: 1px solid #e3e6f0; box-shadow: 0 4px 6px rgba(0,0,0,0.03); max-width: 700px; }
        .form-group { margin-bottom: 20px; }
        .form-group label { display: block; margin-bottom: 8px; color: #495057; font-weight: bold; font-size: 0.9em; }
        .form-control { width: 100%; padding: 12px; background: #ffffff; border: 1px solid #ced4da; color: #495057; border-radius: 5px; box-sizing: border-box; font-family: inherit; font-size: 1em; transition: 0.3s; }
        .form-control:focus { border-color: #80bdff; outline: none; box-shadow: 0 0 0 0.2rem rgba(0,123,255,.25); }
        select.form-control { cursor: pointer; }
        
        .btn-submit { background: #007bff; color: #fff; padding: 12px 25px; border: none; border-radius: 5px; font-weight: bold; font-size: 1.05em; cursor: pointer; transition: 0.3s; width: auto;}
        .btn-submit:hover { background: #0056b3; box-shadow: 0 4px 8px rgba(0,123,255,0.2); transform: translateY(-2px); }

        .history-section { margin-top: 40px; }
        .history-card { background: #ffffff; border: 1px solid #e3e6f0; border-left: 4px solid #ffc107; padding: 20px; border-radius: 8px; margin-bottom: 15px; box-shadow: 0 2px 4px rgba(0,0,0,0.02); }
        .history-header { display: flex; justify-content: space-between; margin-bottom: 10px; align-items: center;}
        .status-badge { padding: 5px 12px; border-radius: 15px; font-size: 0.85em; font-weight: bold; background: #e9ecef; color: #495057; }
        
        .notification-badge { background: #dc3545; color: white; font-size: 0.75em; padding: 2px 6px; border-radius: 50%; position: absolute; right: 15px; top: 12px; font-weight: bold; box-shadow: 0 0 5px rgba(220,53,69,0.3); }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="sidebar">
            <h2>Student Portal</h2>
            <a href="MyCourses.aspx">📚 My Courses</a>
            <a href="CoursePlayer.aspx">📺 Course Player</a>
            <a href="StudentLiveClasses.aspx">📅 Live Classes</a>
            <a href="StudentSupport.aspx" class="active">💬 Support & Inquiry</a>
            <a href="StudentReview.aspx">⭐️ Rate a Course</a>
            <a href="StudentInbox.aspx">📥 Inbox (Messages)</a>
            <a href="Profile.aspx">👤 Profile</a>
            <hr />
            <a href="Default.aspx">🌐 View Site</a>
            <asp:Button ID="btnLogout" runat="server" Text="Log Out" CssClass="btn-logout" OnClick="btnLogout_Click" />
        </div>

        <div class="main-content">
            <div class="header-flex"><h2>Support & Inquiry 🎧</h2></div>
            
            <div class="support-box">
                <h3 style="margin-top: 0; color: #2c3e50; border-bottom: 2px solid #f8f9fa; padding-bottom:10px;">Send a New Ticket</h3>
                <asp:Label ID="lblMessage" runat="server" Font-Bold="true" style="display:block; margin-bottom:15px;"></asp:Label>
                
                <div class="form-group">
                    <label>Who do you need help from?</label>
                    <asp:DropDownList ID="ddlRecipient" runat="server" CssClass="form-control">
                        <asp:ListItem Text="🛠️ System Admin (Technical Issues, Payments)" Value="Admin"></asp:ListItem>
                    </asp:DropDownList>
                </div>

                <div class="form-group">
                    <label>Subject</label>
                    <asp:TextBox ID="txtSubject" runat="server" CssClass="form-control" placeholder="e.g. Video not playing / Login Issue"></asp:TextBox>
                </div>

                <div class="form-group">
                    <label>Message Details</label>
                    <asp:TextBox ID="txtMessageContent" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="5" placeholder="Explain your issue clearly..."></asp:TextBox>
                </div>

                <asp:Button ID="btnSend" runat="server" Text="Submit Ticket 🚀" CssClass="btn-submit" OnClick="btnSend_Click" />
            </div>

            <div class="history-section">
                <h3 style="color: #007bff; border-bottom: 2px solid #e3e6f0; padding-bottom: 10px;">My Tech Support Tickets History</h3>
                <p style="color: #6c757d; font-size: 0.9em; margin-top: -10px;">Note: Messages sent to Instructors will appear in your <a href="StudentInbox.aspx" style="color:#007bff; font-weight:bold;">Inbox</a>.</p>
                
                <asp:Label ID="lblNoTickets" runat="server" Text="You have no support tickets." ForeColor="Gray" Visible="false"></asp:Label>
                
                <asp:Repeater ID="rptTicketHistory" runat="server" OnItemCommand="rptTicketHistory_ItemCommand">
                    <ItemTemplate>
                        <div class="history-card">
                            <div class="history-header">
                                <span style="font-weight: bold; color: #333; font-size: 1.1em;">📌 <%# Eval("Subject") %></span>
                                <span class="status-badge" style='<%# Eval("Status").ToString() == "Pending" ? "background:#fff3cd; color:#856404; border:1px solid #ffeeba;" : (Eval("Status").ToString() == "Answered" ? "background:#d4edda; color:#155724; border:1px solid #c3e6cb;" : "background:#e2e3e5; color:#383d41;") %>'>
                                    <%# Eval("Status") %>
                                </span>
                            </div>
                            <div style="color: #6c757d; font-size: 0.85em; margin-bottom: 15px;">⏱ <%# Eval("SentDate", "{0:dd MMM yyyy}") %></div>
                            <div style="color: #495057; font-size: 0.95em; line-height:1.6;"><%# Eval("MessageContent").ToString().Replace("\n", "<br/>") %></div>

                            <div runat="server" visible='<%# Eval("Status").ToString() == "Answered" %>' style="margin-top:20px; border-top:1px dashed #ced4da; padding-top:15px; background: #f8f9fa; padding:15px; border-radius:5px;">
                                <asp:TextBox ID="txtStudentReply" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="2" placeholder="Write your reply to the admin here..."></asp:TextBox>
                                <asp:Button ID="btnReplyTicket" runat="server" Text="Reply & Reopen Ticket 🚀" CommandName="ReplyTicket" CommandArgument='<%# Eval("Id") %>' CssClass="btn-submit" style="margin-top:10px; padding: 8px 15px; font-size: 0.9em; background:#28a745;" />
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
    </form>
</body>
</html>