using System;
using System.Data.SqlClient;
using System.Drawing;

namespace PixelPath_Academy
{
    public partial class InstructorProfile : System.Web.UI.Page
    {
        string connString = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\PixelPathDB.mdf;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            // حماية الصفحة
            if (Session["UserRole"] == null || Session["UserRole"].ToString().ToLower() != "instructor")
            {
                Response.Redirect("Login.aspx");
            }

            if (!IsPostBack)
            {
                LoadProfileData();
            }
        }

        // 🚀 دالة سحب بيانات الدكتور لعرضها
        private void LoadProfileData()
        {
            string email = Session["UserEmail"].ToString();

            using (SqlConnection conn = new SqlConnection(connString))
            {
                string query = "SELECT FullName FROM Users WHERE Email = @Email";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Email", email);
                    conn.Open();
                    object result = cmd.ExecuteScalar();
                    if (result != null)
                    {
                        txtName.Text = result.ToString();
                        txtEmail.Text = email; // الإيميل من الجلسة
                    }
                    conn.Close();
                }
            }
        }

        // 🚀 دالة تغيير الرقم السري
        protected void btnUpdatePassword_Click(object sender, EventArgs e)
        {
            string email = Session["UserEmail"].ToString();
            string oldPass = txtOldPassword.Text;
            string newPass = txtNewPassword.Text;
            string confirmPass = txtConfirmPassword.Text;

            // 1. التحقق من الحقول الفارغة
            if (string.IsNullOrEmpty(oldPass) || string.IsNullOrEmpty(newPass) || string.IsNullOrEmpty(confirmPass))
            {
                lblMessage.Text = "Please fill in all password fields.";
                lblMessage.ForeColor = Color.Red;
                return;
            }

            // 2. التحقق من تطابق الباسوورد الجديد
            if (newPass != confirmPass)
            {
                lblMessage.Text = "New password and confirmation do not match!";
                lblMessage.ForeColor = Color.Red;
                return;
            }

            using (SqlConnection conn = new SqlConnection(connString))
            {
                conn.Open();

                // 3. التحقق من صحة الباسوورد القديم
                string checkQuery = "SELECT COUNT(*) FROM Users WHERE Email = @Email AND Password = @OldPassword";
                using (SqlCommand checkCmd = new SqlCommand(checkQuery, conn))
                {
                    checkCmd.Parameters.AddWithValue("@Email", email);
                    checkCmd.Parameters.AddWithValue("@OldPassword", oldPass);
                    int userExists = Convert.ToInt32(checkCmd.ExecuteScalar());

                    if (userExists == 0)
                    {
                        lblMessage.Text = "Incorrect current password. Please try again.";
                        lblMessage.ForeColor = Color.Red;
                        conn.Close();
                        return;
                    }
                }

                // 4. تحديث الباسوورد في الداتابيس
                string updateQuery = "UPDATE Users SET Password = @NewPassword WHERE Email = @Email";
                using (SqlCommand updateCmd = new SqlCommand(updateQuery, conn))
                {
                    updateCmd.Parameters.AddWithValue("@NewPassword", newPass);
                    updateCmd.Parameters.AddWithValue("@Email", email);
                    updateCmd.ExecuteNonQuery();
                }

                conn.Close();
            }

            // رسالة النجاح وتفريغ الحقول
            lblMessage.Text = "Your password has been successfully updated! 🔒";
            lblMessage.ForeColor = Color.MediumSpringGreen;
            txtOldPassword.Text = "";
            txtNewPassword.Text = "";
            txtConfirmPassword.Text = "";
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Login.aspx");
        }
    }
}