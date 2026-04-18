using System;
using System.Data.SqlClient;
using System.Drawing;

namespace PixelPath_Academy
{
    public partial class Register : System.Web.UI.Page
    {
        string connString = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\PixelPathDB.mdf;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            // لا شيء عند تحميل الصفحة
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            string name = txtName.Text.Trim();
            string email = txtEmail.Text.Trim().ToLower(); // نوحد الإيميل لحروف صغيرة
            string password = txtPassword.Text; // في المشاريع المتقدمة نشفر الباسورد، لكن هنا بنحفظه كما هو

            using (SqlConnection conn = new SqlConnection(connString))
            {
                // 🚨 الخطوة 1: التحقق إذا كان الإيميل موجود مسبقاً في الداتابيس
                string checkQuery = "SELECT COUNT(*) FROM Users WHERE Email = @Email";
                using (SqlCommand checkCmd = new SqlCommand(checkQuery, conn))
                {
                    checkCmd.Parameters.AddWithValue("@Email", email);

                    conn.Open();
                    int existingUsers = Convert.ToInt32(checkCmd.ExecuteScalar());

                    if (existingUsers > 0)
                    {
                        // الإيميل موجود، نطلع له رسالة خطأ ونوقف عملية التسجيل
                        lblMessage.Text = "❌ This email is already registered!";
                        lblMessage.ForeColor = Color.Red;
                        conn.Close();
                        return;
                    }
                }

                // ✅ الخطوة 2: إذا الإيميل غير موجود، ندخل البيانات الجديدة
                // 🛠️ التعديل هنا: غيرنا Name إلى FullName عشان يطابق الداتابيس
                string insertQuery = "INSERT INTO Users (FullName, Email, Password, Role) VALUES (@Name, @Email, @Password, 'member')";
                using (SqlCommand insertCmd = new SqlCommand(insertQuery, conn))
                {
                    insertCmd.Parameters.AddWithValue("@Name", name);
                    insertCmd.Parameters.AddWithValue("@Email", email);
                    insertCmd.Parameters.AddWithValue("@Password", password);

                    insertCmd.ExecuteNonQuery();
                    conn.Close();
                }
            }

            // إعطاء المستخدم رسالة نجاح
            lblMessage.Text = "✅ Registration Successful! Redirecting...";
            lblMessage.ForeColor = Color.MediumSpringGreen;

            // كود جافاسكربت بسيط ينقله لصفحة اللوجن بعد ثانيتين
            ClientScript.RegisterStartupScript(this.GetType(), "Redirect", "setTimeout(function(){ window.location.href = 'Login.aspx'; }, 2000);", true);
        }
    }
}