using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace PixelPath_Academy
{
    public partial class ManageSupport : System.Web.UI.Page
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
                LoadAdminMessages();
                BindTicketsGrid();
            }
            // تحديث الأرقام (Badges) في كل مرة تفتح الصفحة
            UpdateNotificationBadges();
        }

        // 🔔 دالة الإشعارات والأرقام التفاعلية
        private void UpdateNotificationBadges()
        {
            using (SqlConnection conn = new SqlConnection(connString))
            {
                conn.Open();

                // كم تذكرة تنتظر الرد؟
                SqlCommand cmdTickets = new SqlCommand("SELECT COUNT(*) FROM SupportTickets WHERE Status = 'Pending'", conn);
                int pendingTickets = Convert.ToInt32(cmdTickets.ExecuteScalar());

                // كم رسالة جديدة للآدمن؟
                SqlCommand cmdMsgs = new SqlCommand("SELECT COUNT(*) FROM Messages WHERE ReceiverEmail = 'System Admin' AND IsRead = 0", conn);
                int unreadMsgs = Convert.ToInt32(cmdMsgs.ExecuteScalar());

                conn.Close();

                // تحديث نصوص الأزرار (التبويبات) بالأرقام
                btnTabMessages.Text = unreadMsgs > 0 ? $"📩 Messages ({unreadMsgs})" : "📩 Messages";
                btnTabTickets.Text = pendingTickets > 0 ? $"🎧 Support Tickets ({pendingTickets})" : "🎧 Support Tickets";
            }
        }

        protected void btnTabMessages_Click(object sender, EventArgs e)
        {
            MultiViewSupport.ActiveViewIndex = 0;
            btnTabMessages.CssClass = "tab-btn active";
            btnTabTickets.CssClass = "tab-btn";
            LoadAdminMessages();
            UpdateNotificationBadges();
        }

        protected void btnTabTickets_Click(object sender, EventArgs e)
        {
            MultiViewSupport.ActiveViewIndex = 1;
            btnTabMessages.CssClass = "tab-btn";
            btnTabTickets.CssClass = "tab-btn active";
            BindTicketsGrid();
            UpdateNotificationBadges();
        }

        private void LoadAdminMessages()
        {
            using (SqlConnection conn = new SqlConnection(connString))
            {
                string query = "SELECT Id, Sender, ReceiverEmail, Subject, Body, DateSent, CASE WHEN Sender = 'System Admin' THEN 'Sent' ELSE 'Received' END AS MsgType FROM Messages WHERE ReceiverEmail = 'System Admin' OR Sender = 'System Admin' ORDER BY DateSent DESC";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    SqlDataAdapter sda = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    sda.Fill(dt);
                    rptAdminInbox.DataSource = dt.Rows.Count > 0 ? dt : null;
                    rptAdminInbox.DataBind();
                    lblNoMessages.Visible = dt.Rows.Count == 0;
                }
            }
        }

        protected void rptAdminInbox_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "SendReply")
            {
                TextBox txtReplyMessage = (TextBox)e.Item.FindControl("txtReplyMessage");
                HiddenField hdnOriginalSender = (HiddenField)e.Item.FindControl("hdnOriginalSender");
                HiddenField hdnOriginalSubject = (HiddenField)e.Item.FindControl("hdnOriginalSubject");

                string replyText = txtReplyMessage.Text.Trim();
                if (string.IsNullOrEmpty(replyText)) return;

                string originalSender = hdnOriginalSender.Value;
                string originalSubject = hdnOriginalSubject.Value;
                int messageId = Convert.ToInt32(e.CommandArgument);

                string newSubject = originalSubject.StartsWith("Re:") ? originalSubject : "Re: " + originalSubject;
                string originalBody = "";

                using (SqlConnection conn = new SqlConnection(connString))
                {
                    conn.Open();
                    using (SqlCommand getCmd = new SqlCommand("SELECT Body FROM Messages WHERE Id = @Id", conn))
                    {
                        getCmd.Parameters.AddWithValue("@Id", messageId);
                        originalBody = getCmd.ExecuteScalar()?.ToString() ?? "";
                    }

                    string fullMessageBody = replyText + "<br/><br/><hr style='border-top:1px dashed #203a43;'/><span style='color:#888; font-size:0.85em;'><b>--- Original Message ---</b><br/>" + originalBody + "</span>";

                    string query = "INSERT INTO Messages (Sender, ReceiverEmail, Subject, Body, IsRead, DateSent) VALUES ('System Admin', @Receiver, @Subj, @Body, 0, GETDATE())";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@Receiver", originalSender);
                        cmd.Parameters.AddWithValue("@Subj", newSubject);
                        cmd.Parameters.AddWithValue("@Body", fullMessageBody);
                        cmd.ExecuteNonQuery();
                    }

                    // تحديث حالة القراءة
                    new SqlCommand($"UPDATE Messages SET IsRead = 1 WHERE Id = {messageId}", conn).ExecuteNonQuery();
                    conn.Close();
                }

                lblSystemMsg.Text = "Response sent successfully to " + originalSender + "!";
                LoadAdminMessages();
                UpdateNotificationBadges();
            }
        }

        private void BindTicketsGrid()
        {
            using (SqlConnection conn = new SqlConnection(connString))
            {
                string query = "SELECT * FROM SupportTickets ORDER BY CASE WHEN Status = 'Pending' THEN 1 WHEN Status = 'Answered' THEN 2 ELSE 3 END, SentDate DESC";
                using (SqlDataAdapter sda = new SqlDataAdapter(query, conn))
                {
                    DataTable dt = new DataTable();
                    sda.Fill(dt);
                    GridTickets.DataSource = dt;
                    GridTickets.DataBind();
                }
            }
        }

        protected void GridTickets_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "MarkAnswered" || e.CommandName == "CloseTicket")
            {
                int ticketId = Convert.ToInt32(e.CommandArgument);
                string newStatus = e.CommandName == "MarkAnswered" ? "Answered" : "Closed";

                GridViewRow row = (GridViewRow)(((Button)e.CommandSource).NamingContainer);
                TextBox txtReply = (TextBox)row.FindControl("txtAdminReply");
                string adminReplyText = txtReply != null ? txtReply.Text : "";

                using (SqlConnection conn = new SqlConnection(connString))
                {
                    string query = "";

                    if (newStatus == "Answered" && !string.IsNullOrWhiteSpace(adminReplyText))
                    {
                        // 🛠️ حل مشكلة الـ ?? (وضعنا حرف N قبل النص عشان يدعم الإيموجي واللغات)
                        query = "UPDATE SupportTickets SET Status = 'Answered', MessageContent = MessageContent + CHAR(13) + CHAR(10) + CHAR(13) + CHAR(10) + N'🟢 ADMIN REPLY: ' + @Reply WHERE Id = @Id";
                    }
                    else
                    {
                        query = "UPDATE SupportTickets SET Status = @Status WHERE Id = @Id";
                    }

                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@Status", newStatus);
                        cmd.Parameters.AddWithValue("@Id", ticketId);

                        if (newStatus == "Answered" && !string.IsNullOrWhiteSpace(adminReplyText))
                        {
                            cmd.Parameters.AddWithValue("@Reply", adminReplyText);
                        }

                        conn.Open();
                        cmd.ExecuteNonQuery();
                        conn.Close();
                    }
                }

                lblSystemMsg.Text = "Support ticket updated successfully!";
                BindTicketsGrid();
                UpdateNotificationBadges();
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