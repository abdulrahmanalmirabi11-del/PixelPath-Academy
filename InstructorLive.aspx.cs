using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace PixelPath_Academy
{
    public partial class InstructorLive : System.Web.UI.Page
    {
        string connString = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\PixelPathDB.mdf;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserRole"] == null || Session["UserRole"].ToString().ToLower() != "instructor")
                Response.Redirect("Login.aspx");

            if (!IsPostBack)
            {
                LoadCourses();
                LoadMyLiveClasses();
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

        private void LoadMyLiveClasses()
        {
            string myName = Session["UserName"].ToString();
            using (SqlConnection conn = new SqlConnection(connString))
            {
                // ترتيب DESC عشان الكلاسات الأحدث تكون فوق
                string query = "SELECT Id, Topic, SessionDate, MeetingLink FROM LiveClasses WHERE InstructorName = @Instructor ORDER BY SessionDate DESC";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Instructor", myName);
                    SqlDataAdapter sda = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    sda.Fill(dt);
                    GridLiveClasses.DataSource = dt;
                    GridLiveClasses.DataBind();
                }
            }
        }

        protected void btnSchedule_Click(object sender, EventArgs e)
        {
            string course = ddlCourses.SelectedValue;
            string sessionDateStr = txtSessionDate.Text;
            string meetingLink = txtMeetingLink.Text.Trim();
            string instructorName = Session["UserName"] != null ? Session["UserName"].ToString() : "Instructor";

            if (string.IsNullOrEmpty(course) || string.IsNullOrEmpty(sessionDateStr) || string.IsNullOrEmpty(meetingLink)) return;
            DateTime sessionDate; if (!DateTime.TryParse(sessionDateStr, out sessionDate)) return;

            using (SqlConnection conn = new SqlConnection(connString))
            {
                string query = "INSERT INTO LiveClasses (Topic, InstructorName, SessionDate, MeetingLink) VALUES (@Topic, @Instructor, @Date, @Link)";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Topic", course); cmd.Parameters.AddWithValue("@Instructor", instructorName);
                    cmd.Parameters.AddWithValue("@Date", sessionDate); cmd.Parameters.AddWithValue("@Link", meetingLink);
                    conn.Open(); cmd.ExecuteNonQuery(); conn.Close();
                }
            }
            lblMessage.Text = "Class scheduled successfully! ✅";
            lblMessage.ForeColor = System.Drawing.Color.Green;
            txtMeetingLink.Text = ""; txtSessionDate.Text = "";
            LoadMyLiveClasses(); LoadRightSidebarWidgets();
        }

        protected void GridLiveClasses_RowEditing(object sender, GridViewEditEventArgs e) { GridLiveClasses.EditIndex = e.NewEditIndex; LoadMyLiveClasses(); }
        protected void GridLiveClasses_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e) { GridLiveClasses.EditIndex = -1; LoadMyLiveClasses(); }

        protected void GridLiveClasses_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int classId = Convert.ToInt32(GridLiveClasses.DataKeys[e.RowIndex].Value);
            TextBox txtEditDate = (TextBox)GridLiveClasses.Rows[e.RowIndex].FindControl("txtEditDate");
            TextBox txtEditLink = (TextBox)GridLiveClasses.Rows[e.RowIndex].FindControl("txtEditLink");
            DateTime newDate; if (!DateTime.TryParse(txtEditDate.Text, out newDate)) { GridLiveClasses.EditIndex = -1; LoadMyLiveClasses(); return; }

            using (SqlConnection conn = new SqlConnection(connString))
            {
                string query = "UPDATE LiveClasses SET SessionDate = @Date, MeetingLink = @Link WHERE Id = @Id";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Date", newDate); cmd.Parameters.AddWithValue("@Link", txtEditLink.Text.Trim()); cmd.Parameters.AddWithValue("@Id", classId);
                    conn.Open(); cmd.ExecuteNonQuery(); conn.Close();
                }
            }
            GridLiveClasses.EditIndex = -1; LoadMyLiveClasses(); LoadRightSidebarWidgets();
        }

        protected void GridLiveClasses_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int classId = Convert.ToInt32(GridLiveClasses.DataKeys[e.RowIndex].Value);
            using (SqlConnection conn = new SqlConnection(connString))
            {
                string query = "DELETE FROM LiveClasses WHERE Id = @Id";
                using (SqlCommand cmd = new SqlCommand(query, conn)) { cmd.Parameters.AddWithValue("@Id", classId); conn.Open(); cmd.ExecuteNonQuery(); conn.Close(); }
            }
            LoadMyLiveClasses(); LoadRightSidebarWidgets();
        }

        protected void btnLogout_Click(object sender, EventArgs e) { Session.Clear(); Session.Abandon(); Response.Redirect("Login.aspx"); }
    }
}