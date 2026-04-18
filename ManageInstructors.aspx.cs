using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace PixelPath_Academy
{
    public partial class ManageInstructors : System.Web.UI.Page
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
            }
        }

        private void BindGrid()
        {
            using (SqlConnection conn = new SqlConnection(connString))
            {
                string query = "SELECT * FROM Instructors ORDER BY Id DESC";
                using (SqlDataAdapter sda = new SqlDataAdapter(query, conn))
                {
                    DataTable dt = new DataTable();
                    sda.Fill(dt);
                    GridInstructors.DataSource = dt;
                    GridInstructors.DataBind();
                }
            }
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtName.Text) || string.IsNullOrWhiteSpace(txtSpeciality.Text) || string.IsNullOrWhiteSpace(txtEmail.Text))
            {
                lblMessage.Text = "Name, Email, and Speciality are required!";
                lblMessage.ForeColor = System.Drawing.Color.Red;
                return;
            }

            string instructorName = txtName.Text.Trim();
            string instructorEmail = txtEmail.Text.Trim().ToLower();
            string defaultPassword = "Pixel123!"; // الباسورد الافتراضي

            try
            {
                using (SqlConnection conn = new SqlConnection(connString))
                {
                    conn.Open();

                    // 🚨 الخطوة 1: فحص الإيميل عشان ما يكون مسجل كطالب من قبل
                    string checkQuery = "SELECT COUNT(*) FROM Users WHERE Email = @Email";
                    using (SqlCommand checkCmd = new SqlCommand(checkQuery, conn))
                    {
                        checkCmd.Parameters.AddWithValue("@Email", instructorEmail);
                        int exists = (int)checkCmd.ExecuteScalar();
                        if (exists > 0)
                        {
                            lblMessage.Text = "Error: This Email is already used by another User!";
                            lblMessage.ForeColor = System.Drawing.Color.Red;
                            conn.Close();
                            return;
                        }
                    }

                    // 🎓 الخطوة 2: إضافة بيانات الدكتور لجدول Instructors (للعرض للطلاب)
                    string queryInstructors = "INSERT INTO Instructors (FullName, Email, Speciality, Bio) VALUES (@Name, @Email, @Spec, @Bio)";
                    using (SqlCommand cmd = new SqlCommand(queryInstructors, conn))
                    {
                        cmd.Parameters.AddWithValue("@Name", instructorName);
                        cmd.Parameters.AddWithValue("@Email", instructorEmail);
                        cmd.Parameters.AddWithValue("@Spec", txtSpeciality.Text);
                        cmd.Parameters.AddWithValue("@Bio", txtBio.Text);
                        cmd.ExecuteNonQuery();
                    }

                    // 🔐 الخطوة 3: إنشاء حساب دخول للدكتور في جدول Users (برتبة instructor)
                    string queryUsers = "INSERT INTO Users (FullName, Email, Password, Role) VALUES (@Name, @Email, @Pass, 'instructor')";
                    using (SqlCommand cmdUsers = new SqlCommand(queryUsers, conn))
                    {
                        cmdUsers.Parameters.AddWithValue("@Name", instructorName);
                        cmdUsers.Parameters.AddWithValue("@Email", instructorEmail);
                        cmdUsers.Parameters.AddWithValue("@Pass", defaultPassword);
                        cmdUsers.ExecuteNonQuery();
                    }

                    conn.Close();
                }

                lblMessage.Text = "Success! Instructor saved & Login account created (Pass: Pixel123!)";
                lblMessage.ForeColor = System.Drawing.Color.MediumSpringGreen;

                // تفريغ الحقول بعد النجاح
                txtName.Text = ""; txtEmail.Text = ""; txtSpeciality.Text = ""; txtBio.Text = "";
                BindGrid();
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error: " + ex.Message;
                lblMessage.ForeColor = System.Drawing.Color.Red;
            }
        }

        protected void GridInstructors_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridInstructors.EditIndex = e.NewEditIndex;
            BindGrid();
        }

        protected void GridInstructors_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridInstructors.EditIndex = -1;
            BindGrid();
        }

        protected void GridInstructors_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int id = Convert.ToInt32(GridInstructors.DataKeys[e.RowIndex].Value);
            GridViewRow row = GridInstructors.Rows[e.RowIndex];

            string newName = (row.Cells[0].Controls[0] as TextBox).Text;
            string newEmail = (row.Cells[1].Controls[0] as TextBox).Text;
            string newSpec = (row.Cells[2].Controls[0] as TextBox).Text;

            using (SqlConnection conn = new SqlConnection(connString))
            {
                string query = "UPDATE Instructors SET FullName=@Name, Email=@Email, Speciality=@Spec WHERE Id=@Id";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Name", newName);
                    cmd.Parameters.AddWithValue("@Email", newEmail);
                    cmd.Parameters.AddWithValue("@Spec", newSpec);
                    cmd.Parameters.AddWithValue("@Id", id);

                    conn.Open();
                    cmd.ExecuteNonQuery();
                    conn.Close();
                }
            }

            GridInstructors.EditIndex = -1;
            BindGrid();
        }

        protected void GridInstructors_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int id = Convert.ToInt32(GridInstructors.DataKeys[e.RowIndex].Value);
            using (SqlConnection conn = new SqlConnection(connString))
            {
                string query = "DELETE FROM Instructors WHERE Id=@Id";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Id", id);
                    conn.Open();
                    cmd.ExecuteNonQuery();
                    conn.Close();
                }
            }
            BindGrid();
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Login.aspx");
        }
    }
}