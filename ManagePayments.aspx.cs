using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PixelPath_Academy
{
    public partial class ManagePayments : System.Web.UI.Page
    {
        // تأكد أن اسم السيرفر وطريقة الاتصال تطابق جهازك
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

        private void BindGrid()
        {
            using (SqlConnection conn = new SqlConnection(connString))
            {
                string query = "SELECT Id, UserEmail, CourseName, CardName, ReceiptPath, Status, EnrollDate FROM Enrollments ORDER BY CASE WHEN Status = 'Pending' THEN 1 ELSE 2 END, EnrollDate DESC";
                using (SqlDataAdapter sda = new SqlDataAdapter(query, conn))
                {
                    DataTable dt = new DataTable();
                    sda.Fill(dt);
                    GridPayments.DataSource = dt;
                    GridPayments.DataBind();
                }
            }
        }

        protected void GridPayments_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "ApproveStatus" || e.CommandName == "RejectStatus")
            {
                int enrollId = Convert.ToInt32(e.CommandArgument);
                string newStatus = (e.CommandName == "ApproveStatus") ? "Approved" : "Rejected";
                string studentEmail = "";
                string courseName = "";

                try
                {
                    using (SqlConnection conn = new SqlConnection(connString))
                    {
                        conn.Open();

                        // 1. جلب بيانات الطالب
                        string getInfo = "SELECT UserEmail, CourseName FROM Enrollments WHERE Id = @Id";
                        using (SqlCommand gCmd = new SqlCommand(getInfo, conn))
                        {
                            gCmd.Parameters.AddWithValue("@Id", enrollId);
                            using (SqlDataReader r = gCmd.ExecuteReader())
                            {
                                if (r.Read())
                                {
                                    studentEmail = r["UserEmail"].ToString();
                                    courseName = r["CourseName"].ToString();
                                }
                            }
                        }

                        // 2. تحديث الحالة في جدول Enrollments
                        string upQuery = "UPDATE Enrollments SET Status = @Status WHERE Id = @Id";
                        using (SqlCommand uCmd = new SqlCommand(upQuery, conn))
                        {
                            uCmd.Parameters.AddWithValue("@Status", newStatus);
                            uCmd.Parameters.AddWithValue("@Id", enrollId);
                            uCmd.ExecuteNonQuery();
                        }

                        // 3. تجهيز محتوى الرسالة
                        string msgSub = "";
                        string msgBody = "";

                        if (newStatus == "Approved")
                        {
                            msgSub = "🎉 Enrollment Approved!";
                            msgBody = "Congratulations! Your payment for <b>" + courseName + "</b> has been verified.<br/><br/>" +
                                      "📄 <a href='Invoice.aspx?id=" + enrollId + "' target='_blank' style='color:#00ffcc; font-weight:bold;'>Click here to View & Print your Official Invoice</a><br/><br/>" +
                                      "Happy learning!";
                        }
                        else
                        {
                            msgSub = "❌ Enrollment Update Needed";
                            msgBody = "Unfortunately, your enrollment for '" + courseName + "' was rejected. Reason: " + hdnRejectReason.Value;
                        }

                        // 4. إرسال الرسالة إلى جدول Messages
                        string insMsg = "INSERT INTO Messages (Sender, ReceiverEmail, Subject, Body, IsRead) VALUES ('System Admin', @Rec, @Sub, @Body, 0)";
                        using (SqlCommand mCmd = new SqlCommand(insMsg, conn))
                        {
                            mCmd.Parameters.AddWithValue("@Rec", studentEmail);
                            mCmd.Parameters.AddWithValue("@Sub", msgSub);
                            mCmd.Parameters.AddWithValue("@Body", msgBody);
                            mCmd.ExecuteNonQuery();
                        }

                        conn.Close();
                    }

                    lblMessage.Text = "Status updated to " + newStatus + " and message sent!";
                    lblMessage.ForeColor = System.Drawing.Color.MediumSpringGreen;
                    BindGrid();
                }
                catch (Exception ex)
                {
                    lblMessage.Text = "Error: " + ex.Message;
                    lblMessage.ForeColor = System.Drawing.Color.Red;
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