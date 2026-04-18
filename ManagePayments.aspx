<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ManagePayments.aspx.cs" Inherits="PixelPath_Academy.ManagePayments" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8">
    <title>Manage Payments - PixelPath Admin</title>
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
        
        .section-box { background: #ffffff; padding: 25px; border-radius: 10px; border: 1px solid #e3e6f0; margin-bottom: 25px; box-shadow: 0 4px 6px rgba(0,0,0,0.03); }
        
        .admin-table { width: 100%; border-collapse: collapse; background: #ffffff; border-radius: 8px; overflow: hidden; margin-top: 10px; border: 1px solid #e3e6f0; box-shadow: 0 2px 5px rgba(0,0,0,0.05); }
        .admin-table th { background: #f8f9fa; color: #495057; padding: 15px; text-align: left; font-size: 1.05em; border-bottom: 2px solid #e3e6f0; white-space: nowrap;}
        .admin-table td { padding: 15px; border-bottom: 1px solid #e3e6f0; color: #333; vertical-align: middle; }
        .admin-table tr:hover { background: #f1f3f5; }
        
        .status-badge { padding: 5px 12px; border-radius: 15px; font-size: 0.85em; font-weight: bold; display: inline-block; white-space: nowrap;}
        
        .btn-approve, .btn-reject, .receipt-link, .btn-invoice { display: inline-block; white-space: nowrap; text-decoration: none; font-weight: bold; padding: 8px 12px; border-radius: 4px; font-size: 0.85em; transition: 0.3s; margin: 2px 0; text-align: center; }
        .btn-approve { background: #28a745; color: #fff; border: none; cursor: pointer; margin-right: 5px; }
        .btn-approve:hover { background: #218838; }
        .btn-reject { background: #dc3545; color: #fff; border: none; cursor: pointer; }
        .btn-reject:hover { background: #c82333; }
        .receipt-link { background: #eef2f7; border: 1px solid #007bff; color: #007bff; }
        .receipt-link:hover { background: #007bff; color: #fff; }
        
        .btn-invoice { background: #17a2b8; color: #fff; border: none; border-radius: 5px; }
        .btn-invoice:hover { background: #138496; transform: translateY(-1px); }
    </style>

    <script type="text/javascript">
        function confirmReject() {
            var reason = prompt("Please enter the reason for rejection (This will be sent to the student):");
            if (reason != null && reason.trim() !== "") {
                document.getElementById('<%= hdnRejectReason.ClientID %>').value = reason;
                return true;
            }
            return false;
        }
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <asp:HiddenField ID="hdnRejectReason" runat="server" />

        <div class="sidebar">
            <h2>Admin Center</h2>
            <a href="Dashboard.aspx">🧭 Dashboard</a>
            <a href="ManageUsers.aspx">👥 Manage Users</a>
            <a href="ManageInstructors.aspx">👨‍🏫 Instructors</a>
            <a href="ManageCategories.aspx">📂 Categories</a>
            <a href="ManageCourses.aspx">📚 Courses</a>
            <a href="ManageTasks.aspx">📝 Course Tasks QA</a>
            <a href="ManageLiveClasses.aspx">📅 Live Classes</a>
            <a href="ManagePayments.aspx" class="active">💳 Payments</a>
            <a href="ManageSupport.aspx">🎧 Support Tickets</a>
            <a href="ManageReviews.aspx">⭐ Reviews</a>
            <a href="ManageVisitors.aspx">👁️ Site Visitors</a>
            <hr />
            <a href="CoursePlayer.aspx" style="color: #ffc107;">📺 Student Portal</a>
            <a href="Default.aspx">🌐 View Site</a>
            <asp:Button ID="btnLogout" runat="server" Text="Log Out" CssClass="btn-logout" OnClick="btnLogout_Click" />
        </div>

        <div class="main-content">
            <div class="header-flex"><h2>Enrollments & Payments</h2></div>
            
            <asp:Label ID="lblMessage" runat="server" style="display:block; margin-bottom:15px; font-weight:bold;"></asp:Label>

            <div style="display: grid; grid-template-columns: 2fr 1fr; gap: 20px;">
                
                <div style="overflow-x: auto;">
                    <asp:GridView ID="GridPayments" runat="server" CssClass="admin-table" AutoGenerateColumns="False" DataKeyNames="Id"
                        OnRowCommand="GridPayments_RowCommand" GridLines="None" EmptyDataText="No enrollments found.">
                        <Columns>
                            <asp:BoundField DataField="UserEmail" HeaderText="Student Email" />
                            <asp:BoundField DataField="CourseName" HeaderText="Course" />
                            <asp:BoundField DataField="CardName" HeaderText="Card Holder" />
                            <asp:TemplateField HeaderText="Receipt">
                                <ItemStyle Wrap="False" />
                                <ItemTemplate>
                                    <a href='<%# ResolveUrl(Eval("ReceiptPath").ToString()) %>' target="_blank" class="receipt-link">View Receipt</a>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Status">
                                <ItemTemplate>
                                    <span class="status-badge" style='<%# Eval("Status").ToString() == "Pending" ? "background:#fff3cd; color:#856404; border:1px solid #ffeeba;" : (Eval("Status").ToString() == "Approved" ? "background:#d4edda; color:#155724; border:1px solid #c3e6cb;" : "background:#f8d7da; color:#721c24; border:1px solid #f5c6cb;") %>'>
                                        <%# Eval("Status") %>
                                    </span>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:BoundField DataField="EnrollDate" HeaderText="Date" DataFormatString="{0:dd MMM yyyy}" />
                            
                            <asp:TemplateField HeaderText="Actions">
                                <ItemStyle Wrap="False" />
                                <ItemTemplate>
                                    <asp:Button ID="btnApprove" runat="server" Text="Approve" CommandName="ApproveStatus" CommandArgument='<%# Eval("Id") %>' CssClass="btn-approve" Visible='<%# Eval("Status").ToString() == "Pending" %>' />
                                    
                                    <asp:Button ID="btnReject" runat="server" Text="Reject" CommandName="RejectStatus" CommandArgument='<%# Eval("Id") %>' CssClass="btn-reject" Visible='<%# Eval("Status").ToString() == "Pending" %>' OnClientClick="return confirmReject();" />
                                    
                                    <a href='Invoice.aspx?id=<%# Eval("Id") %>' target="_blank" class="btn-invoice" style='<%# Eval("Status").ToString() == "Approved" ? "display:inline-block;" : "display:none;" %>'>🖨️ Print Invoice</a>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>

                <div>
                    <div class="section-box" style="border-top: 4px solid #17a2b8;">
                        <h3 style="color: #17a2b8;">💳 Verification Guide</h3>
                        <p style="color: #495057; font-size: 0.9em; line-height: 1.6;">
                            • Click <strong>"View Receipt"</strong> to open the uploaded payment proof.<br /><br />
                            • <strong style="color:#28a745;">Automated Approval:</strong> Approving an order instantly unlocks the course and sends a Welcome Email to the student.<br /><br />
                            • <strong style="color:#dc3545;">Smart Rejection:</strong> If rejected, you'll be asked to provide a reason which will be directly sent to the student's inbox.
                        </p>
                    </div>
                </div>

            </div>
        </div>
    </form>
</body>
</html>