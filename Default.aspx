<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="PixelPath_Academy.Default" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>PixelPath Academy - Master The Future</title>
    <style>
        /* 🌟 Clean Light Theme 🌟 */
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background: #f4f7f6; color: #333; margin: 0; padding: 0; overflow-x: hidden; scroll-behavior: smooth; }
        a { text-decoration: none; }
        
        .promo-banner { position: fixed; top: 0; left: 0; width: 100%; z-index: 1001; background: #ffc107; color: #212529; text-align: center; padding: 12px 20px; font-weight: bold; font-size: 0.95em; letter-spacing: 1px; box-sizing: border-box; }
        .promo-banner .close-btn { float: right; font-size: 1.2em; cursor: pointer; transition: 0.3s; margin-top: -2px; }
        .promo-banner .close-btn:hover { color: #fff; }

        .navbar { background: #ffffff; padding: 20px 50px; display: flex; justify-content: space-between; align-items: center; border-bottom: 1px solid #e3e6f0; position: sticky; top: 42px; z-index: 1000; box-shadow: 0 2px 10px rgba(0,0,0,0.05); transition: top 0.3s; }
        .navbar .logo { font-size: 1.8em; font-weight: bold; color: #2c3e50; letter-spacing: 1px; }
        .navbar .logo span { color: #007bff; }
        .nav-links { display: flex; align-items: center; gap: 25px; }
        .nav-links a { color: #495057; font-weight: 600; transition: color 0.3s; }
        .nav-links a:hover { color: #007bff; }
        
        .btn-login { color: #007bff; border: 1px solid #007bff; padding: 8px 20px; border-radius: 20px; transition: 0.3s; font-weight: bold;}
        .btn-login:hover { background: #eef2f7; }
        .btn-register { background: #007bff; color: #fff !important; padding: 8px 20px; border-radius: 20px; font-weight: bold; transition: 0.3s; }
        .btn-register:hover { background: #0056b3; box-shadow: 0 4px 8px rgba(0,123,255,0.2); transform: translateY(-2px); }
        .portal-btn { background: #28a745; color: #fff !important; padding: 8px 20px; border-radius: 20px; font-weight: bold; transition: 0.3s; }
        .portal-btn:hover { background: #218838; box-shadow: 0 4px 8px rgba(40,167,69,0.2); transform: translateY(-2px); }

        .hero { min-height: 80vh; display: flex; flex-direction: column; justify-content: center; align-items: center; text-align: center; padding: 0 20px; background: linear-gradient(135deg, #ffffff 0%, #eef2f7 100%); margin-top: 0; border-bottom: 1px solid #e3e6f0;}
        .hero h1 { font-size: 4.5em; color: #2c3e50; margin-bottom: 20px; z-index: 2; line-height: 1.1; }
        .hero h1 span { color: #007bff; }
        .hero p { font-size: 1.25em; color: #6c757d; max-width: 650px; line-height: 1.6; margin-bottom: 40px; z-index: 2; }
        .hero-btns { display: flex; gap: 20px; z-index: 2; }
        .hero-btn-primary { background: #007bff; color: #fff; padding: 16px 40px; border-radius: 30px; font-size: 1.1em; font-weight: bold; transition: 0.3s; }
        .hero-btn-primary:hover { background: #0056b3; transform: translateY(-3px); box-shadow: 0 8px 15px rgba(0,123,255,0.2); }
        .hero-btn-secondary { background: #ffffff; color: #007bff; padding: 16px 40px; border-radius: 30px; font-size: 1.1em; font-weight: bold; border: 2px solid #007bff; transition: 0.3s; }
        .hero-btn-secondary:hover { background: #eef2f7; }

        .stats-container { display: flex; justify-content: center; gap: 60px; padding: 40px 20px; background: #ffffff; border-bottom: 1px solid #e3e6f0; flex-wrap: wrap;}
        .stat-item { text-align: center; }
        .stat-number { font-size: 2.5em; font-weight: bold; color: #007bff; display: block; }
        .stat-label { color: #6c757d; font-size: 1.1em; font-weight: 600; text-transform: uppercase; letter-spacing: 1px; }

        .section-title { font-size: 2.8em; color: #2c3e50; margin-bottom: 50px; text-align: center; }
        .section-title span { color: #007bff; }
        
        .featured-courses { padding: 80px 20px; max-width: 1200px; margin: 0 auto; }
        .courses-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(320px, 1fr)); gap: 30px; }
        .course-card { background: #ffffff; border: 1px solid #e3e6f0; border-radius: 12px; overflow: hidden; transition: 0.3s; position: relative; box-shadow: 0 4px 10px rgba(0,0,0,0.03); }
        .course-card:hover { transform: translateY(-10px); box-shadow: 0 15px 30px rgba(0,0,0,0.08); border-color: #007bff; }
        .badge { position: absolute; top: 15px; right: 15px; background: #dc3545; color: white; padding: 5px 10px; border-radius: 20px; font-size: 0.8em; font-weight: bold; z-index: 2; }
        .c-img { height: 180px; background: linear-gradient(135deg, #eef2f7, #cce5ff); display: flex; align-items: center; justify-content: center; font-size: 4em; color: #007bff; opacity: 0.8; border-bottom: 1px solid #e3e6f0;}
        .c-content { padding: 25px; }
        .c-title { font-size: 1.4em; color: #2c3e50; margin: 0 0 10px 0; font-weight: 800;}
        .c-desc { color: #6c757d; font-size: 0.95em; line-height: 1.5; margin-bottom: 20px; min-height: 80px; }
        .c-footer { display: flex; justify-content: space-between; align-items: center; border-top: 1px solid #e3e6f0; padding-top: 15px; }
        .price-box { display: flex; flex-direction: column; }
        .old-price { color: #dc3545; text-decoration: line-through; font-size: 0.9em; }
        .new-price { color: #28a745; font-size: 1.4em; font-weight: bold; }
        .btn-enroll { background: #007bff; color: #fff; padding: 8px 20px; border-radius: 5px; font-weight: bold; transition: 0.3s; font-size: 0.95em;}
        .btn-enroll:hover { background: #0056b3; transform: translateY(-2px); }

        .features { padding: 80px 20px; background: #f8f9fa; text-align: center; border-top: 1px solid #e3e6f0; border-bottom: 1px solid #e3e6f0;}
        .features-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(300px, 1fr)); gap: 40px; max-width: 1200px; margin: 0 auto; }
        .feature-card { background: #ffffff; padding: 40px 30px; border-radius: 15px; border: 1px solid #e3e6f0; transition: 0.3s; box-shadow: 0 4px 6px rgba(0,0,0,0.02);}
        .feature-card:hover { transform: translateY(-5px); border-color: #007bff; box-shadow: 0 10px 20px rgba(0,123,255,0.1); }
        .feature-icon { font-size: 3.5em; margin-bottom: 20px; }
        .feature-card h3 { color: #2c3e50; font-size: 1.5em; margin-bottom: 15px; }
        .feature-card p { color: #6c757d; line-height: 1.6; }

        .reviews { padding: 80px 20px; max-width: 1200px; margin: 0 auto; }
        .reviews-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(300px, 1fr)); gap: 30px; }
        .review-card { background: #ffffff; padding: 30px; border-radius: 15px; border-left: 4px solid #007bff; position: relative; border-top: 1px solid #e3e6f0; border-right: 1px solid #e3e6f0; border-bottom: 1px solid #e3e6f0; box-shadow: 0 4px 10px rgba(0,0,0,0.03);}
        .review-card::after { content: '❞'; position: absolute; top: 10px; right: 20px; font-size: 4em; color: rgba(0,123,255,0.1); font-family: serif; }
        .stars { color: #ffc107; font-size: 1.2em; margin-bottom: 15px; }
        .r-text { color: #495057; font-style: italic; line-height: 1.6; margin-bottom: 20px; }
        .r-author { font-weight: bold; color: #007bff; text-transform: capitalize; }
        .r-role { color: #6c757d; font-size: 0.85em; }

        .footer { background: #2c3e50; padding: 60px 50px 20px; color: #fff;}
        .footer-content { display: grid; grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); gap: 40px; max-width: 1200px; margin: 0 auto; margin-bottom: 40px; }
        .footer-col h3 { color: #fff; margin-bottom: 20px; font-size: 1.3em; border-bottom: 2px solid #007bff; display: inline-block; padding-bottom: 5px;}
        .footer-col p { color: #adb5bd; line-height: 1.6; margin-bottom: 10px; }
        .footer-col a { color: #adb5bd; display: block; margin-bottom: 10px; transition: 0.3s; }
        .footer-col a:hover { color: #fff; padding-left: 5px; }
        .contact-info { display: flex; align-items: center; gap: 10px; color: #66b0ff; margin-bottom: 15px; font-size: 1.1em; }
        .copyright { text-align: center; color: #adb5bd; padding-top: 20px; border-top: 1px solid #34495e; font-size: 0.9em; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        
        <div class="promo-banner" id="promoBanner">
            🚀 Flash Sale! Get 50% OFF on all Web & Game Development Courses. Use code: PIXEL50
            <span class="close-btn" onclick="closePromo()">✖</span>
        </div>

        <div class="navbar" id="mainNavbar">
            <a href="Default.aspx" class="logo">PixelPath <span>Academy</span></a>
            <div class="nav-links">
                <a href="Default.aspx">Home</a>
                <a href="Courses.aspx">Courses</a>
                
                <asp:PlaceHolder ID="phLoggedOut" runat="server">
                    <a href="Login.aspx" class="btn-login">Login</a>
                    <a href="Register.aspx" class="btn-register">Sign Up</a>
                </asp:PlaceHolder>

                <asp:PlaceHolder ID="phLoggedIn" runat="server" Visible="false">
                    <asp:HyperLink ID="linkDashboard" runat="server" CssClass="portal-btn">My Portal 🚀</asp:HyperLink>
                </asp:PlaceHolder>
            </div>
        </div>

        <div class="hero">
            <h1>Master The Future of <br><span>Software & Games</span></h1>
            <p>Join our growing community of students mastering programming, databases, and game development. Turn your passion into a tech career today.</p>
            <div class="hero-btns">
                <a href="Courses.aspx" class="hero-btn-primary">Explore Courses 🔥</a>
                <a href="Register.aspx" class="hero-btn-secondary">Get Started</a>
            </div>
        </div>

       <div class="stats-container">
            <div class="stat-item">
                <asp:Label ID="lblStudentsCount" runat="server" CssClass="stat-number" Text="0+"></asp:Label>
                <span class="stat-label">Active Students</span>
            </div>
            <div class="stat-item">
                <asp:Label ID="lblCoursesCount" runat="server" CssClass="stat-number" Text="0"></asp:Label>
                <span class="stat-label">Premium Courses</span>
            </div>
            <div class="stat-item">
                <asp:Label ID="lblAvgRating" runat="server" CssClass="stat-number" Text="0.0/5"></asp:Label>
                <span class="stat-label">Average Rating</span>
            </div>
            <div class="stat-item">
                <asp:Label ID="lblEnrollmentsCount" runat="server" CssClass="stat-number" Text="0"></asp:Label>
                <span class="stat-label">Total Enrollments</span>
            </div>
        </div>

        <div class="featured-courses">
            <h2 class="section-title">Top 3 Selling <span>Courses</span></h2>
            <div class="courses-grid">
                
                <div class="course-card">
                    <div class="badge">🔥 Best Seller</div>
                    <div class="c-img">💻</div>
                    <div class="c-content">
                        <h3 class="c-title">Full-Stack Web Mastery</h3>
                        <p class="c-desc">Build complete web apps from scratch using HTML, CSS, JS, SQL, and ASP.NET. You will learn front-end design, back-end logic, and database management.</p>
                        <div class="c-footer">
                            <div class="price-box">
                                <asp:Label ID="lblOldPrice_FullStack" runat="server" CssClass="old-price" Text="$0.00"></asp:Label>
                                <asp:Label ID="lblNewPrice_FullStack" runat="server" CssClass="new-price" Text="$0.00"></asp:Label>
                            </div>
                            <a href="Checkout.aspx?course=Full-Stack Web Mastery" class="btn-enroll">Buy Now 🛒</a>
                        </div>
                    </div>
                </div>

                <div class="course-card">
                    <div class="badge" style="background:#28a745;">🚀 Trending</div>
                    <div class="c-img">🎮</div>
                    <div class="c-content">
                        <h3 class="c-title">Unity 2D Side-Scroller Pro</h3>
                        <p class="c-desc">Learn game physics, animations, C# scripting, and level design by building a complete 2D game. Perfect for beginners who want to publish their first game.</p>
                        <div class="c-footer">
                            <div class="price-box">
                                <asp:Label ID="lblOldPrice_Unity" runat="server" CssClass="old-price" Text="$0.00"></asp:Label>
                                <asp:Label ID="lblNewPrice_Unity" runat="server" CssClass="new-price" Text="$0.00"></asp:Label>
                            </div>
                            <a href="Checkout.aspx?course=Unity 2D Side-Scroller Pro" class="btn-enroll">Buy Now 🛒</a>
                        </div>
                    </div>
                </div>

                <div class="course-card">
                    <div class="badge" style="background:#ffc107; color:#212529;">⭐ 4.9 Rating</div>
                    <div class="c-img">🛡️</div>
                    <div class="c-content">
                        <h3 class="c-title">Ethical Hacking 101</h3>
                        <p class="c-desc">Master the fundamentals of cybersecurity. Learn how to scan networks, find vulnerabilities, and secure systems against real-world cyber attacks effectively.</p>
                        <div class="c-footer">
                            <div class="price-box">
                                <asp:Label ID="lblOldPrice_Hacking" runat="server" CssClass="old-price" Text="$0.00"></asp:Label>
                                <asp:Label ID="lblNewPrice_Hacking" runat="server" CssClass="new-price" Text="$0.00"></asp:Label>
                            </div>
                            <a href="Checkout.aspx?course=Ethical Hacking 101" class="btn-enroll">Buy Now 🛒</a>
                        </div>
                    </div>
                </div>

            </div>
            <div style="text-align: center; margin-top: 40px;">
                <a href="Courses.aspx" style="color:#007bff; font-size:1.1em; font-weight:bold; text-decoration:underline;">View All Courses ➔</a>
            </div>
        </div>

        <div class="features">
            <h2 class="section-title">Why Choose <span>PixelPath?</span></h2>
            <div class="features-grid">
                <div class="feature-card">
                    <div class="feature-icon">👨‍🏫</div>
                    <h3>Expert Instructors</h3>
                    <p>Learn directly from industry professionals with years of real-world software engineering and game development experience.</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">⚙️</div>
                    <h3>Real-World Projects</h3>
                    <p>Don't just watch videos. Build actual cafe systems, full-stack websites, and mobile applications to build your portfolio.</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">🏆</div>
                    <h3>Recognized Certificates</h3>
                    <p>Earn certificates upon completion to showcase your skills to future employers and stand out in the tech industry.</p>
                </div>
            </div>
        </div>

        <div class="reviews">
            <h2 class="section-title">Student <span>Success Stories</span></h2>
            <div class="reviews-grid">
                
                <asp:Repeater ID="rptReviews" runat="server">
                    <ItemTemplate>
                        <div class="review-card">
                            <div class="stars"><%# GetStars(Convert.ToInt32(Eval("Rating"))) %></div>
                            <p class="r-text" style='<%# Eval("Status").ToString() == "TextHidden" ? "color:#6c757d; font-style:italic;" : "" %>'>
                                <%# Eval("Status").ToString() == "TextHidden" ? "⚠️ [This comment was hidden by Admin due to guidelines violation]" : Eval("Comment") %>
                            </p>
                            <div class="r-author"><%# Eval("UserEmail").ToString().Split('@')[0] %></div>
                            <div class="r-role">Student - <%# Eval("CourseName") %></div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>

            </div>
        </div>

        <div class="footer">
            <div class="footer-content">
                <div class="footer-col">
                    <div class="logo" style="font-size:1.8em; font-weight:bold; color:white; margin-bottom:15px;">PixelPath <span style="color:#007bff;">Academy</span></div>
                    <p>Empowering the next generation of developers and creators through high-quality, project-based tech education.</p>
                </div>
                <div class="footer-col">
                    <h3>Quick Links</h3>
                    <a href="Courses.aspx">➔ Browse Courses</a>
                    <a href="Login.aspx">➔ Student Portal</a>
                    <a href="Register.aspx">➔ Become a Member</a>
                </div>
                <div class="footer-col">
                    <h3>Contact Us</h3>
                    <div class="contact-info">📞 +60 11-3732-2676</div>
                    <div class="contact-info">✉️ support@pixelpath.edu</div>
                    <div class="contact-info">📍 Kuala Lumpur, Malaysia</div>
                </div>
            </div>
            <div class="copyright">
                &copy; <%= DateTime.Now.Year %> PixelPath Academy. All Rights Reserved.<br>
                <span style="color:#007bff; font-weight:bold;">Designed & Developed by ABDULRAHMAN ALMIRABI.</span>
            </div>
        </div>

    </form>

    <script>
        function closePromo() {
            document.getElementById('promoBanner').style.display = 'none';
            document.getElementById('mainNavbar').style.top = '0';
        }
    </script>
</body>
</html>