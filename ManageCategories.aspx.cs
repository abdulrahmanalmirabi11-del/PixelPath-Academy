using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace PixelPath_Academy
{
    public partial class ManageCategories : System.Web.UI.Page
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
                BindCategoriesGrid();
            }
        }

        private void BindCategoriesGrid()
        {
            using (SqlConnection conn = new SqlConnection(connString))
            {
                string query = "SELECT * FROM Categories ORDER BY Id DESC";
                using (SqlDataAdapter sda = new SqlDataAdapter(query, conn))
                {
                    DataTable dt = new DataTable();
                    sda.Fill(dt);
                    GridCategories.DataSource = dt;
                    GridCategories.DataBind();
                }
            }
        }

        protected void btnAddCategory_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtCatName.Text))
            {
                lblMessage.Text = "Category Name is required!";
                lblMessage.ForeColor = System.Drawing.Color.Red;
                return;
            }

            try
            {
                using (SqlConnection conn = new SqlConnection(connString))
                {
                    string query = "INSERT INTO Categories (CategoryName, Description) VALUES (@Name, @Desc)";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@Name", txtCatName.Text.Trim());
                        cmd.Parameters.AddWithValue("@Desc", txtCatDesc.Text.Trim());
                        conn.Open();
                        cmd.ExecuteNonQuery();
                        conn.Close();
                    }
                }
                lblMessage.Text = "Category added successfully!";
                lblMessage.ForeColor = System.Drawing.Color.MediumSpringGreen;
                txtCatName.Text = ""; txtCatDesc.Text = "";
                BindCategoriesGrid();
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error: " + ex.Message;
                lblMessage.ForeColor = System.Drawing.Color.Red;
            }
        }

        protected void GridCategories_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridCategories.EditIndex = e.NewEditIndex;
            BindCategoriesGrid();
        }

        protected void GridCategories_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridCategories.EditIndex = -1;
            BindCategoriesGrid();
        }

        protected void GridCategories_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int catId = Convert.ToInt32(GridCategories.DataKeys[e.RowIndex].Value);
            GridViewRow row = GridCategories.Rows[e.RowIndex];

            string newName = (row.Cells[1].Controls[0] as TextBox).Text;
            string newDesc = (row.Cells[2].Controls[0] as TextBox).Text;

            using (SqlConnection conn = new SqlConnection(connString))
            {
                string query = "UPDATE Categories SET CategoryName=@Name, Description=@Desc WHERE Id=@Id";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Name", newName);
                    cmd.Parameters.AddWithValue("@Desc", newDesc);
                    cmd.Parameters.AddWithValue("@Id", catId);
                    conn.Open();
                    cmd.ExecuteNonQuery();
                    conn.Close();
                }
            }
            GridCategories.EditIndex = -1;
            BindCategoriesGrid();
        }

        protected void GridCategories_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int catId = Convert.ToInt32(GridCategories.DataKeys[e.RowIndex].Value);
            using (SqlConnection conn = new SqlConnection(connString))
            {
                string query = "DELETE FROM Categories WHERE Id=@Id";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Id", catId);
                    conn.Open();
                    cmd.ExecuteNonQuery();
                    conn.Close();
                }
            }
            BindCategoriesGrid();
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Login.aspx");
        }
    }
}