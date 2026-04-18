using System;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PixelPath_Academy
{
    public partial class Checkout : System.Web.UI.Page
    {
        // سلسلة الاتصال بقاعدة البيانات
        string connString = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\PixelPathDB.mdf;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserEmail"] == null)
            {
                Response.Redirect("Login.aspx?redirect=Checkout.aspx");
            }

            if (!IsPostBack)
            {
                if (Request.QueryString["course"] == null)
                {
                    Response.Redirect("Courses.aspx");
                }
                else
                {
                    string courseName = Request.QueryString["course"];
                    LoadCourseDetails(courseName);
                }
            }
        }

        private void LoadCourseDetails(string courseName)
        {
            using (SqlConnection conn = new SqlConnection(connString))
            {
                string query = "SELECT Title, Price FROM Courses WHERE Title = @Title";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Title", courseName);
                    conn.Open();
                    SqlDataReader reader = cmd.ExecuteReader();

                    if (reader.Read())
                    {
                        string title = reader["Title"].ToString();
                        decimal price = Convert.ToDecimal(reader["Price"]);

                        lblSelectedCourse.Text = "Course: " + title;
                        ViewState["BasePrice"] = price;
                        ViewState["CourseName"] = title;

                        UpdatePricing(price, 0); // التحديث الأولي
                    }
                    else
                    {
                        Response.Redirect("Courses.aspx");
                    }
                    conn.Close();
                }
            }
        }

        private void UpdatePricing(decimal basePrice, decimal discount)
        {
            // تم توحيد العملة لتكون دولار $
            lblCoursePrice.Text = "$" + basePrice.ToString("0.00");

            if (discount > 0)
            {
                divDiscountRow.Visible = true;
                lblDiscount.Text = "-$" + discount.ToString("0.00");
            }
            else
            {
                divDiscountRow.Visible = false;
            }

            decimal total = basePrice - discount;
            lblTotalPrice.Text = "$" + total.ToString("0.00");

            ViewState["FinalTotal"] = total;
            ViewState["AppliedDiscount"] = discount; // حفظ قيمة الخصم للاستخدام لاحقاً
        }

        protected void btnApplyPromo_Click(object sender, EventArgs e)
        {
            if (ViewState["BasePrice"] == null) return;

            decimal basePrice = Convert.ToDecimal(ViewState["BasePrice"]);
            string promoCode = txtPromo.Text.Trim().ToUpper();

            if (promoCode == "PIXEL50")
            {
                decimal discount = basePrice * 0.50m;
                UpdatePricing(basePrice, discount);
                lblPromoMsg.Text = "Promo Code Applied! (50% OFF)";
                lblPromoMsg.ForeColor = System.Drawing.Color.MediumSpringGreen;
            }
            else
            {
                UpdatePricing(basePrice, 0);
                lblPromoMsg.Text = "Invalid or expired Promo Code.";
                lblPromoMsg.ForeColor = System.Drawing.Color.Red;
            }
        }

        protected void rblPaymentMethod_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (rblPaymentMethod.SelectedValue == "Card")
            {
                pnlCreditCard.Visible = true;
                pnlBankTransfer.Visible = false;
                reqName.Enabled = true; reqCard.Enabled = true; reqExp.Enabled = true; reqCVV.Enabled = true;
                reqFile.Enabled = false;
            }
            else
            {
                pnlCreditCard.Visible = false;
                pnlBankTransfer.Visible = true;
                reqName.Enabled = false; reqCard.Enabled = false; reqExp.Enabled = false; reqCVV.Enabled = false;
                reqFile.Enabled = true;
            }
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            if (ViewState["CourseName"] == null || ViewState["BasePrice"] == null || ViewState["FinalTotal"] == null) return;

            string userEmail = Session["UserEmail"].ToString();
            string courseName = ViewState["CourseName"].ToString();
            decimal originalPrice = Convert.ToDecimal(ViewState["BasePrice"]);
            decimal finalPaid = Convert.ToDecimal(ViewState["FinalTotal"]);
            decimal discountApplied = originalPrice - finalPaid;

            // 1. فحص التكرار
            using (SqlConnection conn = new SqlConnection(connString))
            {
                string checkQuery = "SELECT COUNT(*) FROM Enrollments WHERE UserEmail = @Email AND CourseName = @Course AND Status != 'Rejected'";
                using (SqlCommand checkCmd = new SqlCommand(checkQuery, conn))
                {
                    checkCmd.Parameters.AddWithValue("@Email", userEmail);
                    checkCmd.Parameters.AddWithValue("@Course", courseName);
                    conn.Open();
                    int count = Convert.ToInt32(checkCmd.ExecuteScalar());
                    if (count > 0)
                    {
                        lblMessage.Text = "You are already enrolled or have a pending request for this course.";
                        lblMessage.ForeColor = System.Drawing.Color.Red;
                        return;
                    }
                }
            }

            // 2. معالجة الدفع
            string savedFilePath = "N/A";
            string cardNameUsed = "N/A";
            string cardNumUsed = "N/A";

            if (rblPaymentMethod.SelectedValue == "Transfer")
            {
                if (fileReceipt.HasFile)
                {
                    string ext = Path.GetExtension(fileReceipt.FileName).ToLower();
                    string uploadFolder = Server.MapPath("~/Uploads/");
                    if (!Directory.Exists(uploadFolder)) Directory.CreateDirectory(uploadFolder);

                    string uniqueFilename = Guid.NewGuid().ToString() + "_" + Path.GetFileName(fileReceipt.FileName);
                    savedFilePath = "~/Uploads/" + uniqueFilename;
                    fileReceipt.SaveAs(uploadFolder + uniqueFilename);
                    cardNameUsed = "Bank Transfer";
                }
            }
            else
            {
                // التحقق من تاريخ البطاقة
                try
                {
                    string[] expParts = txtExpiry.Text.Split('/');
                    int expMonth = int.Parse(expParts[0]);
                    int expYear = int.Parse("20" + expParts[1]);
                    DateTime expiryDate = new DateTime(expYear, expMonth, 1).AddMonths(1).AddDays(-1);

                    if (expiryDate < DateTime.Now)
                    {
                        lblMessage.Text = "❌ Your card has expired!";
                        lblMessage.ForeColor = System.Drawing.Color.Red;
                        return;
                    }
                }
                catch { return; }

                cardNameUsed = txtName.Text.Trim();
                cardNumUsed = txtCard.Text.Length >= 4 ? txtCard.Text.Substring(txtCard.Text.Length - 4) : "****";
            }

            // 3. الحفظ النهائي (مع بيانات الفاتورة)
            using (SqlConnection conn = new SqlConnection(connString))
            {
                // تأكد من إضافة هذه الأعمدة في الداتابيس أولاً كما وضحنا سابقاً
                string query = @"INSERT INTO Enrollments 
                                (UserEmail, CourseName, CardName, CardNumber, ReceiptPath, Status, EnrollDate, OriginalPrice, DiscountAmount, AmountPaid) 
                                VALUES 
                                (@Email, @Course, @CardName, @CardNum, @Path, 'Pending', GETDATE(), @Orig, @Disc, @Paid)";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Email", userEmail);
                    cmd.Parameters.AddWithValue("@Course", courseName);
                    cmd.Parameters.AddWithValue("@CardName", cardNameUsed);
                    cmd.Parameters.AddWithValue("@CardNum", "****" + cardNumUsed);
                    cmd.Parameters.AddWithValue("@Path", savedFilePath);
                    cmd.Parameters.AddWithValue("@Orig", originalPrice);
                    cmd.Parameters.AddWithValue("@Disc", discountApplied);
                    cmd.Parameters.AddWithValue("@Paid", finalPaid);

                    conn.Open();
                    cmd.ExecuteNonQuery();
                    conn.Close();
                }
            }

            pnlCheckout.Visible = false;
            pnlSuccess.Visible = true;
        }
    }
}