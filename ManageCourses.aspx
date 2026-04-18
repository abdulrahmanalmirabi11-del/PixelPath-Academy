<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ManageCourses.aspx.cs" Inherits="PixelPath_Academy.ManageCourses" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8">
    <title>Manage Courses - PixelPath Admin</title>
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
        .admin-box, .section-box { background: #ffffff; padding: 25px; border-radius: 10px; border: 1px solid #e3e6f0; margin-bottom: 30px; box-shadow: 0 4px 6px rgba(0,0,0,0.03); }
        .grid-box { display: grid; grid-template-columns: 1fr 1fr 1fr 1fr; gap: 15px; }
        .admin-box h3, .section-box h3 { margin-top: 0; color: #007bff; border-bottom: 1px solid #e3e6f0; padding-bottom: 10px; margin-bottom: 20px; font-size: 1.3em; }
        .full-width { grid-column: span 4; width: 100%; }

        .form-group { margin-bottom: 15px; display: flex; flex-direction: column; }
        .form-group label { margin-bottom: 5px; color: #495057; font-size: 0.9em; font-weight: bold; }
        .form-control { width: 100%; padding: 10px; background: #ffffff; border: 1px solid #ced4da; color: #495057; border-radius: 5px; box-sizing: border-box; transition: 0.3s; }
        .form-control:focus { border-color: #80bdff; outline: none; box-shadow: 0 0 0 0.2rem rgba(0,123,255,.25); }

        .btn-action { background: #007bff; color: #fff; padding: 10px 20px; border: none; border-radius: 5px; font-weight: bold; cursor: pointer; transition: 0.3s; width: auto; font-size: 1em; }
        .btn-action:hover { background: #0056b3; transform: translateY(-1px); }

        .admin-table { width: 100%; border-collapse: collapse; background: #ffffff; border-radius: 8px; overflow: hidden; box-shadow: 0 2px 5px rgba(0,0,0,0.05); border: 1px solid #e3e6f0; }
        .admin-table th { background: #f8f9fa; color: #495057; padding: 15px; text-align: left; font-size: 1.05em; border-bottom: 2px solid #e3e6f0; }
        .admin-table td { padding: 15px; border-bottom: 1px solid #e3e6f0; color: #333; vertical-align: middle; }
        .admin-table tr:hover { background: #f1f3f5; }
        .edit-btn { color: #007bff; text-decoration: none; font-weight: bold; margin-right: 10px; transition: 0.3s; }

        .stats-container { display: flex; gap: 20px; margin-bottom: 30px; flex-wrap: wrap; }
        .stat-card { background: #ffffff; padding: 25px; border-radius: 10px; flex: 1; border: 1px solid #e3e6f0; border-left: 4px solid #007bff; box-shadow: 0 2px 4px rgba(0,0,0,0.04); }
        .stat-card h4 { margin: 0; color: #6c757d; font-size: 0.9em; text-transform: uppercase; }
        .stat-card h2 { margin: 15px 0 0 0; color: #2c3e50; font-size: 2.5em; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="sidebar">
            <h2>Admin Center</h2>
            <a href="Dashboard.aspx">🧭 Dashboard</a>
            <a href="ManageUsers.aspx">👥 Manage Users</a>
            <a href="ManageInstructors.aspx">👨‍🏫 Instructors</a>
            <a href="ManageCategories.aspx">📂 Categories</a>
            <a href="ManageCourses.aspx" class="active">📚 Courses</a>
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
            <div class="stats-container">
                <div class="stat-card">
                    <h4>Total Active Courses</h4>
                    <h2><asp:Label ID="lblTotalCrs" runat="server" ForeColor="#007bff"></asp:Label></h2>
                </div>
                <div class="stat-card" style="border-left-color: #28a745;">
                    <h4>Registered Students</h4>
                    <h2 style="color:#28a745;"><asp:Label ID="lblTotalStd" runat="server"></asp:Label></h2>
                </div>
                <div class="stat-card" style="border-left-color: #ffc107;">
                    <h4>Pending Enrollments</h4>
                    <h2 style="color:#ffc107;"><asp:Label ID="lblPendingEnr" runat="server"></asp:Label></h2>
                </div>
                <div class="stat-card" style="border-left-color: #17a2b8;">
                    <h4>System Status</h4>
                    <h2 style="color: #17a2b8;">Online</h2>
                </div>
            </div>

            <div class="admin-box grid-box">
                <div class="full-width"><h3>Add New Course</h3></div>
                
                <div class="form-group" style="grid-column: span 2;">
                    <label>Course Title</label>
                    <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control" placeholder="e.g. Advanced Game Design"></asp:TextBox>
                </div>
                
                <div class="form-group" style="grid-column: span 2;">
                    <label>Assign Instructor</label>
                    <asp:DropDownList ID="ddlInstructor" runat="server" CssClass="form-control"></asp:DropDownList>
                </div>

                <div class="form-group" style="grid-column: span 2;">
                    <label>Category</label>
                    <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-control"></asp:DropDownList>
                </div>
                
                <div class="form-group" style="grid-column: span 2;">
                    <label>Price ($)</label>
                    <asp:TextBox ID="txtPrice" runat="server" CssClass="form-control" TextMode="Number" placeholder="0.00"></asp:TextBox>
                </div>

                <div class="form-group full-width">
                    <label>Course Description</label>
                    <asp:TextBox ID="txtDesc" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" placeholder="What will students learn?"></asp:TextBox>
                </div>
                <div class="full-width">
                    <asp:Button ID="btnAddCourse" runat="server" Text="Publish Course 🚀" CssClass="btn-action" OnClick="btnAddCourse_Click" />
                    <asp:Label ID="lblMessage" runat="server" style="display:block; margin-top:10px; font-weight:bold;"></asp:Label>
                </div>
            </div>

            <div class="section-box">
                <h3>Course Database</h3>
                <p style="color:#6c757d; font-size:0.9em; margin-top:-10px; margin-bottom:20px;">Use the table below to Edit or Delete existing courses and re-assign instructors.</p>
                
                <asp:GridView ID="GridViewCourses" runat="server" CssClass="admin-table" AutoGenerateColumns="False" DataKeyNames="Id" 
                    OnRowEditing="GridViewCourses_RowEditing" OnRowCancelingEdit="GridViewCourses_RowCancelingEdit" 
                    OnRowUpdating="GridViewCourses_RowUpdating" OnRowDeleting="GridViewCourses_RowDeleting" 
                    OnRowDataBound="GridViewCourses_RowDataBound" GridLines="None">
                    <Columns>
                        <asp:BoundField DataField="Id" HeaderText="ID" ReadOnly="True" />
                        
                        <asp:TemplateField HeaderText="Course Title">
                            <ItemTemplate><%# Eval("Title") %></ItemTemplate>
                            <EditItemTemplate>
                                <asp:TextBox ID="txtEditTitle" runat="server" Text='<%# Eval("Title") %>' CssClass="form-control" style="padding:5px; margin:0;"></asp:TextBox>
                            </EditItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Instructor">
                            <ItemTemplate>
                                <span style="color:#007bff; font-weight:bold;"><%# Eval("InstructorEmail") %></span>
                            </ItemTemplate>
                            <EditItemTemplate>
                                <asp:DropDownList ID="ddlEditInstructor" runat="server" CssClass="form-control" style="padding:5px; margin:0;"></asp:DropDownList>
                                <asp:HiddenField ID="hdnCurrentInstructor" runat="server" Value='<%# Eval("InstructorEmail") %>' />
                            </EditItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Category">
                            <ItemTemplate><%# Eval("Category") %></ItemTemplate>
                            <EditItemTemplate>
                                <asp:TextBox ID="txtEditCategory" runat="server" Text='<%# Eval("Category") %>' CssClass="form-control" style="padding:5px; margin:0;"></asp:TextBox>
                            </EditItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Price">
                            <ItemTemplate><%# Eval("Price", "{0:C}") %></ItemTemplate>
                            <EditItemTemplate>
                                <asp:TextBox ID="txtEditPrice" runat="server" Text='<%# Eval("Price") %>' CssClass="form-control" TextMode="Number" style="padding:5px; margin:0;"></asp:TextBox>
                            </EditItemTemplate>
                        </asp:TemplateField>

                        <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" ControlStyle-CssClass="edit-btn" />
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </form>
</body>
</html>