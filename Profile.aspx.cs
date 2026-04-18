using System;
using System.Data.SqlClient;

namespace PixelPath_Academy
{
    public partial class Profile : System.Web.UI.Page
    {
        string connString = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\PixelPathDB.mdf;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            // الحماية: لازم يكون المستخدم مسجل دخول
            if (Session["UserEmail"] == null)
            {
                Response.Redirect("Login.aspx");
            }

            if (!IsPostBack)
            {
                LoadUserData();
            }
        }

        private void LoadUserData()
        {
            string userEmail = Session["UserEmail"].ToString();

            using (SqlConnection conn = new SqlConnection(connString))
            {
                string query = "SELECT FullName, CreatedAt FROM Users WHERE Email = @Email";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Email", userEmail);
                    conn.Open();
                    SqlDataReader reader = cmd.ExecuteReader();

                    if (reader.Read())
                    {
                        lblFullName.Text = reader["FullName"].ToString();
                        lblEmail.Text = userEmail;

                        // تنسيق التاريخ عشان يطلع بشكل مرتب (مثال: 05 Mar 2026)
                        if (reader["CreatedAt"] != DBNull.Value)
                        {
                            DateTime joinDate = Convert.ToDateTime(reader["CreatedAt"]);
                            lblJoinDate.Text = joinDate.ToString("dd MMM yyyy");
                        }
                    }
                    conn.Close();
                }
            }
        }

        protected void btnUpdatePassword_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtNewPass.Text) || string.IsNullOrWhiteSpace(txtConfirmPass.Text))
            {
                lblMessage.Text = "Please fill in both password fields.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
                return;
            }

            if (txtNewPass.Text != txtConfirmPass.Text)
            {
                lblMessage.Text = "Passwords do not match! Please try again.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
                return;
            }

            string userEmail = Session["UserEmail"].ToString();

            using (SqlConnection conn = new SqlConnection(connString))
            {
                string query = "UPDATE Users SET Password = @Password WHERE Email = @Email";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Password", txtNewPass.Text);
                    cmd.Parameters.AddWithValue("@Email", userEmail);

                    conn.Open();
                    cmd.ExecuteNonQuery();
                    conn.Close();
                }
            }

            lblMessage.Text = "Password updated successfully! ✅";
            lblMessage.ForeColor = System.Drawing.Color.MediumSpringGreen;

            // تفريغ الحقول بعد التحديث
            txtNewPass.Text = "";
            txtConfirmPass.Text = "";
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Login.aspx");
        }
    }
}