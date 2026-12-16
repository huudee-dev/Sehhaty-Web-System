using System;
using System.Data.SqlClient;

namespace SehatyApp
{
    public partial class PatientHome : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadPatientData();
            }
        }

        private void LoadPatientData()
        {
            string connectionString = @"Server=LAPTOP-EVFRQGGE\SQLEXPRESS;Database=SehatyDB;Trusted_Connection=True;";

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                conn.Open();

                // جلب اسم المريض المسجل
                string patientQuery = "SELECT TOP 1 FullName FROM Patients ORDER BY PatientID DESC";
                if (Session["PatientID"] != null)
                {
                    patientQuery = "SELECT FullName FROM Patients WHERE PatientID = " + Session["PatientID"].ToString();
                }

                using (SqlCommand cmd = new SqlCommand(patientQuery, conn))
                {
                    var result = cmd.ExecuteScalar();
                    if (result != null) lblPatientName.Text = result.ToString();
                }
            }
        }

        protected void btnBack_Click(object sender, EventArgs e) { }
        protected void btnLogout_Click(object sender, EventArgs e) { }
    }
}