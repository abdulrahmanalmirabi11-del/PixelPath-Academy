using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace PixelPath_Academy
{
    public partial class ManageCourses : System.Web.UI.Page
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
                BindGrid();
                LoadRealStats();
                LoadCategories();
                LoadInstructors();
            }
        }

        private void LoadInstructors()
        {
            using (SqlConnection conn = new SqlConnection(connString))
            {
                string query = "SELECT FullName, Email FROM Users WHERE Role = 'instructor' ORDER BY FullName ASC";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    conn.Open();
                    SqlDataReader reader = cmd.ExecuteReader();
                    ddlInstructor.Items.Clear();

                    if (reader.HasRows)
                    {
                        ddlInstructor.Items.Add(new ListItem("-- Select Instructor --", ""));
                        while (reader.Read())
                        {
                            string name = reader["FullName"].ToString();
                            string email = reader["Email"].ToString();
                            ddlInstructor.Items.Add(new ListItem($"👨‍🏫 {name} ({email})", email));
                        }
                    }
                    else
                    {
                        ddlInstructor.Items.Add(new ListItem("No Instructors Available", ""));
                    }
                    conn.Close();
                }
            }
        }

        private void LoadCategories()
        {
            using (SqlConnection conn = new SqlConnection(connString))
            {
                string query = "SELECT CategoryName FROM Categories ORDER BY CategoryName ASC";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    conn.Open();
                    SqlDataReader reader = cmd.ExecuteReader();
                    ddlCategory.Items.Clear();
                    if (reader.HasRows)
                    {
                        ddlCategory.DataSource = reader;
                        ddlCategory.DataTextField = "CategoryName";
                        ddlCategory.DataValueField = "CategoryName";
                        ddlCategory.DataBind();
                    }
                    else
                    {
                        ddlCategory.Items.Add(new ListItem("No Categories Available", ""));
                    }
                    conn.Close();
                }
            }
        }

        private void LoadRealStats()
        {
            using (SqlConnection conn = new SqlConnection(connString))
            {
                conn.Open();
                using (SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM Courses", conn)) { lblTotalCrs.Text = cmd.ExecuteScalar().ToString(); }
                using (SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM Users WHERE Role='member'", conn)) { lblTotalStd.Text = cmd.ExecuteScalar().ToString(); }
                using (SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM Enrollments WHERE Status='Pending'", conn)) { lblPendingEnr.Text = cmd.ExecuteScalar().ToString(); }
                conn.Close();
            }
        }

        private void BindGrid()
        {
            using (SqlConnection conn = new SqlConnection(connString))
            {
                string query = "SELECT Id, Title, Category, Price, ISNULL(InstructorEmail, 'Not Assigned') AS InstructorEmail FROM Courses ORDER BY Id DESC";
                using (SqlDataAdapter sda = new SqlDataAdapter(query, conn))
                {
                    DataTable dt = new DataTable();
                    sda.Fill(dt);
                    GridViewCourses.DataSource = dt;
                    GridViewCourses.DataBind();
                }
            }
        }

        protected void btnAddCourse_Click(object sender, EventArgs e)
        {
            string title = txtTitle.Text.Trim();
            string category = ddlCategory.SelectedValue;
            string instructorEmail = ddlInstructor.SelectedValue;
            string desc = txtDesc.Text.Trim();
            decimal price = 0;

            if (string.IsNullOrEmpty(title) || string.IsNullOrEmpty(category) || string.IsNullOrEmpty(instructorEmail))
            {
                lblMessage.Text = "Please fill all required fields and select an Instructor.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
                return;
            }

            decimal.TryParse(txtPrice.Text, out price);

            using (SqlConnection conn = new SqlConnection(connString))
            {
                string query = "INSERT INTO Courses (Title, Category, Price, Description, InstructorEmail) VALUES (@Title, @Category, @Price, @Desc, @InstEmail)";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Title", title);
                    cmd.Parameters.AddWithValue("@Category", category);
                    cmd.Parameters.AddWithValue("@Price", price);
                    cmd.Parameters.AddWithValue("@Desc", desc);
                    cmd.Parameters.AddWithValue("@InstEmail", instructorEmail);
                    conn.Open(); cmd.ExecuteNonQuery(); conn.Close();
                }
            }

            lblMessage.Text = "Course Added Successfully & Assigned to Instructor!";
            lblMessage.ForeColor = System.Drawing.Color.MediumSpringGreen;
            txtTitle.Text = ""; txtPrice.Text = ""; txtDesc.Text = ""; ddlInstructor.SelectedIndex = 0;
            BindGrid(); LoadRealStats();
        }

        // ==========================================
        // 🚀 دوال التعديل (Edit) للجدول
        // ==========================================
        protected void GridViewCourses_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridViewCourses.EditIndex = e.NewEditIndex;
            BindGrid();
        }

        // 🟢 الدالة السحرية اللي تعبي القائمة وقت التعديل وتحمي النظام من الـ Crash
        protected void GridViewCourses_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow && (e.Row.RowState & DataControlRowState.Edit) > 0)
            {
                DropDownList ddlEditInstructor = (DropDownList)e.Row.FindControl("ddlEditInstructor");
                HiddenField hdnCurrentInstructor = (HiddenField)e.Row.FindControl("hdnCurrentInstructor");

                if (ddlEditInstructor != null && hdnCurrentInstructor != null)
                {
                    using (SqlConnection conn = new SqlConnection(connString))
                    {
                        string query = "SELECT Email, FullName FROM Users WHERE Role = 'instructor'";
                        using (SqlCommand cmd = new SqlCommand(query, conn))
                        {
                            conn.Open();
                            SqlDataReader reader = cmd.ExecuteReader();

                            // نضيف خيار Not Assigned كأول خيار عشان لو الكورس قديم
                            ddlEditInstructor.Items.Add(new ListItem("Not Assigned", "Not Assigned"));

                            while (reader.Read())
                            {
                                string email = reader["Email"].ToString();
                                string name = reader["FullName"].ToString();
                                ddlEditInstructor.Items.Add(new ListItem("👨‍🏫 " + name, email));
                            }
                            conn.Close();
                        }
                    }

                    // نختار الدكتور الحالي للكورس بأمان تام
                    if (ddlEditInstructor.Items.FindByValue(hdnCurrentInstructor.Value) != null)
                    {
                        ddlEditInstructor.SelectedValue = hdnCurrentInstructor.Value;
                    }
                }
            }
        }

        protected void GridViewCourses_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridViewCourses.EditIndex = -1;
            BindGrid();
        }

        protected void GridViewCourses_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int id = Convert.ToInt32(GridViewCourses.DataKeys[e.RowIndex].Value);
            string title = ((TextBox)GridViewCourses.Rows[e.RowIndex].FindControl("txtEditTitle")).Text;
            string category = ((TextBox)GridViewCourses.Rows[e.RowIndex].FindControl("txtEditCategory")).Text;
            decimal price = Convert.ToDecimal(((TextBox)GridViewCourses.Rows[e.RowIndex].FindControl("txtEditPrice")).Text);

            // أخذ قيمة الدكتور المختار
            string instructorEmail = ((DropDownList)GridViewCourses.Rows[e.RowIndex].FindControl("ddlEditInstructor")).SelectedValue;

            using (SqlConnection conn = new SqlConnection(connString))
            {
                string query = "UPDATE Courses SET Title=@Title, Category=@Category, Price=@Price, InstructorEmail=@InstEmail WHERE Id=@Id";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Title", title);
                    cmd.Parameters.AddWithValue("@Category", category);
                    cmd.Parameters.AddWithValue("@Price", price);
                    cmd.Parameters.AddWithValue("@Id", id);

                    // إذا اختار "Not Assigned"، نحفظ القيمة كـ NULL في الداتابيس عشان تظل نظيفة
                    if (instructorEmail == "Not Assigned" || string.IsNullOrEmpty(instructorEmail))
                        cmd.Parameters.AddWithValue("@InstEmail", DBNull.Value);
                    else
                        cmd.Parameters.AddWithValue("@InstEmail", instructorEmail);

                    conn.Open();
                    cmd.ExecuteNonQuery();
                    conn.Close();
                }
            }
            GridViewCourses.EditIndex = -1;
            BindGrid();
        }

        protected void GridViewCourses_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int id = Convert.ToInt32(GridViewCourses.DataKeys[e.RowIndex].Value);
            using (SqlConnection conn = new SqlConnection(connString))
            {
                string query = "DELETE FROM Courses WHERE Id=@Id";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Id", id);
                    conn.Open(); cmd.ExecuteNonQuery(); conn.Close();
                }
            }
            BindGrid();
            LoadRealStats();
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Login.aspx");
        }
    }
}