using System;
using System.Data;
using System.Data.SqlClient;

namespace PixelPath_Academy
{
    public partial class ManageVisitors : System.Web.UI.Page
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
                LoadStats();
                BindVisitorsGrid();
            }
        }

        private void LoadStats()
        {
            using (SqlConnection conn = new SqlConnection(connString))
            {
                conn.Open();

                // حساب إجمالي الزيارات
                SqlCommand cmdTotal = new SqlCommand("SELECT COUNT(*) FROM SiteVisitors", conn);
                lblTotalViews.Text = cmdTotal.ExecuteScalar().ToString();

                // حساب زيارات اليوم فقط
                SqlCommand cmdToday = new SqlCommand("SELECT COUNT(*) FROM SiteVisitors WHERE CAST(VisitDate AS DATE) = CAST(GETDATE() AS DATE)", conn);
                lblTodayViews.Text = cmdToday.ExecuteScalar().ToString();

                conn.Close();
            }
        }

        private void BindVisitorsGrid()
        {
            using (SqlConnection conn = new SqlConnection(connString))
            {
                // عرض أحدث 50 زيارة عشان ما تثقل الصفحة
                string query = "SELECT TOP 50 * FROM SiteVisitors ORDER BY VisitDate DESC";
                using (SqlDataAdapter sda = new SqlDataAdapter(query, conn))
                {
                    DataTable dt = new DataTable();
                    sda.Fill(dt);
                    GridVisitors.DataSource = dt;
                    GridVisitors.DataBind();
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