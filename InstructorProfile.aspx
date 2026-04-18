<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="InstructorProfile.aspx.cs" Inherits="PixelPath_Academy.InstructorProfile" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8">
    <title>My Profile - Instructor Portal</title>
    <style>
        /* 🌟 Clean Light Theme 🌟 */
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background: #f4f7f6; color: #333; margin: 0; padding: 0; overflow-x: hidden; display: flex; min-height: 100vh; }
        .sidebar { position: fixed; top: 0; left: 0; width: 260px; height: 100vh; background: #ffffff; padding: 20px 15px; box-shadow: 2px 0 10px rgba(0,0,0,0.05); display: flex; flex-direction: column; z-index: 1000; overflow-y: auto; box-sizing: border-box; border-right: 1px solid #e3e6f0; }
        .sidebar h2 { color: #2c3e50; margin-top: 0; font-size: 1.5em; border-bottom: 2px solid #f8f9fa; padding-bottom: 15px; text-align: center; }
        .sidebar a { color: #555; text-decoration: none; padding: 10px 15px; margin-bottom: 5px; border-radius: 5px; transition: 0.3s; display: block; font-weight: 600; font-size: 0.95em; }
        .sidebar a:hover, .sidebar a.active { background: #eef2f7; color: #007bff; border-left: 4px solid #007bff; }
        .sidebar hr { border: 0; border-top: 1px solid #e3e6f0; width: 100%; margin: 15px 0; }
        .btn-logout { background: #dc3545; color: white; border: none; padding: 10px; width: 100%; border-radius: 5px; cursor: pointer; font-weight: bold; margin-top: auto; transition: 0.3s; }
        .btn-logout:hover { background: #c82333; }

        .content-wrapper { margin-left: 260px; width: calc(100% - 260px); display: flex; justify-content: center; align-items: flex-start; padding: 40px; background: #f4f7f6; min-height: 100vh; box-sizing: border-box; }
        
        .profile-container { background: #ffffff; padding: 40px; border-radius: 10px; border: 1px solid #e3e6f0; box-shadow: 0 4px 6px rgba(0,0,0,0.03); width: 100%; max-width: 600px; }
        .profile-container h2 { color: #2c3e50; margin-top: 0; border-bottom: 2px solid #e3e6f0; padding-bottom: 15px; margin-bottom: 25px; display: flex; justify-content: space-between; align-items: center; }
        
        .form-group { margin-bottom: 20px; }
        .form-group label { display: block; margin-bottom: 8px; color: #495057; font-weight: bold; font-size: 0.95em; }
        .form-control { width: 100%; padding: 12px; background: #ffffff; border: 1px solid #ced4da; color: #495057; border-radius: 5px; box-sizing: border-box; font-family: inherit; font-size: 1em; transition: 0.3s; }
        .form-control:focus { border-color: #80bdff; outline: none; box-shadow: 0 0 0 0.2rem rgba(0,123,255,.25); }
        .form-control[readonly] { background: #e9ecef; color: #6c757d; border-color: #ced4da; cursor: not-allowed; }
        
        .btn-submit { background: #007bff; color: #fff; padding: 12px 25px; border: none; border-radius: 5px; font-weight: bold; font-size: 1.05em; cursor: pointer; transition: 0.3s; width: 100%; margin-top: 10px; }
        .btn-submit:hover { background: #0056b3; box-shadow: 0 4px 8px rgba(0,123,255,0.2); transform: translateY(-2px); }
        
        .info-text { color: #6c757d; font-size: 0.85em; margin-top: -10px; margin-bottom: 20px; display: block; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        
        <div class="sidebar">
            <h2>Instructor Portal</h2>
            <a href="InstructorTasks.aspx">📝 Manage Tasks</a>
            <a href="InstructorLive.aspx">🎥 Live Classes</a>
            <a href="InstructorMessages.aspx">💬 Messages & Inbox</a>
            <a href="InstructorProfile.aspx" class="active">👤 My Profile</a>
            <hr />
            <a href="Default.aspx">🌐 View Site</a>
            <asp:Button ID="btnLogout" runat="server" Text="Log Out" CssClass="btn-logout" OnClick="btnLogout_Click" />
        </div>

        <div class="content-wrapper">
            <div class="profile-container">
                <h2>Account Settings 👤 <span style="font-size: 0.5em; background: #eef2f7; color: #007bff; padding: 3px 10px; border-radius: 15px; border: 1px solid #007bff;">Instructor</span></h2>
                
                <asp:Label ID="lblMessage" runat="server" Font-Bold="true" style="display:block; margin-bottom:20px; text-align:center;"></asp:Label>

                <div class="form-group">
                    <label>Full Name</label>
                    <asp:TextBox ID="txtName" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                </div>

                <div class="form-group">
                    <label>Email Address</label>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                    <span class="info-text">Your email is used as your login ID and cannot be changed here. Contact Admin for email updates.</span>
                </div>

                <hr style="border: 0; border-top: 1px dashed #ced4da; margin: 30px 0;" />
                <h3 style="color: #007bff; margin-top: 0; margin-bottom: 20px;">Change Password 🔑</h3>

                <div class="form-group">
                    <label>Current Password</label>
                    <asp:TextBox ID="txtOldPassword" runat="server" CssClass="form-control" TextMode="Password" placeholder="Enter current password"></asp:TextBox>
                </div>

                <div class="form-group">
                    <label>New Password</label>
                    <asp:TextBox ID="txtNewPassword" runat="server" CssClass="form-control" TextMode="Password" placeholder="Enter new password"></asp:TextBox>
                </div>

                <div class="form-group">
                    <label>Confirm New Password</label>
                    <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="form-control" TextMode="Password" placeholder="Re-enter new password"></asp:TextBox>
                </div>

                <asp:Button ID="btnUpdatePassword" runat="server" Text="Update Password 🚀" CssClass="btn-submit" OnClick="btnUpdatePassword_Click" />
            </div>
        </div>
    </form>
</body>
</html>