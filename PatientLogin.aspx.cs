using System;
using System.Data.SqlClient;

namespace SehatyApp
{
    public partial class PatientLogin : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e) { }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            // نص الاتصال بالسيرفر الخاص بكِ وبقاعدة SehatyDB
            string connectionString = @"Server=LAPTOP-EVFRQGGE\SQLEXPRESS;Database=SehatyDB;Trusted_Connection=True;";

            using (SqlConnection conn = new SqlConnection(connectionString))

            {
                conn.Open();
                // المطابقة مع أعمدة جدول Patients لدى صديقتك (NationalID & Password)
                string query = "SELECT PatientID FROM Patients WHERE NationalID = @national_id AND Password = @password";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@national_id", txtNationalId.Text.Trim());
                    cmd.Parameters.AddWithValue("@password", txtPassword.Text.Trim());

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            // حفظ رقم المريض في الجلسة لاستخدامه في باقي الصفحات
                            Session["PatientID"] = reader["PatientID"].ToString();
                            Response.Redirect("PatientHome.aspx");
                        }
                        else
                        {
                            lblError.Text = "رقم الهوية أو كلمة المرور غير صحيحة!";
                            lblError.Visible = true;
                        }
                    }
                }
            }
        }
    }
}