using System;
using System.Configuration;
using System.Data.SqlClient;

namespace TaxiBookingSystem
{
    public partial class Contact : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["TaxiDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                lblFormMsg.Text = string.Empty;
            }
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            // 1️⃣ Basic Input Validation
            if (string.IsNullOrWhiteSpace(txtName.Text) ||
                string.IsNullOrWhiteSpace(txtEmail.Text) ||
                string.IsNullOrWhiteSpace(txtSubject.Text) ||
                string.IsNullOrWhiteSpace(txtMessage.Text))
            {
                lblFormMsg.Text = "🔴 Please fill in all fields.";
                lblFormMsg.ForeColor = System.Drawing.Color.Red;
                return;
            }

            // Simple email validation
            if (!txtEmail.Text.Contains("@") || !txtEmail.Text.Contains("."))
            {
                lblFormMsg.Text = "🔴 Please enter a valid email address.";
                lblFormMsg.ForeColor = System.Drawing.Color.Red;
                return;
            }

            // 2️⃣ Insert into Database
            try
            {
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    string query = @"
                        INSERT INTO ContactInquiries 
                        (SubmitterName, SubmitterEmail, Subject, Message) 
                        VALUES (@Name, @Email, @Subject, @Message)";

                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@Name", txtName.Text.Trim());
                    cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                    cmd.Parameters.AddWithValue("@Subject", txtSubject.Text.Trim());
                    cmd.Parameters.AddWithValue("@Message", txtMessage.Text.Trim());

                    con.Open();
                    cmd.ExecuteNonQuery();
                    con.Close();
                }

                // 3️⃣ Success message and clear form
                lblFormMsg.Text = "✅ Thank you! Your message has been submitted successfully.";
                lblFormMsg.ForeColor = System.Drawing.Color.Green;

                txtName.Text = "";
                txtEmail.Text = "";
                txtSubject.Text = "";
                txtMessage.Text = "";
            }
            catch (Exception ex)
            {
                lblFormMsg.Text = $"🛑 Error: {ex.Message}";
                lblFormMsg.ForeColor = System.Drawing.Color.Red;
            }
        }
    }
}
