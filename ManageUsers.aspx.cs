using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace PixelPath_Academy
{
    public partial class ManageUsers : System.Web.UI.Page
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
                // القيم الافتراضية عند فتح الصفحة
                ViewState["CurrentRole"] = "All";
                ViewState["SearchTerm"] = "";
                BindUsersGrid();
            }
        }

        // 🌟 الدالة السحرية للبحث والفلترة 🌟
        private void BindUsersGrid()
        {
            string roleFilter = ViewState["CurrentRole"].ToString();
            string searchTerm = ViewState["SearchTerm"].ToString();

            using (SqlConnection conn = new SqlConnection(connString))
            {
                // نبني الاستعلام بذكاء بناءً على الفلاتر
                string query = "SELECT * FROM Users WHERE 1=1 ";

                if (roleFilter != "All")
                {
                    query += " AND Role = @Role ";
                }

                if (!string.IsNullOrEmpty(searchTerm))
                {
                    query += " AND (FullName LIKE @Search OR Email LIKE @Search) ";
                }

                query += " ORDER BY Id DESC";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    if (roleFilter != "All")
                    {
                        cmd.Parameters.AddWithValue("@Role", roleFilter);
                    }
                    if (!string.IsNullOrEmpty(searchTerm))
                    {
                        cmd.Parameters.AddWithValue("@Search", "%" + searchTerm + "%");
                    }

                    using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        sda.Fill(dt);
                        GridUsers.DataSource = dt;
                        GridUsers.DataBind();
                    }
                }
            }

            UpdateButtonStyles(roleFilter);
        }

        // تحديث تصميم الأزرار عشان يبان وش اللي مضغوط حالياً
        private void UpdateButtonStyles(string activeRole)
        {
            btnFilterAll.CssClass = "btn-filter";
            btnFilterAdmin.CssClass = "btn-filter";
            btnFilterInstructor.CssClass = "btn-filter";
            btnFilterMember.CssClass = "btn-filter";

            if (activeRole == "All") btnFilterAll.CssClass += " active";
            else if (activeRole == "admin") btnFilterAdmin.CssClass += " active";
            else if (activeRole == "instructor") btnFilterInstructor.CssClass += " active";
            else if (activeRole == "member") btnFilterMember.CssClass += " active";
        }

        // زر البحث 🔍
        protected void btnSearch_Click(object sender, EventArgs e)
        {
            ViewState["SearchTerm"] = txtSearch.Text.Trim();
            BindUsersGrid();
        }

        // أزرار الفلترة (التابات)
        protected void btnFilter_Click(object sender, EventArgs e)
        {
            Button btn = (Button)sender;
            string selectedRole = btn.CommandArgument; // يقرا القيمة (All, admin, instructor, member)

            ViewState["CurrentRole"] = selectedRole;
            txtSearch.Text = ""; // نفرغ مربع البحث إذا ضغط فلتر جديد
            ViewState["SearchTerm"] = "";

            BindUsersGrid();
        }

        // ----------------------------------------------------
        // بقية دوال التعديل والإضافة والحذف (بدون تغيير، بس تتصل بالجريد المفلتر)
        // ----------------------------------------------------

        protected void btnAddUser_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtNewName.Text) || string.IsNullOrWhiteSpace(txtNewEmail.Text) || string.IsNullOrWhiteSpace(txtNewPass.Text))
            {
                lblMessage.Text = "All fields are required!";
                lblMessage.ForeColor = System.Drawing.Color.Red;
                return;
            }

            try
            {
                using (SqlConnection conn = new SqlConnection(connString))
                {
                    string checkQuery = "SELECT COUNT(*) FROM Users WHERE Email = @Email";
                    using (SqlCommand checkCmd = new SqlCommand(checkQuery, conn))
                    {
                        checkCmd.Parameters.AddWithValue("@Email", txtNewEmail.Text);
                        conn.Open();
                        int exists = (int)checkCmd.ExecuteScalar();
                        if (exists > 0)
                        {
                            lblMessage.Text = "Error: Email is already registered!";
                            lblMessage.ForeColor = System.Drawing.Color.Red;
                            conn.Close();
                            return;
                        }
                        conn.Close();
                    }

                    string query = "INSERT INTO Users (FullName, Email, Password, Role) VALUES (@Name, @Email, @Pass, @Role)";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@Name", txtNewName.Text);
                        cmd.Parameters.AddWithValue("@Email", txtNewEmail.Text);
                        cmd.Parameters.AddWithValue("@Pass", txtNewPass.Text);
                        cmd.Parameters.AddWithValue("@Role", ddlNewRole.SelectedValue);

                        conn.Open();
                        cmd.ExecuteNonQuery();
                        conn.Close();
                    }
                }

                lblMessage.Text = "User Created Successfully!";
                lblMessage.ForeColor = System.Drawing.Color.MediumSpringGreen;

                txtNewName.Text = ""; txtNewEmail.Text = ""; txtNewPass.Text = "";
                BindUsersGrid();
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error: " + ex.Message;
                lblMessage.ForeColor = System.Drawing.Color.Red;
            }
        }

        protected void GridUsers_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridUsers.EditIndex = e.NewEditIndex;
            BindUsersGrid();
        }

        protected void GridUsers_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridUsers.EditIndex = -1;
            BindUsersGrid();
        }

        protected void GridUsers_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int userId = Convert.ToInt32(GridUsers.DataKeys[e.RowIndex].Value);
            GridViewRow row = GridUsers.Rows[e.RowIndex];

            string newName = (row.Cells[1].Controls[0] as TextBox).Text;
            DropDownList ddlRole = (DropDownList)row.FindControl("ddlRole");

            using (SqlConnection conn = new SqlConnection(connString))
            {
                string query = "UPDATE Users SET FullName=@Name, Role=@Role WHERE Id=@Id";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Name", newName);
                    cmd.Parameters.AddWithValue("@Role", ddlRole.SelectedValue);
                    cmd.Parameters.AddWithValue("@Id", userId);
                    conn.Open();
                    cmd.ExecuteNonQuery();
                    conn.Close();
                }
            }
            GridUsers.EditIndex = -1;
            BindUsersGrid();
        }

        protected void GridUsers_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int userId = Convert.ToInt32(GridUsers.DataKeys[e.RowIndex].Value);
            using (SqlConnection conn = new SqlConnection(connString))
            {
                string query = "DELETE FROM Users WHERE Id=@Id";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Id", userId);
                    conn.Open();
                    cmd.ExecuteNonQuery();
                    conn.Close();
                }
            }
            BindUsersGrid();
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Login.aspx");
        }
    }
}