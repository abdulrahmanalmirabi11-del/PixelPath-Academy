using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace PixelPath_Academy
{
    public partial class StudentInbox : System.Web.UI.Page
    {
        string connString = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\PixelPathDB.mdf;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserEmail"] == null)
            {
                Response.Redirect("Login.aspx");
            }

            if (!IsPostBack)
            {
                string userEmail = Session["UserEmail"].ToString();
                LoadMessages(userEmail);
                MarkMessagesAsRead(userEmail);
            }
        }

        private void LoadMessages(string userEmail)
        {
            using (SqlConnection conn = new SqlConnection(connString))
            {
                string query = @"
                    SELECT Id, Sender, ReceiverEmail, Subject, Body, DateSent,
                    CASE WHEN Sender = @Email THEN 'Sent' ELSE 'Received' END AS MsgType
                    FROM Messages 
                    WHERE ReceiverEmail = @Email OR Sender = @Email 
                    ORDER BY DateSent DESC";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Email", userEmail);
                    SqlDataAdapter sda = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();

                    try
                    {
                        sda.Fill(dt);
                        if (dt.Rows.Count > 0)
                        {
                            rptInbox.DataSource = dt;
                            rptInbox.DataBind();
                            lblNoMessages.Visible = false;
                        }
                        else
                        {
                            rptInbox.DataSource = null;
                            rptInbox.DataBind();
                            lblNoMessages.Visible = true;
                        }
                    }
                    catch { }
                }
            }
        }

        private void MarkMessagesAsRead(string userEmail)
        {
            using (SqlConnection conn = new SqlConnection(connString))
            {
                string query = "UPDATE Messages SET IsRead = 1 WHERE ReceiverEmail = @Email AND IsRead = 0";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Email", userEmail);
                    try { conn.Open(); cmd.ExecuteNonQuery(); conn.Close(); } catch { }
                }
            }
        }

        protected void rptInbox_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            // 🚀 ميزة الحذف
            if (e.CommandName == "DeleteMsg")
            {
                int messageId = Convert.ToInt32(e.CommandArgument);
                using (SqlConnection conn = new SqlConnection(connString))
                {
                    string query = "DELETE FROM Messages WHERE Id = @Id";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@Id", messageId);
                        conn.Open(); cmd.ExecuteNonQuery(); conn.Close();
                    }
                }
                lblSystemMsg.Text = "Message deleted successfully! 🗑️";
                LoadMessages(Session["UserEmail"].ToString());
            }

            // 🚀 ميزة الإرسال المدمج
            else if (e.CommandName == "SendReply")
            {
                TextBox txtReplyMessage = (TextBox)e.Item.FindControl("txtReplyMessage");
                HiddenField hdnOriginalSender = (HiddenField)e.Item.FindControl("hdnOriginalSender");
                HiddenField hdnOriginalSubject = (HiddenField)e.Item.FindControl("hdnOriginalSubject");

                string replyText = txtReplyMessage.Text.Trim();
                if (string.IsNullOrEmpty(replyText)) return;

                string studentEmail = Session["UserEmail"].ToString();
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

                    string query = "INSERT INTO Messages (Sender, ReceiverEmail, Subject, Body, IsRead, DateSent) VALUES (@Sender, @Receiver, @Subj, @Body, 0, GETDATE())";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@Sender", studentEmail);
                        cmd.Parameters.AddWithValue("@Receiver", originalSender);
                        cmd.Parameters.AddWithValue("@Subj", newSubject);
                        cmd.Parameters.AddWithValue("@Body", fullMessageBody);
                        cmd.ExecuteNonQuery();
                    }
                    conn.Close();
                }

                lblSystemMsg.Text = "Your reply to '" + originalSender + "' has been sent successfully! 🚀";
                LoadMessages(studentEmail);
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