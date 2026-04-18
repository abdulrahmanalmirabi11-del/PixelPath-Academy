using System;
using System.Data;
using System.Data.SqlClient;

namespace PixelPath_Academy
{
    public partial class StudentReview : System.Web.UI.Page
    {
        string connString = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\PixelPathDB.mdf;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserEmail"] == null) Response.Redirect("Login.aspx");

            if (!IsPostBack)
            {
                LoadApprovedCourses();
            }
        }

        private void LoadApprovedCourses()
        {
            string userEmail = Session["UserEmail"].ToString();
            using (SqlConnection conn = new SqlConnection(connString))
            {
                string query = "SELECT DISTINCT CourseName FROM Enrollments WHERE UserEmail = @Email AND Status = 'Approved'";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Email", userEmail);
                    conn.Open();
                    SqlDataReader reader = cmd.ExecuteReader();

                    if (reader.HasRows)
                    {
                        ddlCourses.DataSource = reader;
                        ddlCourses.DataTextField = "CourseName";
                        ddlCourses.DataValueField = "CourseName";
                        ddlCourses.DataBind();
                    }
                    else
                    {
                        ddlCourses.Items.Add(new System.Web.UI.WebControls.ListItem("No approved courses yet", ""));
                        btnSubmitReview.Enabled = false;
                    }
                    conn.Close();
                }
            }
        }

        protected void btnSubmitReview_Click(object sender, EventArgs e)
        {
            string course = ddlCourses.SelectedValue;
            if (string.IsNullOrEmpty(course)) return;

            string email = Session["UserEmail"].ToString();
            int rating = Convert.ToInt32(ddlRating.SelectedValue);
            string comment = txtComment.Text.Trim();

            using (SqlConnection conn = new SqlConnection(connString))
            {
                string query = "INSERT INTO Reviews (CourseName, UserEmail, Rating, Comment, Status) VALUES (@Course, @Email, @Rating, @Comment, 'Pending')";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Course", course);
                    cmd.Parameters.AddWithValue("@Email", email);
                    cmd.Parameters.AddWithValue("@Rating", rating);
                    cmd.Parameters.AddWithValue("@Comment", comment);
                    conn.Open();
                    cmd.ExecuteNonQuery();
                    conn.Close();
                }
            }

            txtComment.Text = "";
            lblMsg.Text = "Review submitted! It will appear after Admin approval.";
            lblMsg.ForeColor = System.Drawing.Color.MediumSpringGreen;
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Login.aspx");
        }
    }
}