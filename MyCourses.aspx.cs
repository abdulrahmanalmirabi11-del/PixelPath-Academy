using System;
using System.Data;
using System.Data.SqlClient;

namespace PixelPath_Academy
{
    public partial class MyCourses : System.Web.UI.Page
    {
        string connString = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\PixelPathDB.mdf;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserEmail"] == null)
            {
                Response.Redirect("Login.aspx");
            }

            string role = Session["UserRole"] != null ? Session["UserRole"].ToString().ToLower() : "member";
            string userEmail = Session["UserEmail"].ToString();

            // التحكم في القائمة الجانبية (Sidebar)
            if (role == "admin")
            {
                pnlAdminSidebar.Visible = true;
                pnlStudentSidebar.Visible = false;
            }
            else
            {
                pnlAdminSidebar.Visible = false;
                pnlStudentSidebar.Visible = true;

                // التعديل هنا: تشغيل عداد الرسايل "غير المقروءة" فقط
                CheckUnreadMessages(userEmail);
            }

            if (!IsPostBack)
            {
                LoadMyEnrollments(userEmail, role);
            }
        }

        // دالة قراءة وتفعيل عداد الرسايل الذكي
        private void CheckUnreadMessages(string email)
        {
            using (SqlConnection conn = new SqlConnection(connString))
            {
                // السطر اللي سألت عنه مكانه هنا: يعد فقط الرسائل التي IsRead فيها تساوي 0
                string query = "SELECT COUNT(*) FROM Messages WHERE ReceiverEmail = @Email AND IsRead = 0";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Email", email);
                    conn.Open();
                    int unreadCount = (int)cmd.ExecuteScalar();
                    conn.Close();

                    if (unreadCount > 0)
                    {
                        lblMsgBadge.Text = unreadCount.ToString();
                        lblMsgBadge.Visible = true;
                    }
                    else
                    {
                        lblMsgBadge.Visible = false; // يختفي العداد إذا كان الصفر
                    }
                }
            }
        }

        private void LoadMyEnrollments(string userEmail, string role)
        {
            using (SqlConnection conn = new SqlConnection(connString))
            {
                string query = "";

                if (role == "admin")
                {
                    query = "SELECT Title AS CourseName, 'Approved' AS Status, GETDATE() AS EnrollDate FROM Courses ORDER BY Id DESC";
                }
                else
                {
                    query = "SELECT CourseName, Status, EnrollDate FROM Enrollments WHERE UserEmail = @Email ORDER BY EnrollDate DESC";
                }

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    if (role != "admin")
                    {
                        cmd.Parameters.AddWithValue("@Email", userEmail);
                    }

                    SqlDataAdapter sda = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    sda.Fill(dt);

                    if (dt.Rows.Count > 0)
                    {
                        rptMyCourses.DataSource = dt;
                        rptMyCourses.DataBind();
                        lblNoCourses.Visible = false;
                    }
                    else
                    {
                        rptMyCourses.DataSource = null;
                        rptMyCourses.DataBind();
                        lblNoCourses.Visible = true;
                    }
                }
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Login.aspx");
        }
    }
}