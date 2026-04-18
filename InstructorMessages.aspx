<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="InstructorMessages.aspx.cs" Inherits="PixelPath_Academy.InstructorMessages" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8">
    <title>Messages - Instructor Portal</title>
    <style>
        /* 🌟 Clean Light Theme 🌟 */
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background: #f4f7f6; color: #333; margin: 0; padding: 0; overflow-x: hidden; display: flex; min-height: 100vh; }
        .sidebar { position: fixed; top: 0; left: 0; width: 260px; height: 100vh; background: #ffffff; padding: 20px 15px; box-shadow: 2px 0 10px rgba(0,0,0,0.05); display: flex; flex-direction: column; z-index: 1000; overflow-y: auto; box-sizing: border-box; border-right: 1px solid #e3e6f0;}
        .sidebar h2 { color: #2c3e50; margin-top: 0; font-size: 1.5em; border-bottom: 2px solid #f8f9fa; padding-bottom: 15px; text-align: center; }
        .sidebar a { color: #555; text-decoration: none; padding: 10px 15px; margin-bottom: 5px; border-radius: 5px; transition: 0.3s; display: block; font-weight: 600; font-size: 0.95em; }
        .sidebar a:hover, .sidebar a.active { background: #eef2f7; color: #007bff; border-left: 4px solid #007bff; }
        .sidebar hr { border: 0; border-top: 1px solid #e3e6f0; width: 100%; margin: 15px 0; }
        .btn-logout { background: #dc3545; color: white; border: none; padding: 10px; width: 100%; border-radius: 5px; cursor: pointer; font-weight: bold; margin-top: auto; }

        .content-wrapper { margin-left: 260px; width: calc(100% - 260px); display: flex; min-height: 100vh; background: #f4f7f6; }
        .main-column { flex: 1; padding: 30px 40px; box-sizing: border-box; overflow-x: auto;}
        
        .header-flex { border-bottom: 2px solid #e3e6f0; padding-bottom: 15px; margin-bottom: 25px; }
        .header-flex h2 { margin: 0; color: #2c3e50; font-size: 1.8em; }

        .form-box { background: #ffffff; padding: 25px; border-radius: 10px; border: 1px solid #e3e6f0; margin-bottom: 30px; box-shadow: 0 4px 6px rgba(0,0,0,0.03); }
        .form-group { margin-bottom: 15px; }
        .form-group label { display: block; margin-bottom: 5px; color: #495057; font-weight: bold; font-size: 0.9em; }
        .form-control { width: 100%; padding: 10px; background: #ffffff; border: 1px solid #ced4da; color: #495057; border-radius: 5px; box-sizing: border-box; font-family: inherit; transition: 0.3s;}
        .form-control:focus { border-color: #80bdff; outline: none; box-shadow: 0 0 0 0.2rem rgba(0,123,255,.25); }
        .btn-submit { background: #007bff; color: #fff; padding: 10px 20px; border: none; border-radius: 5px; font-weight: bold; cursor: pointer; transition: 0.3s; font-size: 1em; }
        .btn-submit:hover { background: #0056b3; transform: translateY(-1px); box-shadow: 0 4px 8px rgba(0,123,255,0.2); }
        
        /* كروت الرسائل بالستايل الفاتح */
        .msg-card { background: #ffffff; border-radius: 8px; border-left: 4px solid #007bff; padding: 20px; margin-bottom: 15px; box-shadow: 0 2px 5px rgba(0,0,0,0.05); border: 1px solid #e3e6f0; border-left-width: 4px; transition: 0.3s; }
        .sent-msg { border-left: 1px solid #e3e6f0; border-right: 4px solid #28a745; background: #f8f9fa; text-align: right; }
        .sent-msg .msg-header { flex-direction: row-reverse; }
        .sent-msg .msg-body { color: #333; }

        .msg-header { display: flex; justify-content: space-between; border-bottom: 1px solid #e3e6f0; padding-bottom: 10px; margin-bottom: 10px; }
        .msg-subject { font-size: 1.2em; font-weight: bold; color: #007bff; }
        .sent-msg .msg-subject { color: #28a745; }
        .msg-date { font-size: 0.85em; color: #6c757d; }
        .msg-body { color: #333; line-height: 1.6; white-space: pre-wrap; font-size: 0.95em; }
        .msg-sender { color: #6c757d; font-size: 0.85em; margin-bottom: 10px; display: inline-block; background: #e9ecef; padding: 4px 8px; border-radius: 4px; }

        .msg-footer { margin-top: 15px; border-top: 1px dashed #e3e6f0; padding-top: 10px; text-align: left; }
        .btn-reply-toggle { background: transparent; color: #007bff; border: 1px solid #007bff; padding: 5px 15px; border-radius: 5px; cursor: pointer; font-weight: bold; transition: 0.3s; font-size: 0.9em; }
        .btn-reply-toggle:hover { background: #007bff; color: white; }
        .reply-box { display: none; margin-top: 15px; background: #f8f9fa; padding: 15px; border-radius: 8px; border: 1px solid #e3e6f0; }
        .txt-reply { width: 100%; background: #ffffff; color: #333; border: 1px solid #ced4da; padding: 10px; border-radius: 5px; box-sizing: border-box; resize: vertical; outline: none; margin-bottom: 10px; }
        .btn-send { background: #28a745; color: #fff; padding: 8px 20px; border: none; border-radius: 5px; font-weight: bold; cursor: pointer; transition: 0.3s; }
        .btn-send:hover { background: #218838; }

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
            <a href="InstructorLive.aspx">🎥 Live Classes</a>
            <a href="InstructorMessages.aspx" class="active">💬 Messages & Inbox</a>
            <a href="InstructorProfile.aspx">👤 My Profile</a>
            <hr />
            <a href="Default.aspx">🌐 View Site</a>
            <asp:Button ID="btnLogout" runat="server" Text="Log Out" CssClass="btn-logout" OnClick="btnLogout_Click" />
        </div>

        <div class="content-wrapper">
            <div class="main-column">
                <div class="header-flex"><h2>Messages & Communications 📩</h2></div>

                <div class="form-box">
                    <h3 style="margin-top:0;">Send a New Message</h3>
                    <div style="display: grid; grid-template-columns: 1fr 2fr; gap: 15px;">
                        <div class="form-group">
                            <label>To (Select Recipient)</label>
                            <asp:DropDownList ID="ddlReceiver" runat="server" CssClass="form-control"></asp:DropDownList>
                        </div>
                        <div class="form-group"><label>Subject</label><asp:TextBox ID="txtSubject" runat="server" CssClass="form-control"></asp:TextBox></div>
                    </div>
                    <div class="form-group"><label>Message Content</label><asp:TextBox ID="txtMessage" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="4"></asp:TextBox></div>
                    <asp:Button ID="btnSend" runat="server" Text="Send Message 🚀" CssClass="btn-submit" OnClick="btnSend_Click" />
                    <asp:Label ID="lblStatus" runat="server" style="margin-left:15px; font-weight:bold;"></asp:Label>
                </div>

                <h3 style="color:#2c3e50;">My Inbox & Sent 📥📤</h3>
                <asp:Label ID="lblNoMessages" runat="server" Text="Your inbox is empty." ForeColor="Gray" Font-Size="1.1em" Visible="false"></asp:Label>
                
                <asp:Repeater ID="rptInbox" runat="server" OnItemCommand="rptInbox_ItemCommand">
                    <ItemTemplate>
                        <div class='<%# Eval("MsgType").ToString() == "Sent" ? "msg-card sent-msg" : "msg-card" %>'>
                            <div class="msg-header">
                                <span class="msg-subject">📌 <%# Eval("Subject") %></span>
                                <div>
                                    <span class="msg-date">⏱ <%# Eval("DateSent", "{0:dd MMM yyyy - hh:mm tt}") %></span>
                                    <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteMsg" CommandArgument='<%# Eval("Id") %>' style="color:#dc3545; text-decoration:none; font-size:1.2em; margin-left:10px; border:none; background:none; cursor:pointer;" OnClientClick="return confirm('Are you sure you want to delete this message?');">🗑️</asp:LinkButton>
                                </div>
                            </div>
                            
                            <span class="msg-sender" style="direction: ltr;">
                                <%# Eval("MsgType").ToString() == "Sent" ? "📤 Sent To: " + Eval("ReceiverEmail") : "📥 From: " + Eval("Sender") %>
                            </span>
                            
                            <div class="msg-body" style='<%# Eval("MsgType").ToString() == "Sent" ? "direction: rtl;" : "direction: ltr;" %>'>
                                <%# Eval("Body").ToString().Replace("\n", "<br />") %>
                            </div>

                            <div class="msg-footer" runat="server" visible='<%# Eval("MsgType").ToString() == "Received" %>'>
                                <button type="button" class="btn-reply-toggle" onclick="toggleReplyBox('reply_<%# Container.ItemIndex %>')">↩️ Reply to Message</button>
                                <div id="reply_<%# Container.ItemIndex %>" class="reply-box">
                                    <asp:TextBox ID="txtReplyMessage" runat="server" CssClass="txt-reply" TextMode="MultiLine" Rows="3" placeholder="Type your reply here..."></asp:TextBox>
                                    <asp:HiddenField ID="hdnOriginalSender" runat="server" Value='<%# Eval("Sender") %>' />
                                    <asp:HiddenField ID="hdnOriginalSubject" runat="server" Value='<%# Eval("Subject") %>' />
                                    <asp:Button ID="btnSendReply" runat="server" Text="Send Reply 🚀" CssClass="btn-send" CommandName="SendReply" CommandArgument='<%# Eval("Id") %>' />
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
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
                    <h3>📥 View Messages <a href="InstructorMessages.aspx" style="font-size:0.7em; color:#007bff; text-decoration:none;">Refresh</a></h3>
                    <asp:Repeater ID="rptRecentMessages" runat="server">
                        <ItemTemplate><div class="alert-card msg"><span class="alert-title"><%# Eval("Sender") %></span><span class="alert-sub">📌 <%# Eval("Subject") %></span></div></ItemTemplate>
                    </asp:Repeater>
                    <asp:Label ID="lblNoMessagesWidget" runat="server" Text="Inbox is empty." ForeColor="Gray" Font-Size="0.85em" Visible="false"></asp:Label>
                </div>
            </div>
        </div>
    </form>
    <script>
        function toggleReplyBox(boxId) {
            var box = document.getElementById(boxId);
            box.style.display = (box.style.display === "none" || box.style.display === "") ? "block" : "none";
        }
    </script>
</body>
</html>