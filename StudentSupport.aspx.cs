using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace PixelPath_Academy
{
    public partial class StudentSupport : System.Web.UI.Page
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
                LoadInstructors();
                LoadTicketHistory();
            }
        }

        private void LoadInstructors()
        {
            using (SqlConnection conn = new SqlConnection(connString))
            {
                string query = "SELECT FullName, Email FROM Users WHERE Role = 'instructor'";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    try
                    {
                        conn.Open();
                        SqlDataReader reader = cmd.ExecuteReader();
                        while (reader.Read())
                        {
                            string instName = reader["FullName"].ToString();
                            string instEmail = reader["Email"].ToString();
                            ddlRecipient.Items.Add(new ListItem("👨‍🏫 Instructor: " + instName, instEmail));
                        }
                    }
                    catch { }
                }
            }
        }

        protected void btnSend_Click(object sender, EventArgs e)
        {
            string recipientValue = ddlRecipient.SelectedValue;
            string subject = txtSubject.Text.Trim();
            string message = txtMessageContent.Text.Trim();
            string userEmail = Session["UserEmail"].ToString();
            string userRole = Session["UserRole"].ToString();

            if (string.IsNullOrEmpty(subject) || string.IsNullOrEmpty(message))
            {
                lblMessage.Text = "Please fill in all fields.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
                return;
            }

            using (SqlConnection conn = new SqlConnection(connString))
            {
                conn.Open();
                if (recipientValue == "Admin")
                {
                    string query = "INSERT INTO SupportTickets (SenderEmail, Role, Subject, MessageContent, Status, SentDate) VALUES (@Email, @Role, @Subj, @Msg, 'Pending', GETDATE())";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@Email", userEmail);
                        cmd.Parameters.AddWithValue("@Role", userRole);
                        cmd.Parameters.AddWithValue("@Subj", subject);
                        cmd.Parameters.AddWithValue("@Msg", message);
                        cmd.ExecuteNonQuery();
                    }
                    lblMessage.Text = "Your Technical Support ticket has been sent to the Admin! 🛠️";
                }
                else
                {
                    string query = "INSERT INTO Messages (Sender, ReceiverEmail, Subject, Body, IsRead, DateSent) VALUES (@Sender, @Receiver, @Subj, @Body, 0, GETDATE())";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@Sender", userEmail);
                        cmd.Parameters.AddWithValue("@Receiver", recipientValue);
                        cmd.Parameters.AddWithValue("@Subj", subject);
                        cmd.Parameters.AddWithValue("@Body", message);
                        cmd.ExecuteNonQuery();
                    }
                    lblMessage.Text = "Your message has been sent to the Instructor! Check your Inbox for replies. 📩";
                }
                conn.Close();
            }

            lblMessage.ForeColor = System.Drawing.Color.MediumSpringGreen;
            txtSubject.Text = "";
            txtMessageContent.Text = "";
            LoadTicketHistory();
        }

        private void LoadTicketHistory()
        {
            string userEmail = Session["UserEmail"].ToString();
            using (SqlConnection conn = new SqlConnection(connString))
            {
                string query = "SELECT * FROM SupportTickets WHERE SenderEmail = @Email ORDER BY SentDate DESC";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Email", userEmail);
                    SqlDataAdapter sda = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    sda.Fill(dt);

                    if (dt.Rows.Count > 0)
                    {
                        rptTicketHistory.DataSource = dt;
                        rptTicketHistory.DataBind();
                        lblNoTickets.Visible = false;
                    }
                    else
                    {
                        rptTicketHistory.DataSource = null;
                        rptTicketHistory.DataBind();
                        lblNoTickets.Visible = true;
                    }
                }
            }
        }

        // 🚀 دالة رد الطالب على التذاكر
        protected void rptTicketHistory_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "ReplyTicket")
            {
                TextBox txtReply = (TextBox)e.Item.FindControl("txtStudentReply");
                string replyText = txtReply.Text.Trim();
                if (string.IsNullOrEmpty(replyText)) return;

                int ticketId = Convert.ToInt32(e.CommandArgument);

                using (SqlConnection conn = new SqlConnection(connString))
                {
                    string query = "UPDATE SupportTickets SET Status = 'Pending', MessageContent = MessageContent + CHAR(13) + CHAR(10) + CHAR(13) + CHAR(10) + N'🔵 STUDENT REPLY: ' + @Reply WHERE Id = @Id";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@Reply", replyText);
                        cmd.Parameters.AddWithValue("@Id", ticketId);
                        conn.Open(); cmd.ExecuteNonQuery(); conn.Close();
                    }
                }

                lblMessage.Text = "Your reply has been sent! The ticket is reopened. 🚀";
                lblMessage.ForeColor = System.Drawing.Color.MediumSpringGreen;
                LoadTicketHistory();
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