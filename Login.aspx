<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="PixelPath_Academy.Login" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8">
    <title>Login - PixelPath Academy</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background: #f4f7f6; color: #333; margin: 0; padding: 0; display: flex; justify-content: center; align-items: center; height: 100vh; }
        .login-container { background: #ffffff; padding: 40px; border-radius: 10px; width: 400px; box-shadow: 0 4px 15px rgba(0,0,0,0.05); border: 1px solid #e3e6f0; }
        .login-container h2 { text-align: center; color: #2c3e50; margin-bottom: 30px; font-size: 1.8em;}
        .form-group { margin-bottom: 20px; }
        .form-group label { display: block; margin-bottom: 8px; color: #495057; font-weight: bold;}
        .form-group input { width: 100%; padding: 12px; border: 1px solid #ced4da; background: #f8f9fa; color: #495057; border-radius: 5px; box-sizing: border-box; transition: 0.3s; font-family: inherit;}
        .form-group input:focus { outline: none; border-color: #80bdff; background: #ffffff; box-shadow: 0 0 0 0.2rem rgba(0,123,255,.25); }
        .btn-submit { width: 100%; padding: 12px; background: #007bff; border: none; border-radius: 5px; color: #fff; font-size: 1.1em; font-weight: bold; cursor: pointer; transition: 0.3s; margin-top: 10px; }
        .btn-submit:hover { background: #0056b3; transform: translateY(-2px); box-shadow: 0 4px 8px rgba(0,123,255,0.2); }
        .error-msg { color: #dc3545; text-align: center; font-weight: bold; margin-top: 15px; display: block; }
        .link-text { text-align: center; margin-top: 20px; font-size: 0.9em; color:#6c757d;}
        .link-text a { color: #007bff; text-decoration: none; font-weight:bold;}
        .link-text a:hover { text-decoration: underline; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="login-container">
            <h2>Welcome Back 👋</h2>
            
            <div class="form-group">
                <label>Email Address</label>
                <asp:TextBox ID="txtEmail" runat="server" placeholder="Enter your email"></asp:TextBox>
                <asp:RequiredFieldValidator ID="reqEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Email is required!" ForeColor="#dc3545" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>

            <div class="form-group">
                <label>Password</label>
                <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" placeholder="Enter your password"></asp:TextBox>
                <asp:RequiredFieldValidator ID="reqPass" runat="server" ControlToValidate="txtPassword" ErrorMessage="Password is required!" ForeColor="#dc3545" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>

            <asp:Button ID="btnLogin" runat="server" Text="Login 🚀" CssClass="btn-submit" OnClick="btnLogin_Click" />
            
            <asp:Label ID="lblMessage" runat="server" CssClass="error-msg"></asp:Label>
            
            <div class="link-text">
                Don't have an account? <a href="Register.aspx">Register here</a><br /><br />
                <a href="Default.aspx" style="color:#6c757d; text-decoration:none;">&larr; Back to Home</a>
            </div>
        </div>
    </form>
</body>
</html>