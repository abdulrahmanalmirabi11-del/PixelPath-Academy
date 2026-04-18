using System;
using System.Data.SqlClient;

namespace PixelPath_Academy
{
    public partial class Invoice : System.Web.UI.Page
    {
        string connString = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\PixelPathDB.mdf;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Request.QueryString["id"] != null)
                {
                    LoadInvoiceData(Convert.ToInt32(Request.QueryString["id"]));
                }
            }
        }

        private void LoadInvoiceData(int enrollId)
        {
            using (SqlConnection conn = new SqlConnection(connString))
            {
                // استعلام يسحب كل تفاصيل السعر من جدول التسجيل مباشرة
                string query = @"SELECT UserEmail, CourseName, EnrollDate, OriginalPrice, DiscountAmount, AmountPaid 
                        FROM Enrollments 
                        WHERE Id = @Id AND Status = 'Approved'";

                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@Id", enrollId);
                conn.Open();
                SqlDataReader r = cmd.ExecuteReader();

                if (r.Read())
                {
                    lblStudentEmail.Text = r["UserEmail"].ToString();
                    lblCourseName.Text = r["CourseName"].ToString();
                    lblDate.Text = Convert.ToDateTime(r["EnrollDate"]).ToString("dd/MM/yyyy");

                    decimal original = Convert.ToDecimal(r["OriginalPrice"]);
                    decimal discount = Convert.ToDecimal(r["DiscountAmount"]);
                    decimal paid = Convert.ToDecimal(r["AmountPaid"]);

                    lblOriginalPrice.Text = "$" + original.ToString("0.00");
                    lblDiscount.Text = "- $" + discount.ToString("0.00");
                    lblTotal.Text = "$" + paid.ToString("0.00");
                }
                else
                {
                    lblError.Text = "Invoice data not found or not approved.";
                    pnlInvoiceData.Visible = false;
                }
                conn.Close();
            }
        }
    }
}