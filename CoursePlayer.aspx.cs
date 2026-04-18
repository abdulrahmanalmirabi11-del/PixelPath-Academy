using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace PixelPath_Academy
{
    public partial class CoursePlayer : System.Web.UI.Page
    {
        string connString = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\PixelPathDB.mdf;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserEmail"] == null)
            {
                Response.Redirect("Login.aspx");
            }

            string role = Session["UserRole"] != null ? Session["UserRole"].ToString().ToLower() : "member";

            // التحكم بالقائمة الجانبية
            if (role == "admin")
            {
                pnlAdminSidebar.Visible = true;
                pnlStudentSidebar.Visible = false;
            }
            else
            {
                pnlAdminSidebar.Visible = false;
                pnlStudentSidebar.Visible = true;
            }

            if (!IsPostBack)
            {
                LoadApprovedCourses();
                LoadCourseData();
            }
        }

        private void LoadApprovedCourses()
        {
            string userEmail = Session["UserEmail"].ToString();
            string role = Session["UserRole"] != null ? Session["UserRole"].ToString().ToLower() : "member";

            using (SqlConnection conn = new SqlConnection(connString))
            {
                string query = "";

                if (role == "admin")
                {
                    query = "SELECT Title AS CourseName FROM Courses";
                }
                else
                {
                    query = "SELECT DISTINCT CourseName FROM Enrollments WHERE UserEmail = @Email AND Status = 'Approved'";
                }

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    if (role != "admin")
                    {
                        cmd.Parameters.AddWithValue("@Email", userEmail);
                    }

                    conn.Open();
                    SqlDataReader reader = cmd.ExecuteReader();

                    if (reader.HasRows)
                    {
                        ddlTestCourses.DataSource = reader;
                        ddlTestCourses.DataTextField = "CourseName";
                        ddlTestCourses.DataValueField = "CourseName";
                        ddlTestCourses.DataBind();
                        ddlTestCourses.Visible = true;
                    }
                    else
                    {
                        if (role != "admin") Response.Redirect("MyCourses.aspx");
                    }
                    conn.Close();
                }
            }
        }

        protected void ddlTestCourses_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadCourseData();
        }

        private void LoadCourseData()
        {
            string selectedCourse = ddlTestCourses.SelectedValue;
            if (string.IsNullOrEmpty(selectedCourse)) return;

            string userEmail = Session["UserEmail"].ToString();
            string role = Session["UserRole"] != null ? Session["UserRole"].ToString().ToLower() : "member";

            using (SqlConnection conn = new SqlConnection(connString))
            {
                string query = "";

                // التحديث الذكي: الآدمن دائماً يشوف الكورس كأنه جديد (بدون تقدم)
                if (role == "admin")
                {
                    query = @"SELECT Id, TaskTitle, TaskContent, CAST(0 AS BIT) AS IsCompleted 
                              FROM CourseTasks WHERE CourseName = @Course ORDER BY Id";
                }
                else
                {
                    query = @"SELECT t.Id, t.TaskTitle, t.TaskContent, 
                                     CAST(CASE WHEN p.Id IS NOT NULL THEN 1 ELSE 0 END AS BIT) AS IsCompleted
                              FROM CourseTasks t
                              LEFT JOIN UserProgress p ON t.Id = p.TaskId AND p.UserEmail = @Email
                              WHERE t.CourseName = @Course ORDER BY t.Id";
                }

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    if (role != "admin") cmd.Parameters.AddWithValue("@Email", userEmail);
                    cmd.Parameters.AddWithValue("@Course", selectedCourse);

                    SqlDataAdapter sda = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    sda.Fill(dt);

                    if (dt.Rows.Count > 0)
                    {
                        rptTasks.DataSource = dt;
                        rptTasks.DataBind();
                        lblNoTasks.Visible = false;

                        int totalTasks = dt.Rows.Count;
                        int completedTasks = dt.Select("IsCompleted = True").Length;
                        int progressPercent = (int)Math.Round((double)completedTasks / totalTasks * 100);

                        lblProgressPercent.Text = progressPercent + "%";
                        ProgressBarFill.Style["width"] = progressPercent + "%";
                    }
                    else
                    {
                        rptTasks.DataSource = null;
                        rptTasks.DataBind();
                        lblNoTasks.Visible = true;
                        lblProgressPercent.Text = "0%";
                        ProgressBarFill.Style["width"] = "0%";
                    }
                }
            }
        }

        // إيقاف الزر إذا كان المستخدم آدمن (لتغيير شكله)
        protected void rptTasks_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
            {
                string role = Session["UserRole"] != null ? Session["UserRole"].ToString().ToLower() : "member";
                if (role == "admin")
                {
                    Button btnComplete = (Button)e.Item.FindControl("btnComplete");
                    if (btnComplete != null)
                    {
                        btnComplete.Enabled = false; // تعطيل الزر
                        btnComplete.Text = "Preview Mode (Admin) 👁️"; // تغيير النص
                        btnComplete.Style["background"] = "#444"; // لون رمادي
                        btnComplete.Style["color"] = "#aaa";
                        btnComplete.Style["cursor"] = "not-allowed";
                        btnComplete.Style["box-shadow"] = "none";
                    }
                }
            }
        }

        protected void rptTasks_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            // جدار حماية: منع الآدمن من حفظ التقدم في الداتابيس حتى لو استطاع الضغط بطريقة ما
            string role = Session["UserRole"] != null ? Session["UserRole"].ToString().ToLower() : "member";
            if (role == "admin") return;

            if (e.CommandName == "CompleteTask")
            {
                int taskId = Convert.ToInt32(e.CommandArgument);
                string userEmail = Session["UserEmail"].ToString();
                string selectedCourse = ddlTestCourses.SelectedValue;

                using (SqlConnection conn = new SqlConnection(connString))
                {
                    string query = "INSERT INTO UserProgress (UserEmail, CourseName, TaskId, IsCompleted, CompletionDate) VALUES (@Email, @Course, @TaskId, 1, GETDATE())";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@Email", userEmail);
                        cmd.Parameters.AddWithValue("@Course", selectedCourse);
                        cmd.Parameters.AddWithValue("@TaskId", taskId);
                        conn.Open();
                        cmd.ExecuteNonQuery();
                        conn.Close();
                    }
                }
                LoadCourseData();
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