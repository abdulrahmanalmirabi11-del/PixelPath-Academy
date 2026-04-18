using System;
using System.Data.SqlClient;

namespace PixelPath_Academy
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserEmail"] != null)
            {
                string role = Session["UserRole"] != null ? Session["UserRole"].ToString().ToLower() : "member";

                if (role == "admin")
                    Response.Redirect("Dashboard.aspx");
                else if (role == "instructor")
                    Response.Redirect("InstructorTasks.aspx");
                else
                    Response.Redirect("MyCourses.aspx");
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string connString = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\PixelPathDB.mdf;Integrated Security=True";

            try
            {
                using (SqlConnection conn = new SqlConnection(connString))
                {
                    string query = "SELECT FullName, Role FROM Users WHERE Email=@Email AND Password=@Password";

                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                        cmd.Parameters.AddWithValue("@Password", txtPassword.Text);

                        conn.Open();
                        SqlDataReader reader = cmd.ExecuteReader();

                        if (reader.Read())
                        {
                            Session["UserName"] = reader["FullName"].ToString();
                            Session["UserEmail"] = txtEmail.Text.Trim();
                            string userRole = reader["Role"].ToString().ToLower();
                            Session["UserRole"] = userRole;

                            reader.Close();

                            // --- كود تتبع الزوار (الذكي 🧠) ---
                            // نسجل دخول "الطلاب فقط"، ونتجاهل الآدمن والمدرس تماماً!
                            if (userRole == "member")
                            {
                                string userIP = Request.UserHostAddress;
                                if (userIP == "::1" || userIP == "127.0.0.1") userIP = "Local User";

                                string trackQuery = "INSERT INTO SiteVisitors (IPAddress, PageVisited, VisitDate) VALUES (@IP, @Page, GETDATE())";
                                using (SqlCommand trackCmd = new SqlCommand(trackQuery, conn))
                                {
                                    trackCmd.Parameters.AddWithValue("@IP", userIP);
                                    trackCmd.Parameters.AddWithValue("@Page", "Student Login: " + txtEmail.Text.Trim());
                                    trackCmd.ExecuteNonQuery();
                                }
                            }
                            // ---------------------------------------------

                            if (userRole == "admin")
                            {
                                Response.Redirect("Dashboard.aspx");
                            }
                            else if (userRole == "instructor")
                            {
                                Response.Redirect("InstructorTasks.aspx");
                            }
                            else
                            {
                                Response.Redirect("MyCourses.aspx");
                            }
                        }
                        else
                        {
                            lblMessage.Text = "Invalid Email or Password!";
                            lblMessage.ForeColor = System.Drawing.Color.Red;
                        }
                        conn.Close();
                    }
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error: " + ex.Message;
                lblMessage.ForeColor = System.Drawing.Color.Red;
            }
        }
    }
}