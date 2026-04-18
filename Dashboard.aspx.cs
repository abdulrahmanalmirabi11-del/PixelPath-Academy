using System;
using System.Data;
using System.Data.SqlClient;

namespace PixelPath_Academy
{
    public partial class Dashboard : System.Web.UI.Page
    {
        string connString = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\PixelPathDB.mdf;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            // طرد من لم يسجل الدخول أصلاً
            if (Session["UserEmail"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                // كتابة اسم المستخدم
                lblName.Text = Session["UserName"] != null ? Session["UserName"].ToString() : "User";

                string role = Session["UserRole"] != null ? Session["UserRole"].ToString().ToLower() : "";
                string email = Session["UserEmail"].ToString();

                // التحقق الذكي وإظهار اللوحة المناسبة
                if (role == "admin")
                {
                    pnlAdmin.Visible = true;
                    LoadAdminData();
                }
                else
                {
                    pnlMember.Visible = true;
                    LoadMemberData(email);
                }
            }
        }

        // دالة عرض بيانات الآدمن والتحديث اللحظي للأرقام
        private void LoadAdminData()
        {
            using (SqlConnection conn = new SqlConnection(connString))
            {
                conn.Open();

                // 1. حساب إجمالي الطلاب فقط (يستثني الآدمن)
                SqlCommand cmdUsers = new SqlCommand("SELECT COUNT(*) FROM Users WHERE Role='Member' OR Role='member'", conn);
                lblTotalUsers.Text = cmdUsers.ExecuteScalar().ToString();

                // 2. حساب عدد الكورسات
                SqlCommand cmdCourses = new SqlCommand("SELECT COUNT(*) FROM Courses", conn);
                lblTotalCourses.Text = cmdCourses.ExecuteScalar().ToString();

                // 3. حساب الطلبات المعلقة فقط (Pending)
                SqlCommand cmdEnroll = new SqlCommand("SELECT COUNT(*) FROM Enrollments WHERE Status='Pending'", conn);
                int pendingCount = Convert.ToInt32(cmdEnroll.ExecuteScalar());
                lblPending.Text = pendingCount.ToString();

                // تغيير لون الرقم إلى برتقالي إذا كان هناك طلبات معلقة
                if (pendingCount > 0)
                    lblPending.ForeColor = System.Drawing.Color.Orange;
                else
                    lblPending.ForeColor = System.Drawing.Color.White;

                // جلب جدول آخر الطلبات
                string query = "SELECT UserEmail, CourseName, CardName, Status FROM Enrollments ORDER BY EnrollDate DESC";
                using (SqlDataAdapter sda = new SqlDataAdapter(query, conn))
                {
                    DataTable dt = new DataTable();
                    sda.Fill(dt);
                    GridEnrollments.DataSource = dt;
                    GridEnrollments.DataBind();
                }
                conn.Close();
            }
        }

        // دالة عرض بيانات الطالب (الكورسات والرسائل الخاصة به فقط)
        private void LoadMemberData(string userEmail)
        {
            using (SqlConnection conn = new SqlConnection(connString))
            {
                // جلب دورات الطالب
                string queryCourses = "SELECT CourseName, EnrollDate, Status FROM Enrollments WHERE UserEmail=@Email ORDER BY EnrollDate DESC";
                using (SqlCommand cmd = new SqlCommand(queryCourses, conn))
                {
                    cmd.Parameters.AddWithValue("@Email", userEmail);
                    using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        sda.Fill(dt);
                        GridMyCourses.DataSource = dt;
                        GridMyCourses.DataBind();
                    }
                }

                // جلب رسائل الطالب الواردة من الإدارة
                string queryMessages = "SELECT Subject, Body, DateSent FROM Messages WHERE ReceiverEmail=@Email ORDER BY DateSent DESC";
                using (SqlCommand cmd = new SqlCommand(queryMessages, conn))
                {
                    cmd.Parameters.AddWithValue("@Email", userEmail);
                    using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        sda.Fill(dt);
                        GridMyMessages.DataSource = dt;
                        GridMyMessages.DataBind();
                    }
                }
            }
        }

        // زر إرسال الرسائل للطلاب (للآدمن)
        protected void btnSendMessage_Click(object sender, EventArgs e)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connString))
                {
                    string query = "INSERT INTO Messages (Sender, ReceiverEmail, Subject, Body) VALUES (@Sender, @Receiver, @Subj, @Body)";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@Sender", "Admin");
                        cmd.Parameters.AddWithValue("@Receiver", txtReceiver.Text.Trim());
                        cmd.Parameters.AddWithValue("@Subj", txtSubject.Text);
                        cmd.Parameters.AddWithValue("@Body", txtMessage.Text);

                        conn.Open();
                        cmd.ExecuteNonQuery();
                        conn.Close();
                    }
                }
                lblMsgStatus.Text = "Message sent successfully!";
                lblMsgStatus.ForeColor = System.Drawing.Color.MediumSpringGreen;
                txtReceiver.Text = ""; txtSubject.Text = ""; txtMessage.Text = "";
            }
            catch (Exception ex)
            {
                lblMsgStatus.Text = "Error: " + ex.Message;
                lblMsgStatus.ForeColor = System.Drawing.Color.Red;
            }
        }

        // زر تسجيل الخروج
        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Login.aspx");
        }
    }
}