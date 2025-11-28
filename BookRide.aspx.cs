using System;
using System.Data.SqlClient;

namespace TaxiBookingSystem
{
    public partial class BookRide : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["TaxiConn"].ConnectionString);

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null || Session["Role"].ToString() != "Customer")
                Response.Redirect("Login.aspx");
        }

        protected void btnBook_Click(object sender, EventArgs e)
        {
            con.Open();
            SqlCommand cmd = new SqlCommand("INSERT INTO Rides (CustomerID, PickupLocation, DropLocation, RideStatus) VALUES (@a,@b,@c,'Pending')", con);
            cmd.Parameters.AddWithValue("@a", Session["UserID"].ToString());
            cmd.Parameters.AddWithValue("@b", txtPickup.Text);
            cmd.Parameters.AddWithValue("@c", txtDrop.Text);
            cmd.ExecuteNonQuery();
            con.Close();

            Response.Write("<script>alert('Ride Booked Successfully! Waiting for Driver.');</script>");
        }
    }
}
