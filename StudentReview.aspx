<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="StudentReview.aspx.cs" Inherits="PixelPath_Academy.StudentReview" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8">
    <title>Rate Course - Student Portal</title>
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

        .form-box { background: #ffffff; padding: 30px; border-radius: 10px; border: 1px solid #e3e6f0; width: 100%; max-width: 600px; box-shadow: 0 4px 6px rgba(0,0,0,0.03); }
        .form-group { margin-bottom: 20px; }
        .form-group label { display: block; margin-bottom: 8px; color: #495057; font-weight: bold; font-size: 0.9em; }
        .form-control { width: 100%; padding: 12px; background: #ffffff; border: 1px solid #ced4da; color: #495057; border-radius: 5px; box-sizing: border-box; font-family: inherit; font-size: 1em; transition: 0.3s;}
        .form-control:focus { border-color: #80bdff; outline: none; box-shadow: 0 0 0 0.2rem rgba(0,123,255,.25); }
        select.form-control { cursor: pointer; }
        
        .btn-submit { background: #ffc107; color: #212529; padding: 12px 20px; border: none; border-radius: 5px; font-weight: bold; cursor: pointer; transition: 0.3s; width: 100%; font-size: 1.05em; margin-top: 10px; }
        .btn-submit:hover { background: #e0a800; box-shadow: 0 4px 8px rgba(224,168,0,0.2); transform: translateY(-2px); }
        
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
            <a href="StudentReview.aspx" class="active">⭐️ Rate a Course</a>
           <a href="StudentInbox.aspx">📥 Inbox (Messages)</a>
            <a href="Profile.aspx">👤 Profile</a>
            <hr />
            <a href="Default.aspx">🌐 View Site</a>
            <asp:Button ID="btnLogout" runat="server" Text="Log Out" CssClass="btn-logout" OnClick="btnLogout_Click" />
        </div>

        <div class="main-content">
            <div class="header-flex"><h2>Rate & Review ⭐️</h2></div>

            <div class="form-box">
                <div class="form-group">
                    <label>Select Course</label>
                    <asp:DropDownList ID="ddlCourses" runat="server" CssClass="form-control"></asp:DropDownList>
                </div>
                <div class="form-group">
                    <label>Rating (Out of 5)</label>
                    <asp:DropDownList ID="ddlRating" runat="server" CssClass="form-control">
                        <asp:ListItem Value="5">⭐⭐⭐⭐⭐ (Excellent)</asp:ListItem>
                        <asp:ListItem Value="4">⭐⭐⭐⭐ (Very Good)</asp:ListItem>
                        <asp:ListItem Value="3">⭐⭐⭐ (Good)</asp:ListItem>
                        <asp:ListItem Value="2">⭐⭐ (Fair)</asp:ListItem>
                        <asp:ListItem Value="1">⭐ (Poor)</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="form-group">
                    <label>Your Feedback</label>
                    <asp:TextBox ID="txtComment" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="4" placeholder="What did you like about this course?"></asp:TextBox>
                </div>
                <asp:Button ID="btnSubmitReview" runat="server" Text="Submit Review" CssClass="btn-submit" OnClick="btnSubmitReview_Click" />
                <asp:Label ID="lblMsg" runat="server" style="display:block; margin-top:15px; font-weight:bold; text-align:center;"></asp:Label>
            </div>
        </div>
    </form>
</body>
</html>