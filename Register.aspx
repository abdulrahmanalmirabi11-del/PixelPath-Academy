<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="PixelPath_Academy.Register" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8">
    <title>Register - PixelPath Academy</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background: #f4f7f6; color: #333; margin: 0; padding: 0; display: flex; justify-content: center; align-items: center; min-height: 100vh; }
        .register-container { background: #ffffff; padding: 40px; border-radius: 10px; width: 400px; box-shadow: 0 4px 15px rgba(0,0,0,0.05); border: 1px solid #e3e6f0; margin: 40px 0; }
        .register-container h2 { text-align: center; color: #2c3e50; margin-top: 0; margin-bottom: 30px; font-size: 1.8em; }
        .form-group { margin-bottom: 20px; }
        .form-group label { display: block; margin-bottom: 8px; color: #495057; font-size: 0.9em; font-weight: bold;}
        .form-group input { width: 100%; padding: 12px; border: 1px solid #ced4da; background: #f8f9fa; color: #495057; border-radius: 5px; box-sizing: border-box; transition: 0.3s; font-family: inherit;}
        .form-group input:focus { outline: none; border-color: #80bdff; background:#fff; box-shadow: 0 0 0 0.2rem rgba(0,123,255,.25); }
        .btn-submit { width: 100%; padding: 14px; background: #28a745; border: none; border-radius: 5px; color: white; font-size: 1.1em; font-weight: bold; cursor: pointer; transition: 0.3s; margin-top: 10px; }
        .btn-submit:hover { background: #218838; transform: translateY(-2px); box-shadow: 0 4px 8px rgba(40,167,69,0.2); }
        .validator { color: #dc3545; font-size: 0.85em; display: block; margin-top: 5px; font-weight: bold; }
        .status-msg { text-align: center; font-weight: bold; margin-top: 15px; display: block; }
        .login-link { text-align: center; display: block; margin-top: 20px; color: #6c757d; text-decoration: none; font-size: 0.9em; transition: 0.3s; }
        .login-link:hover { color: #007bff; text-decoration:underline; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="register-container">
            <h2>Create Account ✨</h2>
            
            <div class="form-group">
                <label>Full Name</label>
                <asp:TextBox ID="txtName" runat="server" placeholder="e.g. Abdulrahman Almirabi"></asp:TextBox>
                <asp:RequiredFieldValidator ID="reqName" runat="server" ControlToValidate="txtName" ErrorMessage="Full Name is required!" CssClass="validator" Display="Dynamic"></asp:RequiredFieldValidator>
                <asp:RegularExpressionValidator ID="regName" runat="server" ControlToValidate="txtName" ValidationExpression="^[a-zA-Z\u0600-\u06FF\s]+$" ErrorMessage="Use letters only" CssClass="validator" Display="Dynamic"></asp:RegularExpressionValidator>
            </div>

            <div class="form-group">
                <label>Email Address</label>
                <asp:TextBox ID="txtEmail" runat="server" placeholder="Enter your email"></asp:TextBox>
                <asp:RequiredFieldValidator ID="reqEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Email is required!" CssClass="validator" Display="Dynamic"></asp:RequiredFieldValidator>
                <asp:RegularExpressionValidator ID="regEmail" runat="server" ControlToValidate="txtEmail" ValidationExpression="^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$" ErrorMessage="Invalid email format!" CssClass="validator" Display="Dynamic"></asp:RegularExpressionValidator>
            </div>

            <div class="form-group">
                <label>Password</label>
                <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" placeholder="Create a password"></asp:TextBox>
                <asp:RequiredFieldValidator ID="reqPass" runat="server" ControlToValidate="txtPassword" ErrorMessage="Password is required!" CssClass="validator" Display="Dynamic"></asp:RequiredFieldValidator>
                <asp:RegularExpressionValidator ID="regPassStrength" runat="server" ControlToValidate="txtPassword" ValidationExpression="^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)[a-zA-Z\d\W]{8,}$" ErrorMessage="Min 8 chars, 1 uppercase, 1 lowercase, 1 number!" CssClass="validator" Display="Dynamic"></asp:RegularExpressionValidator>
            </div>

            <div class="form-group">
                <label>Confirm Password</label>
                <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" placeholder="Confirm your password"></asp:TextBox>
                <asp:RequiredFieldValidator ID="reqConfirm" runat="server" ControlToValidate="txtConfirmPassword" ErrorMessage="Please confirm your password!" CssClass="validator" Display="Dynamic"></asp:RequiredFieldValidator>
                <asp:CompareValidator ID="cmpPass" runat="server" ControlToValidate="txtConfirmPassword" ControlToCompare="txtPassword" ErrorMessage="Passwords do not match!" CssClass="validator" Display="Dynamic"></asp:CompareValidator>
            </div>

            <asp:Button ID="btnRegister" runat="server" Text="Register Now 🚀" CssClass="btn-submit" OnClick="btnRegister_Click" />
            
            <asp:Label ID="lblMessage" runat="server" CssClass="status-msg"></asp:Label>
            
            <a href="Login.aspx" class="login-link">Already have an account? Login here.</a>
            
            <div style="text-align:center; margin-top:10px;">
                <a href="Default.aspx" style="color:#6c757d; text-decoration:none; font-size:0.85em;">&larr; Back to Home</a>
            </div>
        </div> 
    </form>
</body>
</html>