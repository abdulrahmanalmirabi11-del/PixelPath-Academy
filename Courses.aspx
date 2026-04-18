<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Courses.aspx.cs" Inherits="PixelPath_Academy.Courses" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8">
    <title>Explore Courses - PixelPath Academy</title>
    <style>
        /* 🌟 Clean Light Theme 🌟 */
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background: #f4f7f6; color: #333; margin: 0; padding: 0; min-height: 100vh; display: flex; flex-direction: column; }
        
        /* شريط التنقل */
        .navbar { background: #ffffff; padding: 15px 40px; display: flex; justify-content: space-between; align-items: center; border-bottom: 1px solid #e3e6f0; position: sticky; top: 0; z-index: 100; box-shadow: 0 2px 10px rgba(0,0,0,0.05); }
        .navbar .logo { font-size: 1.5em; font-weight: bold; color: #2c3e50; text-decoration: none; }
        .navbar .logo span { color: #007bff; }
        .nav-links { display: flex; align-items: center; }
        .nav-links a { color: #495057; text-decoration: none; margin-left: 20px; font-weight: 600; transition: color 0.3s; }
        .nav-links a:hover { color: #007bff; }
        
        /* زر الدخول للوحة التحكم */
        .portal-btn { background: #007bff; color: white !important; padding: 8px 18px; border-radius: 5px; font-weight: bold; transition: 0.3s; margin-left: 20px; display: inline-block; }
        .portal-btn:hover { background: #0056b3; transform: translateY(-2px); box-shadow: 0 4px 8px rgba(0,123,255,0.2); }

        /* ترويسة الصفحة */
        .page-header { text-align: center; padding: 60px 20px 40px; background: linear-gradient(135deg, #ffffff 0%, #eef2f7 100%); border-bottom: 1px solid #e3e6f0;}
        .page-header h1 { font-size: 3em; color: #2c3e50; margin: 0 0 10px 0; }
        .page-header p { color: #6c757d; font-size: 1.2em; max-width: 600px; margin: 0 auto; line-height: 1.6;}

        /* حاوية الكورسات */
        .courses-container { max-width: 1200px; margin: 0 auto; padding: 40px 20px; display: flex; flex-wrap: wrap; gap: 30px; justify-content: center; padding-bottom: 80px; flex-grow: 1; }
        
        /* تصميم كارت الكورس */
        .course-card { background: #ffffff; border: 1px solid #e3e6f0; border-radius: 12px; width: 320px; overflow: hidden; transition: transform 0.3s, box-shadow 0.3s; display: flex; flex-direction: column; box-shadow: 0 4px 10px rgba(0,0,0,0.03); }
        .course-card:hover { transform: translateY(-10px); box-shadow: 0 15px 30px rgba(0,0,0,0.08); border-color: #007bff; }
        
        /* صورة تعبيرية للكورس (نأخذ أول حرف من التصنيف) */
        .course-img { height: 160px; background: linear-gradient(135deg, #eef2f7, #cce5ff); display: flex; align-items: center; justify-content: center; color: #007bff; font-size: 5em; font-weight: bold; text-transform: uppercase; opacity: 0.8; border-bottom: 1px solid #e3e6f0;}
        
        /* محتوى الكارت */
        .course-content { padding: 25px; flex-grow: 1; display: flex; flex-direction: column; }
        .course-category { color: #007bff; font-size: 0.85em; font-weight: bold; text-transform: uppercase; margin-bottom: 8px; background: #eef2f7; padding: 4px 10px; border-radius: 20px; display: inline-block; align-self: flex-start;}
        .course-title { font-size: 1.3em; margin: 0 0 10px 0; color: #2c3e50; line-height: 1.3; font-weight: 800;}
        .course-desc { color: #6c757d; font-size: 0.95em; line-height: 1.6; margin-bottom: 20px; flex-grow: 1; }
        
        /* ذيل الكارت (السعر وزر التسجيل) */
        .course-footer { display: flex; justify-content: space-between; align-items: center; border-top: 1px solid #e3e6f0; padding-top: 15px; }
        .course-price { font-size: 1.4em; font-weight: bold; color: #28a745; }
        .btn-enroll { background: #007bff; color: #fff; padding: 10px 20px; text-decoration: none; border-radius: 5px; font-weight: bold; transition: 0.3s; cursor: pointer; border: none; font-size: 0.95em;}
        .btn-enroll:hover { background: #0056b3; box-shadow: 0 4px 8px rgba(0,123,255,0.2); transform: translateY(-2px); }
        
        .no-courses { text-align: center; color: #6c757d; font-size: 1.2em; width: 100%; padding: 50px; border: 2px dashed #ced4da; border-radius: 10px; background: #ffffff;}
    </style>
</head>
<body>
    <form id="form1" runat="server">
        
        <div class="navbar">
            <a href="Default.aspx" class="logo">PixelPath <span>Academy</span></a>
            <div class="nav-links">
                <a href="Default.aspx">Home</a>
                <a href="Courses.aspx">Courses</a>

                <asp:PlaceHolder ID="phLoggedOut" runat="server">
                    <a href="Login.aspx" style="color: #007bff; font-weight:bold;">Login</a>
                </asp:PlaceHolder>

                <asp:PlaceHolder ID="phLoggedIn" runat="server" Visible="false">
                    <asp:HyperLink ID="linkDashboard" runat="server" CssClass="portal-btn">My Portal 🚀</asp:HyperLink>
                </asp:PlaceHolder>
            </div>
        </div>

        <div class="page-header">
            <h1>Explore Our Courses</h1>
            <p>Level up your skills with our expert-led programs designed for real-world success.</p>
        </div>

        <div class="courses-container">
            <asp:Repeater ID="RepeaterCourses" runat="server">
                <ItemTemplate>
                    <div class="course-card">
                        <div class="course-img">
                            <%# Eval("Category").ToString().Substring(0, 1) %>
                        </div>
                        <div class="course-content">
                            <div class="course-category"><%# Eval("Category") %></div>
                            <h3 class="course-title"><%# Eval("Title") %></h3>
                            <p class="course-desc"><%# Eval("Description") %></p>
                            
                            <div class="course-footer">
                                <div class="course-price">$<%# Eval("Price", "{0:0.00}") %></div>
                                
                                <a href='Checkout.aspx?course=<%# Server.UrlEncode(Eval("Title").ToString()) %>' class="btn-enroll">Enroll Now 🛒</a>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
            
            <asp:Label ID="lblNoCourses" runat="server" CssClass="no-courses" Visible="false" Text="More courses coming soon! Stay tuned."></asp:Label>
        </div>

    </form>
</body>
</html>