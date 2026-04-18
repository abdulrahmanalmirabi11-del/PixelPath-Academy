using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace PixelPath_Academy
{
    public partial class InstructorMessages : System.Web.UI.Page
    {
        string connString = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\PixelPathDB.mdf;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserRole"] == null || Session["UserRole"].ToString().ToLower() != "instructor")
                Response.Redirect("Login.aspx");

            if (!IsPostBack)
            {
                LoadMyStudents(); // 🚀 تحميل قائمة الطلاب التابعين للدكتور
                LoadInbox();
                LoadRightSidebarWidgets();
            }
        }

        // 🚀 الدالة السحرية: تجيب الإدارة + الطلاب المسجلين في كورساته بس
        private void LoadMyStudents()
        {
            string myEmail = Session["UserEmail"].ToString();
            using (SqlConnection conn = new SqlConnection(connString))
            {
                string query = @"SELECT DISTINCT u.FullName, u.Email 
                                 FROM Users u 
                                 INNER JOIN Enrollments e ON u.Email = e.UserEmail 
                                 INNER JOIN Courses c ON e.CourseName = c.Title 
                                 WHERE c.InstructorEmail = @InstEmail AND e.Status = 'Approved'";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@InstEmail", myEmail);
                    conn.Open();
                    SqlDataReader reader = cmd.ExecuteReader();

                    ddlReceiver.Items.Clear();
                    // الخيار الأول دائماً للإدارة
                    ddlReceiver.Items.Add(new ListItem("🛠️ System Admin", "System Admin"));

                    while (reader.Read())
                    {
                        string name = reader["FullName"].ToString();
                        string email = reader["Email"].ToString();
                        ddlReceiver.Items.Add(new ListItem($"🎓 Student: {name} ({email})", email));
                    }
                    conn.Close();
                }
            }
        }

        private void LoadRightSidebarWidgets()
        {
            string myEmail = Session["UserEmail"].ToString();
            string myName = Session["UserName"].ToString();
            using (SqlConnection conn = new SqlConnection(connString))
            {
                conn.Open();
                string queryClasses = "SELECT TOP 3 Topic, SessionDate FROM LiveClasses WHERE InstructorName = @Name AND SessionDate >= GETDATE() ORDER BY SessionDate ASC";
                using (SqlCommand cmd = new SqlCommand(queryClasses, conn))
                {
                    cmd.Parameters.AddWithValue("@Name", myName);
                    SqlDataAdapter sda = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    sda.Fill(dt);
                    if (dt.Rows.Count > 0) { rptUpcomingClasses.DataSource = dt; rptUpcomingClasses.DataBind(); lblNoClasses.Visible = false; }
                    else { lblNoClasses.Visible = true; }
                }

                string queryMsgs = "SELECT TOP 3 Sender, Subject FROM Messages WHERE ReceiverEmail = @Email ORDER BY DateSent DESC";
                using (SqlCommand cmd = new SqlCommand(queryMsgs, conn))
                {
                    cmd.Parameters.AddWithValue("@Email", myEmail);
                    SqlDataAdapter sda = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    sda.Fill(dt);
                    if (dt.Rows.Count > 0) { rptRecentMessages.DataSource = dt; rptRecentMessages.DataBind(); lblNoMessagesWidget.Visible = false; }
                    else { lblNoMessagesWidget.Visible = true; }
                }
                conn.Close();
            }
        }

        private void LoadInbox()
        {
            string myEmail = Session["UserEmail"].ToString();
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
                    cmd.Parameters.AddWithValue("@Email", myEmail);
                    SqlDataAdapter sda = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    sda.Fill(dt);
                    if (dt.Rows.Count > 0) { rptInbox.DataSource = dt; rptInbox.DataBind(); lblNoMessages.Visible = false; }
                    else { rptInbox.DataSource = null; rptInbox.DataBind(); lblNoMessages.Visible = true; }
                }
            }
        }

        protected void btnSend_Click(object sender, EventArgs e)
        {
            string senderEmail = Session["UserEmail"].ToString();
            string receiver = ddlReceiver.SelectedValue; // 🚀 أخذ الإيميل من القائمة
            string subject = txtSubject.Text.Trim();
            string message = txtMessage.Text.Trim();

            if (string.IsNullOrEmpty(receiver) || string.IsNullOrEmpty(subject) || string.IsNullOrEmpty(message)) return;

            using (SqlConnection conn = new SqlConnection(connString))
            {
                string query = "INSERT INTO Messages (Sender, ReceiverEmail, Subject, Body, IsRead, DateSent) VALUES (@Sender, @Receiver, @Subj, @Body, 0, GETDATE())";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Sender", senderEmail);
                    cmd.Parameters.AddWithValue("@Receiver", receiver);
                    cmd.Parameters.AddWithValue("@Subj", subject);
                    cmd.Parameters.AddWithValue("@Body", message);
                    conn.Open(); cmd.ExecuteNonQuery(); conn.Close();
                }
            }
            lblStatus.Text = "Message sent successfully!"; lblStatus.ForeColor = System.Drawing.Color.MediumSpringGreen;
            txtSubject.Text = ""; txtMessage.Text = "";
            LoadInbox(); LoadRightSidebarWidgets();
        }

        protected void rptInbox_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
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
                lblStatus.Text = "Message deleted successfully! 🗑️";
                lblStatus.ForeColor = System.Drawing.Color.MediumSpringGreen;
                LoadInbox();
            }
            else if (e.CommandName == "SendReply")
            {
                TextBox txtReplyMessage = (TextBox)e.Item.FindControl("txtReplyMessage");
                HiddenField hdnOriginalSender = (HiddenField)e.Item.FindControl("hdnOriginalSender");
                HiddenField hdnOriginalSubject = (HiddenField)e.Item.FindControl("hdnOriginalSubject");

                string replyText = txtReplyMessage.Text.Trim();
                if (string.IsNullOrEmpty(replyText)) return;

                string myEmail = Session["UserEmail"].ToString();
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
                        cmd.Parameters.AddWithValue("@Sender", myEmail);
                        cmd.Parameters.AddWithValue("@Receiver", originalSender);
                        cmd.Parameters.AddWithValue("@Subj", newSubject);
                        cmd.Parameters.AddWithValue("@Body", fullMessageBody);
                        cmd.ExecuteNonQuery();
                    }
                    conn.Close();
                }

                lblStatus.Text = "Your reply has been sent successfully! 🚀";
                lblStatus.ForeColor = System.Drawing.Color.MediumSpringGreen;
                LoadInbox();
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e) { Session.Clear(); Session.Abandon(); Response.Redirect("Login.aspx"); }
    }
}