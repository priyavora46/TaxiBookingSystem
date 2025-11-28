using System;
using System.Configuration;
using System.Data.SqlClient;

namespace TaxiBookingSystem
{
    public partial class UserPanel : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["TaxiDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null || Session["Role"].ToString() != "User")
                Response.Redirect("Login.aspx");
        }

        protected void btnBook_Click(object sender, EventArgs e)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    string query = "INSERT INTO Bookings (UserId, PickupLocation, DropoffLocation, DateTime, Status) VALUES (@UserId,@Pickup,@Dropoff,@DateTime,'Pending')";
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@UserId", Session["UserId"]);
                        cmd.Parameters.AddWithValue("@Pickup", txtPickup.Text);
                        cmd.Parameters.AddWithValue("@Dropoff", txtDropoff.Text);
                        cmd.Parameters.AddWithValue("@DateTime", txtDateTime.Text);

                        con.Open();
                        cmd.ExecuteNonQuery();
                        con.Close();
                    }
                }
                lblMsg.Text = "Ride booked successfully!";
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Error: " + ex.Message;
            }
        }
        protected void btnHistory_Click(object sender, EventArgs e)
        {
            // Redirect user to RideHistory page
            Response.Redirect("RideHistory.aspx");
        }

    }
}
