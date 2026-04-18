<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ManageInstructors.aspx.cs" Inherits="PixelPath_Academy.ManageInstructors" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8">
    <title>Manage Instructors - PixelPath Admin</title>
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
        
        .admin-table { width: 100%; border-collapse: collapse; background: #ffffff; border-radius: 8px; overflow: hidden; margin-top: 10px; border: 1px solid #e3e6f0; box-shadow: 0 2px 5px rgba(0,0,0,0.05); }
        .admin-table th { background: #f8f9fa; color: #495057; padding: 15px; text-align: left; font-size: 1.05em; border-bottom: 2px solid #e3e6f0;}
        .admin-table td { padding: 15px; border-bottom: 1px solid #e3e6f0; color: #333; vertical-align: middle; }
        .admin-table tr:hover { background: #f1f3f5; }
        .edit-btn { color: #007bff; text-decoration: none; font-weight: bold; margin-right: 10px; transition: 0.3s; }
        .edit-btn:hover { color: #0056b3; text-decoration: underline; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="sidebar">
            <h2>Admin Center</h2>
            <a href="Dashboard.aspx">🧭 Dashboard</a>
            <a href="ManageUsers.aspx">👥 Manage Users</a>
            <a href="ManageInstructors.aspx" class="active">👨‍🏫 Instructors</a>
            <a href="ManageCategories.aspx">📂 Categories</a>
            <a href="ManageCourses.aspx">📚 Courses</a>
            <a href="ManageTasks.aspx">📝 Course Tasks QA</a>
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
            <div class="header-flex"><h2>Manage Instructors</h2></div>

            <div style="display: grid; grid-template-columns: 2fr 1fr; gap: 20px;">
                
                <div>
                    <div class="admin-box grid-box">
                        <div class="full-width"><h3>Add New Instructor</h3></div>
                        
                        <div class="form-group">
                            <label>Full Name</label>
                            <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="e.g. Dr. Ahmed Ali"></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <label>Email Address</label>
                            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="e.g. ahmed@pixelpath.com"></asp:TextBox>
                        </div>
                        <div class="full-width form-group">
                            <label>Speciality / Title</label>
                            <asp:TextBox ID="txtSpeciality" runat="server" CssClass="form-control" placeholder="e.g. Senior Game Developer & Unity Expert"></asp:TextBox>
                        </div>
                        <div class="full-width form-group">
                            <label>Short Bio</label>
                            <asp:TextBox ID="txtBio" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" placeholder="Brief background about the instructor..."></asp:TextBox>
                        </div>
                        <div class="full-width">
                            <asp:Button ID="btnAdd" runat="server" Text="Save Instructor & Create Account" CssClass="btn-action" OnClick="btnAdd_Click" />
                            <asp:Label ID="lblMessage" runat="server" style="display:block; margin-top:15px; font-weight:bold; text-align:center;"></asp:Label>
                        </div>
                    </div>

                    <div class="section-box">
                        <asp:GridView ID="GridInstructors" runat="server" CssClass="admin-table" AutoGenerateColumns="False" DataKeyNames="Id"
                            OnRowEditing="GridInstructors_RowEditing" OnRowCancelingEdit="GridInstructors_RowCancelingEdit" 
                            OnRowUpdating="GridInstructors_RowUpdating" OnRowDeleting="GridInstructors_RowDeleting" GridLines="None">
                            <Columns>
                                <asp:BoundField DataField="FullName" HeaderText="Name" />
                                <asp:BoundField DataField="Email" HeaderText="Email" />
                                <asp:BoundField DataField="Speciality" HeaderText="Speciality" />
                                <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" ControlStyle-CssClass="edit-btn" />
                            </Columns>
                        </asp:GridView>
                    </div>
                </div>

                <div>
                    <div class="section-box" style="border-top: 4px solid #17a2b8;">
                        <h3 style="color: #17a2b8;">🎓 Faculty Guidelines</h3>
                        <p style="color: #495057; font-size: 0.9em; line-height: 1.6;">
                            • Make sure instructor bios highlight their industry experience.<br /><br />
                            • <strong style="color:#28a745;">Automated System:</strong> When you save an instructor here, the system automatically creates a login account for them in <span style="color:#007bff; font-weight:bold;">Manage Users</span>.<br /><br />
                            • Default Password: <strong style="color:#333; background:#e9ecef; padding:2px 5px; border-radius:3px; border:1px solid #ced4da;">Pixel123!</strong>
                        </p>
                    </div>
                    
                    <div class="section-box" style="border-top: 4px solid #ffc107;">
                        <h3 style="color: #ffc107; text-align:center;">⚡ Actions</h3>
                        <a href="ManageLiveClasses.aspx" class="btn-action" style="display:block; text-align:center; background:#2c3e50; margin-bottom:10px; text-decoration:none; color:white;">📅 Schedule Classes QA</a>
                        <a href="ManageCourses.aspx" class="btn-action" style="display:block; text-align:center; background:#ffc107; margin-bottom:10px; text-decoration:none; color:#212529;">📚 View Assigned Courses</a>
                    </div>
                </div>

            </div>
        </div>
    </form>
</body>
</html>