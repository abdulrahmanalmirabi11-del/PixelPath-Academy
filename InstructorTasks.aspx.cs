using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace PixelPath_Academy
{
    public partial class InstructorTasks : System.Web.UI.Page
    {
        string connString = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\PixelPathDB.mdf;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserRole"] == null || Session["UserRole"].ToString().ToLower() != "instructor")
            {
                Response.Redirect("Login.aspx");
            }

            if (!IsPostBack)
            {
                LoadCourses();
                LoadMyTasks();
                LoadRightSidebarWidgets();
            }
        }

        private void LoadRightSidebarWidgets()
        {
            string myEmail = Session["UserEmail"].ToString();
            string myName = Session["UserName"].ToString();

            using (SqlConnection conn = new SqlConnection(connString))
            {
                conn.Open();
                string queryClasses = "SELECT TOP 3 Topic, SessionDate FROM LiveClasses WHERE InstructorName = @Name AND SessionDate >= GETDATE() ORDER BY SessionDate ASC";
                using (SqlCommand cmd = new SqlCommand(queryClasses, conn))
                {
                    cmd.Parameters.AddWithValue("@Name", myName);
                    SqlDataAdapter sda = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    sda.Fill(dt);
                    if (dt.Rows.Count > 0) { rptUpcomingClasses.DataSource = dt; rptUpcomingClasses.DataBind(); lblNoClasses.Visible = false; }
                    else { lblNoClasses.Visible = true; }
                }

                string queryMsgs = "SELECT TOP 3 Sender, Subject FROM Messages WHERE ReceiverEmail = @Email ORDER BY DateSent DESC";
                using (SqlCommand cmd = new SqlCommand(queryMsgs, conn))
                {
                    cmd.Parameters.AddWithValue("@Email", myEmail);
                    SqlDataAdapter sda = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    sda.Fill(dt);
                    if (dt.Rows.Count > 0) { rptRecentMessages.DataSource = dt; rptRecentMessages.DataBind(); lblNoMessages.Visible = false; }
                    else { lblNoMessages.Visible = true; }
                }
                conn.Close();
            }
        }

        private void LoadCourses()
        {
            string myEmail = Session["UserEmail"].ToString();
            using (SqlConnection conn = new SqlConnection(connString))
            {
                string query = "SELECT Title FROM Courses WHERE InstructorEmail = @Email ORDER BY Title ASC";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Email", myEmail);
                    conn.Open();
                    SqlDataReader reader = cmd.ExecuteReader();
                    if (reader.HasRows)
                    {
                        ddlCourses.DataSource = reader;
                        ddlCourses.DataTextField = "Title";
                        ddlCourses.DataValueField = "Title";
                        ddlCourses.DataBind();
                    }
                    else
                    {
                        ddlCourses.Items.Add(new ListItem("No courses assigned to you", ""));
                    }
                    conn.Close();
                }
            }
        }

        // 🚀 التعديل السحري: نجيب المهام اللي تابعة لكورسات الدكتور هذا بس
        private void LoadMyTasks()
        {
            string myEmail = Session["UserEmail"].ToString();
            using (SqlConnection conn = new SqlConnection(connString))
            {
                string query = @"SELECT Id, CourseName, TaskTitle, TaskContent, AdminNote 
                                 FROM CourseTasks 
                                 WHERE CourseName IN (SELECT Title FROM Courses WHERE InstructorEmail = @Email) 
                                 ORDER BY Id DESC";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Email", myEmail);
                    SqlDataAdapter sda = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    sda.Fill(dt);
                    GridInstructorTasks.DataSource = dt;
                    GridInstructorTasks.DataBind();
                }
            }
        }

        protected void btnAddTask_Click(object sender, EventArgs e)
        {
            string course = ddlCourses.SelectedValue;
            string title = txtTaskTitle.Text.Trim();
            string content = txtTaskContent.Text.Trim();

            if (string.IsNullOrEmpty(course) || string.IsNullOrEmpty(title) || string.IsNullOrEmpty(content))
            {
                lblMessage.Text = "Please fill all fields.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
                return;
            }

            using (SqlConnection conn = new SqlConnection(connString))
            {
                string query = "INSERT INTO CourseTasks (CourseName, TaskTitle, TaskContent) VALUES (@Course, @Title, @Content)";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Course", course);
                    cmd.Parameters.AddWithValue("@Title", title);
                    cmd.Parameters.AddWithValue("@Content", content);
                    conn.Open();
                    cmd.ExecuteNonQuery();
                    conn.Close();
                }
            }
            lblMessage.Text = "Task Published Successfully!";
            lblMessage.ForeColor = System.Drawing.Color.MediumSpringGreen;
            txtTaskTitle.Text = "";
            txtTaskContent.Text = "";
            LoadMyTasks();
        }

        protected void GridInstructorTasks_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridInstructorTasks.EditIndex = e.NewEditIndex;
            LoadMyTasks();
        }

        protected void GridInstructorTasks_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridInstructorTasks.EditIndex = -1;
            LoadMyTasks();
        }

        protected void GridInstructorTasks_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int taskId = Convert.ToInt32(GridInstructorTasks.DataKeys[e.RowIndex].Value);
            TextBox txtTitle = (TextBox)GridInstructorTasks.Rows[e.RowIndex].FindControl("txtEditTitle");
            TextBox txtContent = (TextBox)GridInstructorTasks.Rows[e.RowIndex].FindControl("txtEditContent");

            using (SqlConnection conn = new SqlConnection(connString))
            {
                string query = "UPDATE CourseTasks SET TaskTitle = @Title, TaskContent = @Content WHERE Id = @Id";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Title", txtTitle.Text);
                    cmd.Parameters.AddWithValue("@Content", txtContent.Text);
                    cmd.Parameters.AddWithValue("@Id", taskId);
                    conn.Open();
                    cmd.ExecuteNonQuery();
                    conn.Close();
                }
            }
            GridInstructorTasks.EditIndex = -1;
            LoadMyTasks();
        }

        protected void GridInstructorTasks_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int taskId = Convert.ToInt32(GridInstructorTasks.DataKeys[e.RowIndex].Value);
            using (SqlConnection conn = new SqlConnection(connString))
            {
                string query = "DELETE FROM CourseTasks WHERE Id = @Id";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Id", taskId);
                    conn.Open();
                    cmd.ExecuteNonQuery();
                    conn.Close();
                }
            }
            LoadMyTasks();
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Login.aspx");
        }
    }
}