using System;
using System.Data;
using System.Data.SqlClient;

namespace PixelPath_Academy
{
    public partial class StudentLiveClasses : System.Web.UI.Page
    {
        string connString = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\PixelPathDB.mdf;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserEmail"] == null) Response.Redirect("Login.aspx");

            if (!IsPostBack)
            {
                LoadLiveClasses();
            }
        }

        private void LoadLiveClasses()
        {
            string userEmail = Session["UserEmail"].ToString();
            using (SqlConnection conn = new SqlConnection(connString))
            {
                // 🚀 التعديل السحري هنا: أضفنا (l.SessionDate >= GETDATE()) 
                // عشان ما يعرض إلا الفصول اللي تاريخها اليوم أو في المستقبل!
                string query = @"
                    SELECT l.Topic, l.InstructorName, l.SessionDate, l.MeetingLink 
                    FROM LiveClasses l
                    INNER JOIN Enrollments e ON l.Topic = e.CourseName
                    WHERE e.UserEmail = @Email 
                      AND e.Status = 'Approved' 
                      AND l.SessionDate >= GETDATE()
                    ORDER BY l.SessionDate ASC";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Email", userEmail);
                    SqlDataAdapter sda = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    sda.Fill(dt);

                    // ربط البيانات بالجدول (لو مافي فصول، الجدول بيطلع رسالة الـ EmptyDataText اللي بالواجهة)
                    GridLiveClasses.DataSource = dt;
                    GridLiveClasses.DataBind();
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