<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="InstructorTasks.aspx.cs" Inherits="PixelPath_Academy.InstructorTasks" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8">
    <title>Manage Tasks - Instructor Portal</title>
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

        .content-wrapper { margin-left: 260px; width: calc(100% - 260px); display: flex; min-height: 100vh; background: #f4f7f6; }
        .main-column { flex: 1; padding: 30px 40px; box-sizing: border-box; overflow-x: auto;}
        
        .header-flex { border-bottom: 2px solid #e3e6f0; padding-bottom: 15px; margin-bottom: 25px; }
        .header-flex h2 { margin: 0; color: #2c3e50; font-size: 1.8em; }

        .form-box { background: #ffffff; padding: 25px; border-radius: 10px; border: 1px solid #e3e6f0; margin-bottom: 25px; box-shadow: 0 4px 6px rgba(0,0,0,0.03); }
        .form-box h3 { margin-top: 0; color: #007bff; border-bottom: 1px solid #e3e6f0; padding-bottom: 10px; margin-bottom: 20px; font-size: 1.3em; }
        .form-group { margin-bottom: 15px; }
        .form-group label, label { display: block; margin-bottom: 5px; color: #495057; font-weight: bold; font-size: 0.9em; }
        .form-control { width: 100%; padding: 10px; background: #ffffff; border: 1px solid #ced4da; color: #495057; border-radius: 5px; box-sizing: border-box; font-family: inherit; transition: 0.3s; margin-top: 5px; margin-bottom: 15px;}
        .form-control:focus { border-color: #80bdff; outline: none; box-shadow: 0 0 0 0.2rem rgba(0,123,255,.25); }
        .btn-submit { background: #007bff; color: #fff; padding: 10px 20px; border: none; border-radius: 5px; font-weight: bold; cursor: pointer; transition: 0.3s; font-size: 1em; }
        .btn-submit:hover { background: #0056b3; transform: translateY(-1px); box-shadow: 0 4px 8px rgba(0,123,255,0.2); }
        
        .admin-table { width: 100%; border-collapse: collapse; background: #ffffff; border-radius: 8px; overflow: hidden; margin-top: 20px; border: 1px solid #e3e6f0; box-shadow: 0 2px 5px rgba(0,0,0,0.05); }
        .admin-table th { background: #f8f9fa; color: #495057; padding: 15px; text-align: left; border-bottom: 2px solid #e3e6f0; font-size: 1.05em;}
        .admin-table td { padding: 15px; border-bottom: 1px solid #e3e6f0; color: #333; vertical-align: top; }
        .admin-table tr:hover { background: #f1f3f5; }
        
        .qa-note { background: #fff3cd; border-left: 3px solid #ffc107; padding: 10px; color: #856404; font-size: 0.9em; border-radius: 4px; margin-top: 5px; display: block; }
        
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
            <a href="InstructorTasks.aspx" class="active">📝 Manage Tasks</a>
            <a href="InstructorLive.aspx">🎥 Live Classes</a>
            <a href="InstructorMessages.aspx">💬 Messages & Inbox</a>
            <a href="InstructorProfile.aspx">👤 My Profile</a>
            <hr />
            <a href="Default.aspx">🌐 View Site</a>
            <asp:Button ID="btnLogout" runat="server" Text="Log Out" CssClass="btn-logout" OnClick="btnLogout_Click" />
        </div>

        <div class="content-wrapper">
            <div class="main-column">
                <div class="header-flex"><h2>Course Content Creator 📝</h2></div>

                <div class="form-box">
                    <h3 style="margin-top:0;">Add New Task</h3>
                    <div style="display: flex; gap: 15px;">
                        <div style="flex: 1;"><label>Select Course</label><asp:DropDownList ID="ddlCourses" runat="server" CssClass="form-control"></asp:DropDownList></div>
                        <div style="flex: 2;"><label>Task Title</label><asp:TextBox ID="txtTaskTitle" runat="server" CssClass="form-control" placeholder="e.g. Read: Intro to Python"></asp:TextBox></div>
                    </div>
                    <label>Task Content</label><asp:TextBox ID="txtTaskContent" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="4"></asp:TextBox>
                    <asp:Button ID="btnAddTask" runat="server" Text="Publish Task 🚀" CssClass="btn-submit" OnClick="btnAddTask_Click" />
                    <asp:Label ID="lblMessage" runat="server" style="margin-left:15px; font-weight:bold;"></asp:Label>
                </div>

                <h3 style="color:#2c3e50;">My Tasks & QA Notes</h3>
                <asp:GridView ID="GridInstructorTasks" runat="server" CssClass="admin-table" AutoGenerateColumns="False" DataKeyNames="Id" 
                    OnRowDeleting="GridInstructorTasks_RowDeleting"
                    OnRowEditing="GridInstructorTasks_RowEditing"
                    OnRowCancelingEdit="GridInstructorTasks_RowCancelingEdit"
                    OnRowUpdating="GridInstructorTasks_RowUpdating"
                    GridLines="None" EmptyDataText="You haven't added any tasks yet.">
                    <Columns>
                        <asp:BoundField DataField="CourseName" HeaderText="Course" ReadOnly="True" />
                        
                        <asp:TemplateField HeaderText="Task Title">
                            <ItemTemplate><%# Eval("TaskTitle") %></ItemTemplate>
                            <EditItemTemplate>
                                <asp:TextBox ID="txtEditTitle" runat="server" Text='<%# Eval("TaskTitle") %>' CssClass="form-control"></asp:TextBox>
                            </EditItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Content & Admin Feedback">
                            <ItemTemplate>
                                <div style="max-height: 60px; overflow:hidden; color:#6c757d; font-size:0.9em;"><%# Eval("TaskContent") %></div>
                                <asp:Label ID="lblAdminNote" runat="server" CssClass="qa-note" Visible='<%# !string.IsNullOrEmpty(Eval("AdminNote").ToString()) %>' Text='<%# "Admin Note: " + Eval("AdminNote") %>'></asp:Label>
                            </ItemTemplate>
                            <EditItemTemplate>
                                <asp:TextBox ID="txtEditContent" runat="server" TextMode="MultiLine" Rows="4" Text='<%# Eval("TaskContent") %>' CssClass="form-control"></asp:TextBox>
                            </EditItemTemplate>
                        </asp:TemplateField>
                        
                        <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" EditText="Edit ✏️" DeleteText="Delete 🗑️" UpdateText="Save ✔️" CancelText="Cancel ❌" ControlStyle-ForeColor="#007bff" ControlStyle-Font-Bold="true" ItemStyle-Wrap="false" />
                    </Columns>
                </asp:GridView>
            </div>

            <div class="right-sidebar">
                <div class="widget">
                    <h3>📅 Upcoming Classes</h3>
                    <asp:Repeater ID="rptUpcomingClasses" runat="server">
                        <ItemTemplate>
                            <div class="alert-card">
                                <span class="alert-title"><%# Eval("Topic") %></span>
                                <span class="alert-sub">⏱ <%# Eval("SessionDate", "{0:dd MMM - hh:mm tt}") %></span>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                    <asp:Label ID="lblNoClasses" runat="server" Text="No upcoming classes." ForeColor="Gray" Font-Size="0.85em" Visible="false"></asp:Label>
                </div>
                <div class="widget">
                    <h3>📥 View Messages <a href="InstructorMessages.aspx" style="font-size:0.7em; color:#007bff; text-decoration:none;">Open Inbox</a></h3>
                    <asp:Repeater ID="rptRecentMessages" runat="server">
                        <ItemTemplate>
                            <div class="alert-card msg">
                                <span class="alert-title"><%# Eval("Sender") %></span>
                                <span class="alert-sub">📌 <%# Eval("Subject") %></span>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                    <asp:Label ID="lblNoMessages" runat="server" Text="Inbox is empty." ForeColor="Gray" Font-Size="0.85em" Visible="false"></asp:Label>
                </div>
            </div>
        </div>
    </form>
</body>
</html>