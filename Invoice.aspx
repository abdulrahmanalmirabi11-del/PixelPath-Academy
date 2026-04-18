<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Invoice.aspx.cs" Inherits="PixelPath_Academy.Invoice" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Official Invoice - PixelPath Academy</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, sans-serif; padding: 50px; background: #f4f7f6; color: #333; }
        .invoice-card { background: white; padding: 40px; border-radius: 10px; box-shadow: 0 4px 15px rgba(0,0,0,0.1); max-width: 600px; margin: auto; border-top: 5px solid #00ffcc; }
        .header { border-bottom: 2px solid #eee; padding-bottom: 15px; margin-bottom: 25px; text-align: center; }
        .header h1 { margin: 0; color: #121e24; }
        .header span { color: #00ffcc; }
        .detail-row { display: flex; justify-content: space-between; margin-bottom: 12px; font-size: 1.1em; }
        .detail-row strong { color: #555; }
        hr { border: 0; border-top: 1px solid #eee; margin: 20px 0; }
        .total-row { font-size: 1.3em; color: #121e24; }
        .btn-print { background: #00ffcc; color: #000; padding: 12px 25px; border: none; border-radius: 5px; cursor: pointer; font-weight: bold; font-size: 1.1em; margin-top: 30px; width: 100%; transition: 0.3s; }
        .btn-print:hover { background: #00ccaa; }
        @media print { .btn-print { display: none; } body { padding: 0; background: white; } .invoice-card { box-shadow: none; border: none; } }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="invoice-card">
            <div class="header">
                <h1>PixelPath <span>Academy</span></h1>
                <p style="color: #888; margin-top: 5px;">Official Payment Receipt</p>
            </div>
            
            <asp:Panel ID="pnlInvoiceData" runat="server">
                <div class="detail-row">
                    <strong>Student Email:</strong>
                    <asp:Label ID="lblStudentEmail" runat="server"></asp:Label>
                </div>
                <div class="detail-row">
                    <strong>Enrolled Course:</strong>
                    <asp:Label ID="lblCourseName" runat="server"></asp:Label>
                </div>
                <div class="detail-row">
                    <strong>Date of Payment:</strong>
                    <asp:Label ID="lblDate" runat="server"></asp:Label>
                </div>
                
                <hr />
                
                <div class="detail-row">
                    <strong>Original Course Price:</strong>
                    <asp:Label ID="lblOriginalPrice" runat="server" style="text-decoration: line-through; color: #aaa;"></asp:Label>
                </div>
                <div class="detail-row">
                    <strong>Discount Applied:</strong>
                    <asp:Label ID="lblDiscount" runat="server" ForeColor="#ff4d4d" Font-Bold="true"></asp:Label>
                </div>
                
                <hr />
                
                <div class="detail-row total-row">
                    <strong>Total Amount Paid:</strong>
                    <asp:Label ID="lblTotal" runat="server" Font-Bold="true" ForeColor="#00b386"></asp:Label>
                </div>
                
                <button type="button" class="btn-print" onclick="window.print()">🖨️ Print Receipt</button>
            </asp:Panel>

            <asp:Label ID="lblError" runat="server" ForeColor="Red" Font-Bold="true" style="display:block; text-align:center;"></asp:Label>
        </div>
    </form>
</body>
</html>