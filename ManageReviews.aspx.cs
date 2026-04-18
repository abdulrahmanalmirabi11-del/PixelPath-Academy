using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace PixelPath_Academy
{
    public partial class ManageReviews : System.Web.UI.Page
    {
        string connString = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\PixelPathDB.mdf;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserRole"] == null || Session["UserRole"].ToString().ToLower() != "admin")
            {
                Response.Redirect("Login.aspx");
            }

            if (!IsPostBack)
            {
                LoadReviewsData();
            }
        }

        private void LoadReviewsData()
        {
            using (SqlConnection conn = new SqlConnection(connString))
            {
                string query = "SELECT * FROM Reviews ORDER BY Id DESC";
                using (SqlDataAdapter sda = new SqlDataAdapter(query, conn))
                {
                    DataTable dt = new DataTable();
                    sda.Fill(dt);
                    GridReviews.DataSource = dt;
                    GridReviews.DataBind();
                }
            }
        }

        protected void GridReviews_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            string newStatus = "";
            string successMsg = "";

            if (e.CommandName == "PublishReview")
            {
                newStatus = "Approved";
                successMsg = "Review has been PUBLISHED successfully! 🌐";
            }
            else if (e.CommandName == "HideReview")
            {
                newStatus = "TextHidden";
                successMsg = "Comment HIDDEN from public view, but rating remains! 🙈";
            }

            if (!string.IsNullOrEmpty(newStatus))
            {
                int reviewId = Convert.ToInt32(e.CommandArgument);

                using (SqlConnection conn = new SqlConnection(connString))
                {
                    string query = "UPDATE Reviews SET Status = @Status WHERE Id = @Id";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@Status", newStatus);
                        cmd.Parameters.AddWithValue("@Id", reviewId);

                        conn.Open();
                        cmd.ExecuteNonQuery();
                        conn.Close();
                    }
                }

                lblMessage.Text = successMsg;
                lblMessage.ForeColor = System.Drawing.Color.MediumSpringGreen;
                LoadReviewsData();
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