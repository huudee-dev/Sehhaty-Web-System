using System;
using System.Data.SqlClient;

namespace SehatyApp
{
    public partial class PatientDetails : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadPatientDetails();
            }
        }

        private void LoadPatientDetails()
        {
            string connectionString = @"Server=LAPTOP-EVFRQGGE\SQLEXPRESS;Database=SehatyDB;Trusted_Connection=True;";

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                conn.Open();
                string query = @"SELECT TOP 1 FullName, NationalID, Phone, Gender, DateOfBirth FROM Patients ORDER BY PatientID DESC";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            lblName.Text = reader["FullName"].ToString();
                            lblNationalId.Text = reader["NationalID"].ToString();
                            lblPhone.Text = reader["Phone"] != DBNull.Value ? reader["Phone"].ToString() : "-";
                            lblGender.Text = reader["Gender"] != DBNull.Value ? reader["Gender"].ToString() : "-";

                            if (reader["DateOfBirth"] != DBNull.Value)
                            {
                                DateTime dob = Convert.ToDateTime(reader["DateOfBirth"]);
                                int age = DateTime.Now.Year - dob.Year;
                                if (DateTime.Now < dob.AddYears(age)) age--;
                                lblAge.Text = age.ToString() + " سنة";
                            }
                        }
                    }
                }
            }
        }
    }
}