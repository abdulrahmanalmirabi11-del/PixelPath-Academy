<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ManageUsers.aspx.cs" Inherits="PixelPath_Academy.ManageUsers" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8">
    <title>Manage Users - Admin Center</title>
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
        
        .admin-box, .section-box { background: #ffffff; padding: 25px; border-radius: 10px; border: 1px solid #e3e6f0; margin-bottom: 25px; box-shadow: 0 4px 6px rgba(0,0,0,0.03); }
        .admin-box h3, .section-box h3 { margin-top: 0; color: #007bff; border-bottom: 1px solid #e3e6f0; padding-bottom: 10px; margin-bottom: 20px; font-size: 1.3em; }
        
        .grid-box { display: grid; grid-template-columns: 1fr 1fr; gap: 15px; }
        .full-width { grid-column: span 2; width: 100%; }
        
        .form-group { margin-bottom: 15px; display: flex; flex-direction: column; }
        .form-group label { margin-bottom: 5px; color: #495057; font-size: 0.9em; font-weight: bold; }
        .form-control { width: 100%; padding: 10px; background: #ffffff; border: 1px solid #ced4da; color: #495057; border-radius: 5px; box-sizing: border-box; transition: 0.3s; font-family: inherit;}
        .form-control:focus { border-color: #80bdff; outline: none; box-shadow: 0 0 0 0.2rem rgba(0,123,255,.25); }
        .btn-action { background: #007bff; color: #fff; padding: 10px 20px; border: none; border-radius: 5px; font-weight: bold; cursor: pointer; transition: 0.3s; width: 100%; margin-top: 10px; font-size: 1em; }
        .btn-action:hover { background: #0056b3; box-shadow: 0 4px 8px rgba(0,123,255,0.2); transform: translateY(-1px); }
        
        .filter-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 15px; flex-wrap: wrap; gap: 15px; }
        .search-box { display: flex; gap: 10px; flex: 1; min-width: 300px; }
        .filter-tabs { display: flex; gap: 10px; }
        .btn-filter { background: #f8f9fa; color: #6c757d; border: 1px solid #ced4da; padding: 8px 15px; border-radius: 20px; cursor: pointer; font-weight: bold; transition: 0.3s; font-size: 0.9em;}
        .btn-filter:hover { border-color: #007bff; color: #007bff; }
        .btn-filter.active { background: #eef2f7; color: #007bff; border-color: #007bff; }

        .admin-table { width: 100%; border-collapse: collapse; background: #ffffff; border-radius: 8px; overflow: hidden; margin-top: 10px; border: 1px solid #e3e6f0; box-shadow: 0 2px 5px rgba(0,0,0,0.05); }
        .admin-table th { background: #f8f9fa; color: #495057; padding: 15px; text-align: left; font-size: 1.05em; border-bottom: 2px solid #e3e6f0;}
        .admin-table td { padding: 15px; border-bottom: 1px solid #e3e6f0; color: #333; vertical-align: middle; }
        .admin-table tr:hover { background: #f1f3f5; }

        .action-container { display: flex; gap: 10px; align-items: center; }
        .btn-edit-link { color: #007bff; text-decoration: none; font-weight: bold; transition: 0.3s; display: inline-flex; align-items: center; gap: 5px; padding: 6px 12px; border-radius: 5px; background: #eef2f7; border: 1px solid #007bff; }
        .btn-edit-link:hover { background: #007bff; color: #fff; transform: translateY(-2px); }
        .btn-delete-link { color: #dc3545; text-decoration: none; font-weight: bold; transition: 0.3s; display: inline-flex; align-items: center; gap: 5px; padding: 6px 12px; border-radius: 5px; background: #f8d7da; border: 1px solid #dc3545; }
        .btn-delete-link:hover { background: #dc3545; color: #fff; transform: translateY(-2px); }
        .btn-edit-link i, .btn-delete-link i { font-style: normal; font-size: 1.1em; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="sidebar">
            <h2>Admin Center</h2>
            <a href="Dashboard.aspx">🧭 Dashboard</a>
            <a href="ManageUsers.aspx" class="active">👥 Manage Users</a>
            <a href="ManageInstructors.aspx">👨‍🏫 Instructors</a>
            <a href="ManageCategories.aspx">📂 Categories</a>
            <a href="ManageCourses.aspx">📚 Courses</a>
            <a href="ManageTasks.aspx">📝 Course Tasks</a>
            <a href="ManageLiveClasses.aspx">📅 Live Classes</a>
            <a href="ManagePayments.aspx">💳 Payments</a>
            <a href="ManageSupport.aspx">🎧 Support Tickets</a>
            <a href="ManageReviews.aspx">⭐ Reviews</a>
            <a href="ManageVisitors.aspx">👁️ Site Visitors</a>
            <hr />
            <a href="CoursePlayer.aspx" style="color: #ffc107;">📺 Student Portal</a>
            <a href="Default.aspx">🌐 View Site</a>
            <asp:Button ID="btnLogout" runat="server" Text="Log Out" CssClass="btn-logout" OnClick="btnLogout_Click" />
        </div>

        <div class="main-content">
            <div class="header-flex"><h2>User Management</h2></div>

            <div style="display: grid; grid-template-columns: 2fr 1fr; gap: 20px;">
                
                <div>
                    <div class="admin-box grid-box">
                        <div class="full-width"><h3>Add New Admin / Member</h3></div>
                        
                        <div class="form-group">
                            <label>Full Name</label>
                            <asp:TextBox ID="txtNewName" runat="server" CssClass="form-control" placeholder="e.g. Abdullah"></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <label>Email Address</label>
                            <asp:TextBox ID="txtNewEmail" runat="server" CssClass="form-control" placeholder="e.g. example@pixel.com" autocomplete="off"></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <label>Password</label>
                            <asp:TextBox ID="txtNewPass" runat="server" CssClass="form-control" TextMode="Password" placeholder="******" autocomplete="new-password"></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <label>Assign Role</label>
                            <asp:DropDownList ID="ddlNewRole" runat="server" CssClass="form-control">
                                <asp:ListItem Text="Member (Student)" Value="member"></asp:ListItem>
                                <asp:ListItem Text="Admin" Value="admin"></asp:ListItem>
                            </asp:DropDownList>
                        </div>
                        <div class="full-width">
                            <asp:Button ID="btnAddUser" runat="server" Text="Create User Account" CssClass="btn-action" OnClick="btnAddUser_Click" />
                            <asp:Label ID="lblMessage" runat="server" style="display:block; margin-top:15px; font-weight:bold; text-align:center;"></asp:Label>
                        </div>
                    </div>

                    <div class="section-box">
                        
                        <div class="filter-header">
                            <div class="search-box">
                                <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="Search by name or email..."></asp:TextBox>
                                <asp:Button ID="btnSearch" runat="server" Text="🔍 Search" CssClass="btn-action" style="margin-top:0; width:auto; padding: 10px 15px;" OnClick="btnSearch_Click" />
                            </div>
                            <div class="filter-tabs">
                                <asp:Button ID="btnFilterAll" runat="server" Text="🌐 All" CssClass="btn-filter active" OnClick="btnFilter_Click" CommandArgument="All" />
                                <asp:Button ID="btnFilterAdmin" runat="server" Text="👑 Admins" CssClass="btn-filter" OnClick="btnFilter_Click" CommandArgument="admin" />
                                <asp:Button ID="btnFilterInstructor" runat="server" Text="👨‍🏫 Instructors" CssClass="btn-filter" OnClick="btnFilter_Click" CommandArgument="instructor" />
                                <asp:Button ID="btnFilterMember" runat="server" Text="🎓 Members" CssClass="btn-filter" OnClick="btnFilter_Click" CommandArgument="member" />
                            </div>
                        </div>

                        <asp:GridView ID="GridUsers" runat="server" CssClass="admin-table" AutoGenerateColumns="False" DataKeyNames="Id"
                            OnRowEditing="GridUsers_RowEditing" OnRowCancelingEdit="GridUsers_RowCancelingEdit" 
                            OnRowUpdating="GridUsers_RowUpdating" OnRowDeleting="GridUsers_RowDeleting" GridLines="None" EmptyDataText="No users found.">
                            <Columns>
                                <asp:BoundField DataField="Id" HeaderText="ID" ReadOnly="True" />
                                <asp:BoundField DataField="FullName" HeaderText="Full Name" />
                                <asp:BoundField DataField="Email" HeaderText="Email Address" ReadOnly="True" />
                                <asp:TemplateField HeaderText="Role">
                                    <ItemTemplate>
                                        <span style="padding:5px 12px; border-radius:15px; background:#eef2f7; border: 1px solid #007bff; color:#007bff; font-size:0.85em; font-weight:bold;">
                                            <%# Eval("Role") %>
                                        </span>
                                    </ItemTemplate>
                                    <EditItemTemplate>
                                        <asp:DropDownList ID="ddlRole" runat="server" CssClass="form-control" style="padding:5px;">
                                            <asp:ListItem Text="Admin" Value="admin"></asp:ListItem>
                                            <asp:ListItem Text="Instructor" Value="instructor"></asp:ListItem>
                                            <asp:ListItem Text="Member (Student)" Value="member"></asp:ListItem>
                                        </asp:DropDownList>
                                    </EditItemTemplate>
                                </asp:TemplateField>
                                <asp:BoundField DataField="CreatedAt" HeaderText="Joined Date" ReadOnly="True" DataFormatString="{0:MMM dd, yyyy}" />
                                
                                <asp:TemplateField HeaderText="Actions">
                                    <ItemTemplate>
                                        <div class="action-container">
                                            <asp:LinkButton ID="btnEdit" runat="server" CommandName="Edit" CssClass="btn-edit-link">
                                                <i>✏️</i> Edit
                                            </asp:LinkButton>
                                            <asp:LinkButton ID="btnDelete" runat="server" CommandName="Delete" CssClass="btn-delete-link" 
                                                OnClientClick="return confirm('Are you sure you want to delete this user?');">
                                                <i>🗑️</i> Delete
                                            </asp:LinkButton>
                                        </div>
                                    </ItemTemplate>
                                    <EditItemTemplate>
                                        <div class="action-container">
                                            <asp:LinkButton ID="btnUpdate" runat="server" CommandName="Update" CssClass="btn-edit-link" style="color:#28a745; border-color: #28a745; background: #d4edda;">
                                                <i>💾</i> Save
                                            </asp:LinkButton>
                                            <asp:LinkButton ID="btnCancel" runat="server" CommandName="Cancel" CssClass="btn-delete-link" style="color:#6c757d; border-color: #ced4da; background: #e9ecef;">
                                                <i>❌</i> Cancel
                                            </asp:LinkButton>
                                        </div>
                                    </EditItemTemplate>
                                </asp:TemplateField>

                            </Columns>
                        </asp:GridView>
                    </div>
                </div>

                <div>
                    <div class="section-box" style="border-top: 4px solid #ffc107;">
                        <h3 style="color: #ffc107;">🔐 Security Rules</h3>
                        <p style="color: #495057; font-size: 0.9em; line-height: 1.6;">
                            • <strong>Admins:</strong> Have full access to everything.<br /><br />
                            • <strong>Instructors:</strong> Can manage courses and live sessions.<br />
                              <span style="color:#dc3545; font-size:0.85em;">(Add new instructors from the Instructors page).</span><br /><br />
                            • <strong>Members:</strong> Can only view courses they are enrolled in.
                        </p>
                    </div>
                    
                    <div class="section-box" style="border-top: 4px solid #007bff;">
                        <h3 style="color: #007bff; text-align:center;">⚡ Quick Links</h3>
                        <a href="ManageInstructors.aspx" class="btn-action" style="display:block; text-align:center; background:#2c3e50; margin-bottom:10px; text-decoration:none; color:white;">👨‍🏫 Manage Instructors</a>
                        <a href="ManagePayments.aspx" class="btn-action" style="display:block; text-align:center; background:#28a745; margin-bottom:10px; text-decoration:none; color:white;">💳 Verify Payments</a>
                    </div>
                </div>

            </div>
        </div>
    </form>
</body>
</html>