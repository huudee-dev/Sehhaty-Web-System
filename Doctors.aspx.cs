using System;
using System.Data;
using System.Data.SqlClient;

namespace SehatyApp
{
    public partial class Doctors : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDoctors();
            }
        }

        private void LoadDoctors()
        {
            // نفس نص الاتصال الشغال عندك
            string connectionString = @"Server=.\SQLEXPRESS;Database=SehatyDB;Trusted_Connection=True;";

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                // جلب بيانات الأطباء مباشرة من جدول صديقتك
                string query = "SELECT FullName, ISNULL(Specialty, 'عام') AS Specialty FROM Doctors";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);
                        rptDoctors.DataSource = dt;
                        rptDoctors.DataBind();
                    }
                }
            }
        }
    }
}