using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace PixelPath_Academy
{
    public partial class Default : System.Web.UI.Page
    {
        string connString = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\PixelPathDB.mdf;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserEmail"] != null)
            {
                phLoggedOut.Visible = false;
                phLoggedIn.Visible = true;

                string role = Session["UserRole"] != null ? Session["UserRole"].ToString().ToLower() : "member";
                if (role == "admin") linkDashboard.NavigateUrl = "Dashboard.aspx";
                else if (role == "instructor") linkDashboard.NavigateUrl = "InstructorTasks.aspx";
                else linkDashboard.NavigateUrl = "MyCourses.aspx";
            }
            else
            {
                phLoggedOut.Visible = true;
                phLoggedIn.Visible = false;
            }

            if (!IsPostBack)
            {
                LoadRealStatistics();
                LoadRealCoursePrices();
                LoadRealReviews();
            }
        }

        private void LoadRealStatistics()
        {
            using (SqlConnection conn = new SqlConnection(connString))
            {
                conn.Open();

                using (SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM Users WHERE Role='member'", conn))
                {
                    int students = Convert.ToInt32(cmd.ExecuteScalar());
                    lblStudentsCount.Text = students.ToString() + "+";
                }

                using (SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM Courses", conn))
                {
                    int courses = Convert.ToInt32(cmd.ExecuteScalar());
                    lblCoursesCount.Text = courses.ToString();
                }

                using (SqlCommand cmd = new SqlCommand("SELECT AVG(CAST(Rating AS FLOAT)) FROM Reviews", conn))
                {
                    object result = cmd.ExecuteScalar();
                    if (result != DBNull.Value)
                    {
                        double avg = Convert.ToDouble(result);
                        lblAvgRating.Text = avg.ToString("0.0") + "/5";
                    }
                    else { lblAvgRating.Text = "5.0/5"; }
                }

                using (SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM Enrollments", conn))
                {
                    int enrollments = Convert.ToInt32(cmd.ExecuteScalar());
                    lblEnrollmentsCount.Text = enrollments.ToString();
                }
                conn.Close();
            }
        }

        private void LoadRealCoursePrices()
        {
            using (SqlConnection conn = new SqlConnection(connString))
            {
                string query = "SELECT Title, Price FROM Courses WHERE Title IN ('Full-Stack Web Mastery', 'Unity 2D Side-Scroller Pro', 'Ethical Hacking 101')";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    conn.Open();
                    SqlDataReader reader = cmd.ExecuteReader();
                    while (reader.Read())
                    {
                        string title = reader["Title"].ToString();
                        decimal price = Convert.ToDecimal(reader["Price"]);

                        decimal oldPrice = price + 50m;

                        if (title == "Full-Stack Web Mastery")
                        {
                            lblOldPrice_FullStack.Text = "$" + oldPrice.ToString("0.00");
                            lblNewPrice_FullStack.Text = "$" + price.ToString("0.00");
                        }
                        else if (title == "Unity 2D Side-Scroller Pro")
                        {
                            lblOldPrice_Unity.Text = "$" + oldPrice.ToString("0.00");
                            lblNewPrice_Unity.Text = "$" + price.ToString("0.00");
                        }
                        else if (title == "Ethical Hacking 101")
                        {
                            lblOldPrice_Hacking.Text = "$" + oldPrice.ToString("0.00");
                            lblNewPrice_Hacking.Text = "$" + price.ToString("0.00");
                        }
                    }
                    conn.Close();
                }
            }
        }

        // --- دوال نظام التقييمات ---
        private void LoadRealReviews()
        {
            using (SqlConnection conn = new SqlConnection(connString))
            {
                string query = "SELECT TOP 3 UserEmail, CourseName, Rating, Comment, Status FROM Reviews WHERE Status IN ('Approved', 'TextHidden') ORDER BY Id DESC";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    SqlDataAdapter sda = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    sda.Fill(dt);

                    rptReviews.DataSource = dt;
                    rptReviews.DataBind();
                }
            }
        }

        protected string GetStars(int rating)
        {
            return new string('★', rating) + new string('☆', 5 - rating);
        }
    }
}