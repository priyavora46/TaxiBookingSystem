using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Globalization;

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
                // 1. Convert dd/MM/yyyy HH:mm format → SQL datetime
                DateTime bookingDate;
                if (!DateTime.TryParseExact(
                        txtDateTime.Text.Trim(),
                        "dd/MM/yyyy HH:mm",
                        CultureInfo.InvariantCulture,
                        DateTimeStyles.None,
                        out bookingDate))
                {
                    lblMsg.Text = "❌ Invalid date format! Use: dd/MM/yyyy HH:mm";
                    lblMsg.ForeColor = System.Drawing.Color.Red;
                    return;
                }

                using (SqlConnection con = new SqlConnection(connStr))
                {
                    string query = @"INSERT INTO Bookings
                                    (UserId, PickupLocation, DropoffLocation, [DateTime], Status)
                                     VALUES (@UserId, @Pickup, @Dropoff, @DateTime, 'Pending')";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@UserId", Session["UserId"]);
                        cmd.Parameters.AddWithValue("@Pickup", txtPickup.Text.Trim());
                        cmd.Parameters.AddWithValue("@Dropoff", txtDropoff.Text.Trim());
                        cmd.Parameters.AddWithValue("@DateTime", bookingDate);

                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                lblMsg.Text = "✔ Ride booked successfully!";
                lblMsg.ForeColor = System.Drawing.Color.Green;
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Error: " + ex.Message;
                lblMsg.ForeColor = System.Drawing.Color.Red;
            }
        }

        protected void btnHistory_Click(object sender, EventArgs e)
        {
            Response.Redirect("RideHistory.aspx");
        }
    }
}
