<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="StudentInbox.aspx.cs" Inherits="PixelPath_Academy.StudentInbox" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8">
    <title>Inbox & Sent - Student Portal</title>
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
        
        .msg-card { background: #ffffff; border-radius: 8px; border-left: 4px solid #007bff; padding: 20px; margin-bottom: 15px; box-shadow: 0 2px 5px rgba(0,0,0,0.05); border: 1px solid #e3e6f0; border-left-width: 4px; transition: 0.3s; }
        .sent-msg { border-left: 1px solid #e3e6f0; border-right: 4px solid #28a745; background: #f8f9fa; text-align: right; }
        .sent-msg .msg-header { flex-direction: row-reverse; }
        .sent-msg .msg-body { color: #333; }

        .msg-header { display: flex; justify-content: space-between; border-bottom: 1px solid #e3e6f0; padding-bottom: 10px; margin-bottom: 10px; }
        .msg-subject { font-size: 1.2em; font-weight: bold; color: #007bff; }
        .sent-msg .msg-subject { color: #28a745; } 

        .msg-date { font-size: 0.85em; color: #6c757d; }
        .msg-body { color: #333; line-height: 1.6; font-size: 0.95em; margin-bottom: 10px; }
        .msg-body a { color: #007bff; font-weight: bold; text-decoration: underline; }
        .msg-sender { color: #6c757d; font-size: 0.85em; margin-bottom: 10px; display: inline-block; background: #e9ecef; padding: 4px 8px; border-radius: 4px; }

        .msg-footer { margin-top: 15px; border-top: 1px dashed #e3e6f0; padding-top: 10px; text-align: left; }
        .btn-reply-toggle { background: transparent; color: #007bff; border: 1px solid #007bff; padding: 5px 15px; border-radius: 5px; cursor: pointer; font-weight: bold; transition: 0.3s; font-size: 0.9em; }
        .btn-reply-toggle:hover { background: #007bff; color: white; }
        .reply-box { display: none; margin-top: 15px; background: #f8f9fa; padding: 15px; border-radius: 8px; border: 1px solid #e3e6f0; }
        .txt-reply { width: 100%; background: #ffffff; color: #333; border: 1px solid #ced4da; padding: 10px; border-radius: 5px; box-sizing: border-box; resize: vertical; outline: none; margin-bottom: 10px; font-family: inherit;}
        .txt-reply:focus { border-color: #80bdff; box-shadow: 0 0 0 0.2rem rgba(0,123,255,.25); }
        .btn-send { background: #28a745; color: #fff; padding: 8px 20px; border: none; border-radius: 5px; font-weight: bold; cursor: pointer; transition: 0.3s; }
        .btn-send:hover { background: #218838; }
        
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
            <a href="StudentSupport.aspx">💬 Support & Inquiry</a>
            <a href="StudentReview.aspx">⭐️ Rate a Course</a>
            <a href="StudentInbox.aspx" class="active">📥 Inbox (Messages)</a>
            <a href="Profile.aspx">👤 Profile</a>
            <hr />
            <a href="Default.aspx">🌐 View Site</a>
            <asp:Button ID="btnLogout" runat="server" Text="Log Out" CssClass="btn-logout" OnClick="btnLogout_Click" />
        </div>

        <div class="main-content">
            <div class="header-flex"><h2>My Inbox & Messages 📥📤</h2></div>
            
            <asp:Label ID="lblSystemMsg" runat="server" ForeColor="#28a745" Font-Bold="true" style="display:block; margin-bottom:15px;"></asp:Label>
            <asp:Label ID="lblNoMessages" runat="server" Text="Your inbox is empty." ForeColor="Gray" Visible="false"></asp:Label>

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