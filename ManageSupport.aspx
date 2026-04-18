<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ManageSupport.aspx.cs" Inherits="PixelPath_Academy.ManageSupport" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8">
    <title>Support Tickets - Admin Center</title>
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
        
        /* تصميم التبويبات متوافق مع العقل البرمجي tab-btn */
        .ticket-tabs { display: flex; gap: 10px; margin-bottom: 20px; border-bottom: 2px solid #e3e6f0; padding-bottom: 10px; }
        .tab-btn { background: transparent; color: #6c757d; border: none; padding: 10px 20px; font-weight: bold; font-size: 1.1em; cursor: pointer; transition: 0.3s; border-radius: 5px; }
        .tab-btn:hover { color: #007bff; background: #eef2f7; }
        .tab-btn.active { background: #007bff; color: #fff; border-radius: 5px; }

        .admin-table { width: 100%; border-collapse: collapse; background: #ffffff; border-radius: 8px; overflow: hidden; margin-top: 10px; border: 1px solid #e3e6f0; box-shadow: 0 2px 5px rgba(0,0,0,0.05); }
        .admin-table th { background: #f8f9fa; color: #495057; padding: 15px; text-align: left; font-size: 1.05em; border-bottom: 2px solid #e3e6f0;}
        .admin-table td { padding: 15px; border-bottom: 1px solid #e3e6f0; color: #333; vertical-align: top; }
        .admin-table tr:hover { background: #f1f3f5; }
        
        .status-badge { padding: 5px 12px; border-radius: 15px; font-size: 0.85em; font-weight: bold; display: inline-block; white-space: nowrap; }
        
        .form-control { width: 100%; padding: 8px; background: #ffffff; border: 1px solid #ced4da; color: #495057; border-radius: 5px; box-sizing: border-box; transition: 0.3s; font-family: inherit;}
        .form-control:focus { border-color: #80bdff; outline: none; box-shadow: 0 0 0 0.2rem rgba(0,123,255,.25); }
        
        .btn-reply { background: #28a745; color: #fff; padding: 8px 15px; border: none; border-radius: 4px; font-weight: bold; cursor: pointer; transition: 0.3s; margin-top: 5px; font-size: 0.85em; width: 100%; }
        .btn-reply:hover { background: #218838; }
        .btn-close-ticket { background: #dc3545; color: #fff; padding: 8px 15px; border: none; border-radius: 4px; font-weight: bold; cursor: pointer; transition: 0.3s; font-size: 0.85em; width: 100%; margin-top: 5px; }
        .btn-close-ticket:hover { background: #c82333; }
        
        .message-body { background: #f8f9fa; padding: 10px; border-radius: 5px; border: 1px solid #e3e6f0; font-size: 0.9em; max-height: 80px; overflow-y: auto; color: #495057; }

        /* تصميم رسائل الآدمن (Repeater) */
        .msg-card { background: #ffffff; border-radius: 8px; border-left: 4px solid #007bff; padding: 20px; margin-bottom: 15px; box-shadow: 0 2px 5px rgba(0,0,0,0.05); border: 1px solid #e3e6f0; border-left-width: 4px;}
        .sent-msg { border-left: 1px solid #e3e6f0; border-right: 4px solid #28a745; background: #f8f9fa; text-align: right; }
        .msg-header { display: flex; justify-content: space-between; border-bottom: 1px solid #e3e6f0; padding-bottom: 10px; margin-bottom: 10px; }
        .msg-subject { font-size: 1.1em; font-weight: bold; color: #007bff; }
        .sent-msg .msg-subject { color: #28a745; }
        .msg-sender { color: #6c757d; font-size: 0.85em; margin-bottom: 10px; display: inline-block; background: #e9ecef; padding: 4px 8px; border-radius: 4px; }
        .btn-reply-toggle { background: transparent; color: #007bff; border: 1px solid #007bff; padding: 5px 15px; border-radius: 5px; cursor: pointer; font-weight: bold; transition: 0.3s; font-size: 0.9em; margin-top: 10px;}
        .btn-reply-toggle:hover { background: #007bff; color: white; }
        .reply-box { display: none; margin-top: 15px; background: #f8f9fa; padding: 15px; border-radius: 8px; border: 1px solid #e3e6f0; }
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
            <a href="ManageSupport.aspx" class="active">🎧 Support Tickets</a>
            <a href="ManageReviews.aspx">⭐ Reviews</a>
            <a href="ManageVisitors.aspx">👁️ Site Visitors</a>
            <hr />
            <a href="CoursePlayer.aspx" style="color: #ffc107;">📺 Student Portal</a>
            <a href="Default.aspx">🌐 View Site</a>
            <asp:Button ID="btnLogout" runat="server" Text="Log Out" CssClass="btn-logout" OnClick="btnLogout_Click" />
        </div>

        <div class="main-content">
            <div class="header-flex"><h2>Support & Communications 🎧</h2></div>
            
            <asp:Label ID="lblSystemMsg" runat="server" style="display:block; margin-bottom:15px; font-weight:bold; color:#28a745;"></asp:Label>

            <div class="section-box">
                <div class="ticket-tabs">
                    <asp:Button ID="btnTabMessages" runat="server" Text="📩 Messages" CssClass="tab-btn active" OnClick="btnTabMessages_Click" />
                    <asp:Button ID="btnTabTickets" runat="server" Text="🎧 Support Tickets" CssClass="tab-btn" OnClick="btnTabTickets_Click" />
                </div>

                <asp:MultiView ID="MultiViewSupport" runat="server" ActiveViewIndex="0">
                    
                    <asp:View ID="ViewMessages" runat="server">
                        <h3 style="color:#2c3e50;">General System Messages (Inbox)</h3>
                        <p style="color: #6c757d; font-size: 0.9em; margin-top: -15px; margin-bottom: 20px;">Messages from Contact Us page or direct instructor/student communications.</p>
                        
                        <asp:Label ID="lblNoMessages" runat="server" Text="Inbox is empty. 📥" ForeColor="Gray" Visible="false"></asp:Label>
                        
                        <asp:Repeater ID="rptAdminInbox" runat="server" OnItemCommand="rptAdminInbox_ItemCommand">
                            <ItemTemplate>
                                <div class='<%# Eval("MsgType").ToString() == "Sent" ? "msg-card sent-msg" : "msg-card" %>'>
                                    <div class="msg-header">
                                        <span class="msg-subject">📌 <%# Eval("Subject") %></span>
                                        <span class="msg-date">⏱ <%# Eval("DateSent", "{0:dd MMM yyyy - hh:mm tt}") %></span>
                                    </div>
                                    
                                    <span class="msg-sender" style="direction: ltr;">
                                        <%# Eval("MsgType").ToString() == "Sent" ? "📤 Sent To: " + Eval("ReceiverEmail") : "📥 From: " + Eval("Sender") %>
                                    </span>
                                    
                                    <div class="message-body" style='<%# Eval("MsgType").ToString() == "Sent" ? "direction: rtl;" : "direction: ltr;" %>'>
                                        <%# Eval("Body").ToString().Replace("\n", "<br />") %>
                                    </div>

                                    <div class="msg-footer" runat="server" visible='<%# Eval("MsgType").ToString() == "Received" %>'>
                                        <button type="button" class="btn-reply-toggle" onclick="toggleReplyBox('reply_<%# Container.ItemIndex %>')">↩️ Reply to Message</button>
                                        
                                        <div id="reply_<%# Container.ItemIndex %>" class="reply-box">
                                            <asp:TextBox ID="txtReplyMessage" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" placeholder="Type your reply here..."></asp:TextBox>
                                            <asp:HiddenField ID="hdnOriginalSender" runat="server" Value='<%# Eval("Sender") %>' />
                                            <asp:HiddenField ID="hdnOriginalSubject" runat="server" Value='<%# Eval("Subject") %>' />
                                            <asp:Button ID="btnSendReply" runat="server" Text="Send Reply 🚀" CssClass="btn-reply" CommandName="SendReply" CommandArgument='<%# Eval("Id") %>' style="width: auto; padding: 10px 20px;"/>
                                        </div>
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                    </asp:View>

                    <asp:View ID="ViewTickets" runat="server">
                        <h3 style="color:#2c3e50;">Active Support Tickets (Action Required)</h3>
                        <asp:GridView ID="GridTickets" runat="server" CssClass="admin-table" AutoGenerateColumns="False" DataKeyNames="Id" OnRowCommand="GridTickets_RowCommand" GridLines="None" EmptyDataText="All tickets are resolved! 🎉">
                            <Columns>
                                <asp:BoundField DataField="SenderEmail" HeaderText="Student Email" />
                                
                                <asp:BoundField DataField="Subject" HeaderText="Issue Subject" />
                                <asp:TemplateField HeaderText="Issue Details">
                                    <ItemTemplate><div class="message-body"><%# Eval("MessageContent").ToString().Replace("\n", "<br/>") %></div></ItemTemplate>
                                </asp:TemplateField>
                                <asp:BoundField DataField="SentDate" HeaderText="Date" DataFormatString="{0:dd MMM yyyy}" />
                                <asp:TemplateField HeaderText="Status">
                                    <ItemTemplate>
                                        <span class="status-badge" style='<%# Eval("Status").ToString() == "Pending" ? "background:#fff3cd; color:#856404; border:1px solid #ffeeba;" : "background:#d4edda; color:#155724; border:1px solid #c3e6cb;" %>'>
                                            <%# Eval("Status") %>
                                        </span>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Reply & Resolve">
                                    <ItemTemplate>
                                        <asp:TextBox ID="txtAdminReply" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="2" placeholder="Write answer here..." Visible='<%# Eval("Status").ToString() == "Pending" %>'></asp:TextBox>
                                        
                                        <asp:Button ID="btnSendReply" runat="server" Text="Send Reply & Resolve ✔️" CommandName="MarkAnswered" CommandArgument='<%# Eval("Id") %>' CssClass="btn-reply" Visible='<%# Eval("Status").ToString() == "Pending" %>' />
                                        
                                        <asp:Button ID="btnCloseTicket" runat="server" Text="Close Ticket 🔒" CommandName="CloseTicket" CommandArgument='<%# Eval("Id") %>' CssClass="btn-close-ticket" Visible='<%# Eval("Status").ToString() == "Pending" %>' />
                                        <span runat="server" visible='<%# Eval("Status").ToString() != "Pending" %>' style="color: #28a745; font-weight: bold; font-size: 0.9em;">Resolved ✅</span>
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                        </asp:GridView>
                    </asp:View>

                </asp:MultiView>
            </div>
        </div>
    </form>

    <script>
        function toggleReplyBox(boxId) {
            var box = document.getElementById(boxId);
            if (box.style.display === "none" || box.style.display === "") {
                box.style.display = "block";
            } else {
                box.style.display = "none";
            }
        }
    </script>
</body>
</html>