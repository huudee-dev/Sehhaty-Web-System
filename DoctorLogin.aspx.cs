using System;
using System.Data.SqlClient;

namespace SehatyApp
{
    public partial class DoctorLogin : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e) { }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string connectionString = @"Server=LAPTOP-EVFRQGGE\SQLEXPRESS;Database=SehatyDB;Trusted_Connection=True;";

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                conn.Open();
                // المطابقة مع أعمدة جدول Doctors لدى صديقتك (EmployeeID / Username & Password)
                string query = "SELECT DoctorID FROM Doctors WHERE (EmployeeID = @username OR Username = @username) AND Password = @password";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@username", txtUsername.Text.Trim());
                    cmd.Parameters.AddWithValue("@password", txtPassword.Text.Trim());

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            Session["DoctorID"] = reader["DoctorID"].ToString();
                            Response.Redirect("DoctorDashboard.aspx");
                        }
                        else
                        {
                            lblError.Text = "رقم الموظف/اسم المستخدم أو كلمة المرور غير صحيحة!";
                            lblError.Visible = true;
                        }
                    }
                }
            }
        }
    }
}