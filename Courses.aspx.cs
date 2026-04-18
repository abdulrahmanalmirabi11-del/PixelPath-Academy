using System;
using System.Data;
using System.Data.SqlClient;

namespace PixelPath_Academy
{
    public partial class Courses : System.Web.UI.Page
    {
        string connString = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\PixelPathDB.mdf;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            // --- الذكاء الاصطناعي للشريط العلوي (Navbar) ---
            if (Session["UserEmail"] != null)
            {
                phLoggedOut.Visible = false;
                phLoggedIn.Visible = true;

                string role = Session["UserRole"] != null ? Session["UserRole"].ToString().ToLower() : "member";
                if (role == "admin")
                {
                    linkDashboard.NavigateUrl = "Dashboard.aspx";
                }
                else if (role == "instructor")
                {
                    linkDashboard.NavigateUrl = "InstructorTasks.aspx"; // تم إضافة توجيه المدرس
                }
                else
                {
                    linkDashboard.NavigateUrl = "MyCourses.aspx"; // للطالب
                }
            }
            else
            {
                phLoggedOut.Visible = true;
                phLoggedIn.Visible = false;
            }
            // ------------------------------------------------

            if (!IsPostBack)
            {
                LoadAllCourses();

                // 👁️ استدعاء كاميرا المراقبة الذكية
                TrackVisitor();
            }
        }

        // --- 🧠 دالة التتبع الذكية (Analytics) ---
        private void TrackVisitor()
        {
            string role = Session["UserRole"] != null ? Session["UserRole"].ToString().ToLower() : "guest";

            // 1. فلترة: لا تسجل زيارات الآدمن والمدرسين عشان ما تخرب الإحصائيات
            if (role == "admin" || role == "instructor") return;

            // 2. تحديد هوية الزائر
            string userIdentifier = "Guest Visitor";
            if (Session["UserEmail"] != null)
            {
                userIdentifier = "Student: " + Session["UserEmail"].ToString();
            }

            // 3. جلب رقم الـ IP
            string userIP = Request.UserHostAddress;
            if (userIP == "::1" || userIP == "127.0.0.1") userIP = "Local User";

            // 4. الحفظ في قاعدة البيانات
            try
            {
                using (SqlConnection conn = new SqlConnection(connString))
                {
                    string trackQuery = "INSERT INTO SiteVisitors (IPAddress, PageVisited, VisitDate) VALUES (@IP, @Page, GETDATE())";
                    using (SqlCommand trackCmd = new SqlCommand(trackQuery, conn))
                    {
                        trackCmd.Parameters.AddWithValue("@IP", userIP);
                        trackCmd.Parameters.AddWithValue("@Page", "Browsing Courses Page (" + userIdentifier + ")");

                        conn.Open();
                        trackCmd.ExecuteNonQuery();
                        conn.Close();
                    }
                }
            }
            catch
            {
                // في حال حدوث خطأ بالاتصال، نتجاهله بصمت عشان ما يتعطل الموقع على الزائر
            }
        }
        // ---------------------------------------------

        private void LoadAllCourses()
        {
            using (SqlConnection conn = new SqlConnection(connString))
            {
                string query = "SELECT * FROM Courses ORDER BY Id DESC";
                using (SqlDataAdapter sda = new SqlDataAdapter(query, conn))
                {
                    DataTable dt = new DataTable();
                    sda.Fill(dt);

                    if (dt.Rows.Count > 0)
                    {
                        RepeaterCourses.DataSource = dt;
                        RepeaterCourses.DataBind();
                        lblNoCourses.Visible = false;
                    }
                    else
                    {
                        RepeaterCourses.DataSource = null;
                        RepeaterCourses.DataBind();
                        lblNoCourses.Visible = true;
                    }
                }
            }
        }
    }
}