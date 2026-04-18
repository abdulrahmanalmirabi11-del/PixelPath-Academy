<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Checkout.aspx.cs" Inherits="PixelPath_Academy.Checkout" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8">
    <title>Secure Checkout - PixelPath Academy</title>
    <style>
        /* 🌟 Clean Light Theme 🌟 */
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background: #f4f7f6; color: #333; margin: 0; padding: 0; min-height: 100vh; display: flex; justify-content: center; align-items: center; }
        
        .navbar { position: absolute; top: 0; left: 0; width: 100%; padding: 20px 40px; box-sizing: border-box; display: flex; justify-content: space-between; align-items: center; border-bottom: 1px solid #e3e6f0; background: #ffffff; z-index: 10; box-shadow: 0 2px 10px rgba(0,0,0,0.05); }
        .navbar .logo { font-size: 1.5em; font-weight: bold; color: #2c3e50; text-decoration: none; }
        .navbar .logo span { color: #007bff; }
        .btn-back { color: #6c757d; text-decoration: none; font-weight: bold; transition: 0.3s; font-size: 0.95em;}
        .btn-back:hover { color: #007bff; }

        .checkout-container { display: flex; max-width: 1000px; width: 95%; background: #ffffff; border-radius: 15px; overflow: hidden; box-shadow: 0 10px 30px rgba(0,0,0,0.08); border: 1px solid #e3e6f0; margin-top: 80px; }
        
        /* القسم الأيسر (البيانات) */
        .form-section { flex: 1.8; padding: 40px; }
        .form-section h2 { color: #2c3e50; margin-top: 0; margin-bottom: 5px; font-size: 1.8em; }
        .course-title-display { color: #007bff; font-size: 1.2em; font-weight: bold; margin-bottom: 25px; padding-bottom: 15px; border-bottom: 2px solid #f8f9fa; display: block; }
        
        .form-group { margin-bottom: 20px; }
        .form-group label { display: block; margin-bottom: 8px; color: #495057; font-weight: bold; font-size: 0.9em; }
        .form-control { width: 100%; padding: 12px 15px; background: #f8f9fa; border: 1px solid #ced4da; color: #495057; border-radius: 8px; box-sizing: border-box; transition: 0.3s; font-size: 1em; font-family: inherit;}
        .form-control:focus { border-color: #80bdff; outline: none; background: #ffffff; box-shadow: 0 0 0 0.2rem rgba(0,123,255,.25); }
        .validator { color: #dc3545; font-size: 0.85em; display: block; margin-top: 5px; font-weight: bold; }

        /* أزرار اختيار طريقة الدفع */
        .payment-methods { display: flex; gap: 15px; margin-bottom: 25px; }
        .radio-btn-list { width: 100%; display: flex; gap: 15px; }
        .radio-btn-list input[type="radio"] { display: none; }
        .radio-btn-list label { flex: 1; text-align: center; padding: 15px; background: #f8f9fa; border: 2px solid #e3e6f0; border-radius: 8px; cursor: pointer; font-weight: bold; color: #6c757d; transition: 0.3s; }
        .radio-btn-list input[type="radio"]:checked + label { border-color: #007bff; color: #007bff; background: #eef2f7; }

        /* الصناديق */
        .card-box, .upload-box { background: #ffffff; padding: 25px; border-radius: 12px; border: 1px solid #e3e6f0; position: relative; box-shadow: 0 2px 5px rgba(0,0,0,0.02);}
        .upload-box { border: 2px dashed #ced4da; text-align: center; background: #f8f9fa; }

        /* القسم الأيمن (ملخص الطلب والكوبون) */
        .summary-section { flex: 1; background: #f8f9fa; padding: 40px; border-left: 1px solid #e3e6f0; display: flex; flex-direction: column; }
        .summary-section h3 { color: #2c3e50; margin-top: 0; margin-bottom: 20px; border-bottom: 2px solid #e3e6f0; padding-bottom: 15px; font-size: 1.4em; }
        
        .promo-box { display: flex; gap: 10px; margin-bottom: 30px; }
        .btn-apply { background: #6c757d; color: white; border: none; border-radius: 5px; padding: 0 15px; font-weight: bold; cursor: pointer; transition: 0.3s;}
        .btn-apply:hover { background: #007bff; color: white; }

        .summary-item { display: flex; justify-content: space-between; margin-bottom: 15px; color: #495057; font-size: 1.05em; font-weight:500;}
        .summary-total { display: flex; justify-content: space-between; margin-top: auto; padding-top: 20px; border-top: 2px dashed #ced4da; font-size: 1.4em; font-weight: bold; color: #28a745; }
        
        .btn-pay { width: 100%; background: #007bff; color: #fff; padding: 16px; border: none; border-radius: 8px; font-weight: bold; font-size: 1.1em; cursor: pointer; transition: 0.3s; margin-top: 30px; }
        .btn-pay:hover { background: #0056b3; box-shadow: 0 5px 15px rgba(0,123,255,0.3); transform: translateY(-2px); }

        .success-box { text-align: center; padding: 50px; background: #ffffff; width: 100%; border-radius: 15px; box-shadow: 0 10px 30px rgba(0,0,0,0.08); border: 1px solid #e3e6f0;}
        .btn-portal { display: inline-block; background: #28a745; color: #fff; padding: 12px 25px; border-radius: 8px; text-decoration: none; font-weight: bold; margin-top: 30px; transition: 0.3s; }
        .btn-portal:hover { background: #218838; transform: translateY(-2px); box-shadow: 0 4px 10px rgba(40,167,69,0.2); }
    </style>
</head>
<body>
    <form id="form1" runat="server" enctype="multipart/form-data">
        
        <div class="navbar">
            <a href="Default.aspx" class="logo">PixelPath <span>Academy</span></a>
            <a href="Courses.aspx" class="btn-back">← Back to Courses</a>
        </div>

        <asp:Panel ID="pnlCheckout" runat="server" CssClass="checkout-container">
            
            <div class="form-section">
                <h2>Secure Checkout 🔒</h2>
                <asp:Label ID="lblSelectedCourse" runat="server" CssClass="course-title-display" Text="Loading Course..."></asp:Label>

                <div class="form-group">
                    <label>Select Payment Method</label>
                    <asp:RadioButtonList ID="rblPaymentMethod" runat="server" CssClass="radio-btn-list" AutoPostBack="true" RepeatDirection="Horizontal" OnSelectedIndexChanged="rblPaymentMethod_SelectedIndexChanged">
                        <asp:ListItem Value="Card" Selected="True">💳 Credit Card</asp:ListItem>
                        <asp:ListItem Value="Transfer">🏦 Bank Transfer</asp:ListItem>
                    </asp:RadioButtonList>
                </div>

                <asp:Panel ID="pnlCreditCard" runat="server" CssClass="card-box">
                    <div class="form-group">
                        <label>Name on Card</label>
                        <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="e.g. ABDULRAHMAN"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="reqName" runat="server" ControlToValidate="txtName" ErrorMessage="Name is required" CssClass="validator" Display="Dynamic"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="regName" runat="server" ControlToValidate="txtName" ValidationExpression="^[a-zA-Z\s]+$" ErrorMessage="Letters only (No numbers)" CssClass="validator" Display="Dynamic"></asp:RegularExpressionValidator>
                    </div>

                    <div class="form-group">
                        <label>Card Number</label>
                        <asp:TextBox ID="txtCard" runat="server" CssClass="form-control" placeholder="0000 0000 0000 0000" MaxLength="16"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="reqCard" runat="server" ControlToValidate="txtCard" ErrorMessage="Card number is required" CssClass="validator" Display="Dynamic"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="regCard" runat="server" ControlToValidate="txtCard" ValidationExpression="^\d{16}$" ErrorMessage="Must be 16 digits" CssClass="validator" Display="Dynamic"></asp:RegularExpressionValidator>
                    </div>

                    <div style="display: flex; gap: 20px;">
                        <div class="form-group" style="flex: 1;">
                            <label>Expiry Date (MM/YY)</label>
                            <asp:TextBox ID="txtExpiry" runat="server" CssClass="form-control" placeholder="12/26" MaxLength="5"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="reqExp" runat="server" ControlToValidate="txtExpiry" ErrorMessage="Required" CssClass="validator" Display="Dynamic"></asp:RequiredFieldValidator>
                            <asp:RegularExpressionValidator ID="regExp" runat="server" ControlToValidate="txtExpiry" ValidationExpression="^(0[1-9]|1[0-2])\/?([2-9][4-9]|[3-9][0-9])$" ErrorMessage="Invalid (e.g. 12/26)" CssClass="validator" Display="Dynamic"></asp:RegularExpressionValidator>
                        </div>
                        <div class="form-group" style="flex: 1;">
                            <label>CVV</label>
                            <asp:TextBox ID="txtCVV" runat="server" CssClass="form-control" placeholder="123" MaxLength="3" TextMode="Password"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="reqCVV" runat="server" ControlToValidate="txtCVV" ErrorMessage="Required" CssClass="validator" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>
                    </div>
                </asp:Panel>

                <asp:Panel ID="pnlBankTransfer" runat="server" CssClass="upload-box" Visible="false">
                    
                    <div style="background: #ffffff; padding: 15px; border-radius: 8px; border: 1px solid #ced4da; margin-bottom: 20px; text-align: left; box-shadow: 0 2px 4px rgba(0,0,0,0.02);">
                        <p style="color: #007bff; margin: 0 0 10px 0; font-weight: bold; font-size:1.1em;">🏦 PixelPath Bank Details:</p>
                        <p style="margin: 5px 0; color: #495057; font-size: 0.95em;">Bank Name: <strong style="color: #2c3e50;">Maybank Malaysia</strong></p>
                        <p style="margin: 5px 0; color: #495057; font-size: 0.95em;">Account Name: <strong style="color: #2c3e50;">PixelPath Education</strong></p>
                        <p style="margin: 5px 0; color: #495057; font-size: 0.95em;">Account Number: <strong style="color: #dc3545; font-size:1.1em;">1140 1234 5678</strong></p>
                    </div>

                    <label style="color:#2c3e50; font-weight:bold; font-size:1.05em; margin-bottom:15px; display:block;">Upload Transfer Receipt</label>
                    <asp:FileUpload ID="fileReceipt" runat="server" CssClass="form-control" style="background: #ffffff; border: 1px solid #ced4da; padding: 10px;" />
                    <asp:RequiredFieldValidator ID="reqFile" runat="server" ControlToValidate="fileReceipt" ErrorMessage="Receipt is required!" CssClass="validator" Display="Dynamic" Enabled="false"></asp:RequiredFieldValidator>
                    <p style="color:#6c757d; font-size:0.85em; margin-top:10px;">JPG, PNG, or PDF formats allowed.</p>
                </asp:Panel>

                <asp:Label ID="lblMessage" runat="server" Font-Bold="true" style="display:block; margin-top:15px; text-align:center; color:#dc3545;"></asp:Label>
            </div>

            <div class="summary-section">
                <h3>Order Summary</h3>

                <div class="promo-box">
                    <asp:TextBox ID="txtPromo" runat="server" CssClass="form-control" placeholder="Promo Code" style="background:#ffffff;"></asp:TextBox>
                    <asp:Button ID="btnApplyPromo" runat="server" Text="Apply" CssClass="btn-apply" OnClick="btnApplyPromo_Click" CausesValidation="false" />
                </div>
                <asp:Label ID="lblPromoMsg" runat="server" Font-Size="0.9em" Font-Bold="true" style="display:block; margin-top:-20px; margin-bottom:20px;"></asp:Label>

                <div class="summary-item">
                    <span>Course Fee</span>
                    <asp:Label ID="lblCoursePrice" runat="server" Text="$0.00" Font-Bold="true" ForeColor="#2c3e50"></asp:Label>
                </div>
                
                <div class="summary-item" style="color:#28a745; font-weight:bold;" id="divDiscountRow" runat="server" visible="false">
                    <span>Discount</span>
                    <asp:Label ID="lblDiscount" runat="server" Text="-$0.00"></asp:Label>
                </div>
                
                <div class="summary-total">
                    <span>Total Due</span>
                    <asp:Label ID="lblTotalPrice" runat="server" Text="$0.00"></asp:Label>
                </div>

                <asp:Button ID="btnSubmit" runat="server" Text="Pay & Enroll Now 🔒" CssClass="btn-pay" OnClick="btnSubmit_Click" />
                <p style="text-align:center; color:#6c757d; font-size:0.85em; margin-top:20px;">Secured by 256-bit SSL encryption</p>
            </div>
        </asp:Panel>

        <asp:Panel ID="pnlSuccess" runat="server" CssClass="checkout-container" Visible="false" style="display:block; max-width: 650px;">
            <div class="success-box">
                <h2 style="color:#28a745; font-size:2em; margin-top:0;">🎉 Payment Successful!</h2>
                <p style="color:#495057; line-height:1.6; font-size:1.1em;">Thank you for your enrollment request. Your details have been securely submitted.<br /><br />
                    Status: <strong style="color:#ffc107; background:#fff3cd; padding:5px 10px; border-radius:5px; border:1px solid #ffeeba;">Pending Admin Approval</strong>.</p>
                <a href="MyCourses.aspx" class="btn-portal">Go to My Learning Portal 🚀</a>
            </div>
        </asp:Panel>

    </form>
</body>
</html>