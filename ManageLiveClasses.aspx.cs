using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace PixelPath_Academy
{
    public partial class ManageLiveClasses : System.Web.UI.Page
    {
        string connString = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\PixelPathDB.mdf;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserRole"] == null || Session["UserRole"].ToString().ToLower() != "admin")
            {
                Response.Redirect("Login.aspx");
            }

            if (!IsPostBack)
            {
                BindGrid();
            }
        }

        // سحب الجداول من الداتابيس لعرضها فقط للآدمن
        private void BindGrid()
        {
            using (SqlConnection conn = new SqlConnection(connString))
            {
                // ترتيب ذكي: الكلاسات الأحدث أو القادمة تظهر فوق
                string query = "SELECT * FROM LiveClasses ORDER BY SessionDate DESC";
                using (SqlDataAdapter sda = new SqlDataAdapter(query, conn))
                {
                    DataTable dt = new DataTable();
                    sda.Fill(dt);
                    GridLiveClasses.DataSource = dt;
                    GridLiveClasses.DataBind();
                }
            }
        }

        // 🌟 النظام السحري لإرسال الملاحظات للدكتور مباشرة 🌟
        protected void GridLiveClasses_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "SendNote")
            {
                int rowIndex = Convert.ToInt32(e.CommandArgument);
                GridViewRow row = GridLiveClasses.Rows[rowIndex];

                // سحب اسم الدكتور واسم الكورس من الـ DataKeys اللي مخفية بالجدول
                string instructorName = GridLiveClasses.DataKeys[rowIndex].Values["InstructorName"].ToString();
                string courseTopic = GridLiveClasses.DataKeys[rowIndex].Values["Topic"].ToString();

                // سحب النص اللي كتبه الآدمن
                TextBox txtFeedback = (TextBox)row.FindControl("txtFeedback");
                string messageBody = txtFeedback.Text.Trim();

                if (string.IsNullOrEmpty(messageBody))
                {
                    lblGlobalMessage.Text = "⚠️ Please write a note before sending!";
                    lblGlobalMessage.ForeColor = System.Drawing.Color.DarkOrange;
                    return;
                }

                using (SqlConnection conn = new SqlConnection(connString))
                {
                    // 1. نبحث عن إيميل هذا الدكتور في جدول Users عشان نرسل له
                    string emailQuery = "SELECT Email FROM Users WHERE FullName = @Name AND Role = 'instructor'";
                    string instructorEmail = "";

                    using (SqlCommand cmdEmail = new SqlCommand(emailQuery, conn))
                    {
                        cmdEmail.Parameters.AddWithValue("@Name", instructorName);
                        conn.Open();
                        object result = cmdEmail.ExecuteScalar();
                        if (result != null) instructorEmail = result.ToString();
                        conn.Close();
                    }

                    if (!string.IsNullOrEmpty(instructorEmail))
                    {
                        // 2. إدراج الملاحظة في جدول الرسائل مع تحديث الأعمدة (IsRead, DateSent)
                        string subject = "QA Alert: Regarding Live Class (" + courseTopic + ")";
                        string msgQuery = "INSERT INTO Messages (Sender, ReceiverEmail, Subject, Body, IsRead, DateSent) VALUES ('System Admin', @Receiver, @Subj, @Body, 0, GETDATE())";

                        using (SqlCommand cmdMsg = new SqlCommand(msgQuery, conn))
                        {
                            cmdMsg.Parameters.AddWithValue("@Receiver", instructorEmail);
                            cmdMsg.Parameters.AddWithValue("@Subj", subject);
                            cmdMsg.Parameters.AddWithValue("@Body", messageBody);

                            conn.Open();
                            cmdMsg.ExecuteNonQuery();
                            conn.Close();
                        }

                        txtFeedback.Text = ""; // تفريغ المربع بعد الإرسال
                        lblGlobalMessage.Text = "✅ Feedback sent successfully to " + instructorName + "!";
                        lblGlobalMessage.ForeColor = System.Drawing.Color.Green;
                    }
                    else
                    {
                        lblGlobalMessage.Text = "❌ Error: Could not find user account for Instructor '" + instructorName + "'.";
                        lblGlobalMessage.ForeColor = System.Drawing.Color.Red;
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