using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace PixelPath_Academy
{
    public partial class ManageTasks : System.Web.UI.Page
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
                LoadTasksForQA();
            }
        }

        private void LoadTasksForQA()
        {
            using (SqlConnection conn = new SqlConnection(connString))
            {
                // نجيب التاسكات مع عمود الملاحظات الجديد
                string query = "SELECT Id, CourseName, TaskTitle, TaskContent, AdminNote FROM CourseTasks ORDER BY CourseName, Id DESC";
                using (SqlDataAdapter sda = new SqlDataAdapter(query, conn))
                {
                    DataTable dt = new DataTable();
                    sda.Fill(dt);
                    GridTasks.DataSource = dt;
                    GridTasks.DataBind();
                }
            }
        }

        protected void GridTasks_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "SaveNote")
            {
                int taskId = Convert.ToInt32(e.CommandArgument);

                // سحب الملاحظة اللي كتبها الآدمن من الـ TextBox
                GridViewRow row = (GridViewRow)(((Button)e.CommandSource).NamingContainer);
                TextBox txtNote = (TextBox)row.FindControl("txtAdminNote");
                string noteText = txtNote != null ? txtNote.Text : "";

                using (SqlConnection conn = new SqlConnection(connString))
                {
                    string query = "UPDATE CourseTasks SET AdminNote = @Note WHERE Id = @Id";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@Note", noteText);
                        cmd.Parameters.AddWithValue("@Id", taskId);

                        conn.Open();
                        cmd.ExecuteNonQuery();
                        conn.Close();
                    }
                }

                lblMessage.Text = "Feedback sent to the instructor successfully! ✉️";
                lblMessage.ForeColor = System.Drawing.Color.MediumSpringGreen;
                LoadTasksForQA();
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