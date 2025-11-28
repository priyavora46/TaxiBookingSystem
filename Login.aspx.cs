using System;
using System.Configuration;
using System.Data.SqlClient;
using WebGrease.Activities;

namespace TaxiBookingSystem
{
    public partial class Login : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["TaxiDB"].ConnectionString;

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    string query = "SELECT UserId, Role FROM Users WHERE Email=@Email AND Password=@Password";
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@Email", txtEmail.Text);
                        cmd.Parameters.AddWithValue("@Password", txtPass.Text);

                        con.Open();
                        SqlDataReader dr = cmd.ExecuteReader();
                        if (dr.Read())
                        {
                            Session["UserId"] = dr["UserId"];
                            Session["Role"] = dr["Role"];
                            if (dr["Role"].ToString() == "User")
                                Response.Redirect("UserPanel.aspx");
                            else
                                Response.Redirect("DriverPanel.aspx");
                        }
                        else
                        {
                            lblError.Text = "Invalid credentials!";
                        }
                        con.Close();
                    }
                }
            }
            catch (Exception ex)
            {
                lblError.Text = "Error: " + ex.Message;
            }
        }
    }
}
