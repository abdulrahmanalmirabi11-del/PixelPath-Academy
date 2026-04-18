<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="PixelPath_Academy.Profile" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8">
    <title>My Profile - PixelPath Academy</title>
    <style>
        /* 🌟 Clean Light Theme 🌟 */
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background: #f4f7f6; color: #333; margin: 0; padding: 0; overflow-x: hidden; display: flex; min-height: 100vh; }
        .sidebar { position: fixed; top: 0; left: 0; width: 260px; height: 100vh; background: #ffffff; padding: 20px 15px; box-shadow: 2px 0 10px rgba(0,0,0,0.05); display: flex; flex-direction: column; overflow-y: auto; box-sizing: border-box; z-index: 1000; border-right: 1px solid #e3e6f0;}
        .sidebar h2 { color: #2c3e50; margin-top: 0; font-size: 1.5em; border-bottom: 2px solid #f8f9fa; padding-bottom: 15px; text-align: center; }
        .sidebar a { color: #555; text-decoration: none; padding: 10px 15px; margin-bottom: 5px; border-radius: 5px; transition: 0.3s; display: block; font-weight: 600; font-size: 0.95em; position: relative;}
        .sidebar a:hover, .sidebar a.active { background: #eef2f7; color: #007bff; border-left: 4px solid #007bff; }
        .sidebar hr { border: 0; border-top: 1px solid #e3e6f0; width: 100%; margin: 15px 0; }
        .btn-logout { background: #dc3545; color: white; border: none; padding: 10px; width: 100%; border-radius: 5px; cursor: pointer; font-weight: bold; margin-top: auto; transition: 0.3s; }
        .btn-logout:hover { background: #c82333; }

        .main-content { margin-left: 260px; width: calc(100% - 260px); min-height: 100vh; padding: 30px 40px; background: #f4f7f6; box-sizing: border-box; }
        .header-flex { display: flex; justify-content: space-between; align-items: center; border-bottom: 2px solid #e3e6f0; padding-bottom: 15px; margin-bottom: 25px; }
        .header-flex h2 { margin: 0; color: #2c3e50; font-size: 1.8em; }

        .profile-container { display: grid; grid-template-columns: 1fr 1fr; gap: 30px; }
        .profile-box { background: #ffffff; padding: 30px; border-radius: 10px; border: 1px solid #e3e6f0; box-shadow: 0 4px 6px rgba(0,0,0,0.03); }
        .profile-box h3 { margin-top: 0; color: #007bff; border-bottom: 1px solid #e3e6f0; padding-bottom: 10px; margin-bottom: 20px; font-size: 1.3em; }

        .info-row { margin-bottom: 20px; }
        .info-label { display: block; color: #6c757d; font-size: 0.85em; margin-bottom: 5px; text-transform: uppercase; letter-spacing: 1px; font-weight:bold;}
        .info-value { font-size: 1.1em; font-weight: bold; color: #333; background: #f8f9fa; padding: 8px 12px; border-radius: 5px; display: inline-block; border: 1px solid #eee; width: 100%; box-sizing: border-box;}

        .form-group { margin-bottom: 20px; display: flex; flex-direction: column; }
        .form-group label { margin-bottom: 5px; color: #495057; font-size: 0.9em; font-weight: bold; }
        .form-control { width: 100%; padding: 12px; background: #ffffff; border: 1px solid #ced4da; color: #495057; border-radius: 5px; box-sizing: border-box; transition: 0.3s; font-family: inherit; font-size: 1em;}
        .form-control:focus { border-color: #80bdff; outline: none; box-shadow: 0 0 0 0.2rem rgba(0,123,255,.25); }
        
        .btn-action { background: #007bff; color: #fff; padding: 12px 20px; border: none; border-radius: 5px; font-weight: bold; cursor: pointer; transition: 0.3s; width: 100%; font-size: 1.05em; margin-top: 10px; }
        .btn-action:hover { background: #0056b3; box-shadow: 0 4px 8px rgba(0,123,255,0.2); transform: translateY(-2px); }
        
        .role-badge { display: inline-block; background: #eef2f7; color: #007bff; border: 1px solid #007bff; padding: 5px 15px; border-radius: 20px; font-size: 0.85em; font-weight: bold; margin-bottom: 20px; }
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
           <a href="StudentInbox.aspx">📥 Inbox (Messages)</a>
            <a href="Profile.aspx" class="active">👤 Profile</a>
            <hr style="border-color: #e3e6f0; width: 100%; margin: 15px 0;" />
            <a href="Courses.aspx">🌐 View Site</a>
            <asp:Button ID="btnLogout" runat="server" Text="Log Out" CssClass="btn-logout" OnClick="btnLogout_Click" />
        </div>

        <div class="main-content">
            <div class="header-flex">
                <h2>Account Settings 👤</h2>
            </div>

            <div class="profile-container">
                
                <div class="profile-box">
                    <h3>Personal Information</h3>
                    <div class="role-badge">Student Member</div>
                    
                    <div class="info-row">
                        <span class="info-label">Full Name</span>
                        <asp:Label ID="lblFullName" runat="server" CssClass="info-value" Text="John Doe"></asp:Label>
                    </div>
                    
                    <div class="info-row">
                        <span class="info-label">Email Address</span>
                        <asp:Label ID="lblEmail" runat="server" CssClass="info-value" Text="student@example.com"></asp:Label>
                    </div>
                    
                    <div class="info-row">
                        <span class="info-label">Member Since</span>
                        <asp:Label ID="lblJoinDate" runat="server" CssClass="info-value" Text="Jan 01, 2026"></asp:Label>
                    </div>
                </div>

                <div class="profile-box">
                    <h3>Change Password</h3>
                    
                    <div class="form-group">
                        <label>New Password</label>
                        <asp:TextBox ID="txtNewPass" runat="server" CssClass="form-control" TextMode="Password" placeholder="Enter new password"></asp:TextBox>
                    </div>
                    
                    <div class="form-group">
                        <label>Confirm New Password</label>
                        <asp:TextBox ID="txtConfirmPass" runat="server" CssClass="form-control" TextMode="Password" placeholder="Confirm your new password"></asp:TextBox>
                    </div>

                    <asp:Button ID="btnUpdatePassword" runat="server" Text="Update Password 🚀" CssClass="btn-action" OnClick="btnUpdatePassword_Click" />
                    <asp:Label ID="lblMessage" runat="server" style="display:block; margin-top:15px; font-weight:bold; text-align:center;"></asp:Label>
                </div>

            </div>
        </div>
    </form>
</body>
</html>