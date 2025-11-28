using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace TaxiBookingSystem
{
    public partial class DriverPanel : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["TaxiDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null || Session["Role"].ToString() != "Driver")
                Response.Redirect("Login.aspx");

            if (!IsPostBack)
                BindRides();
        }

        private void BindRides()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT * FROM Bookings WHERE DriverId IS NULL OR DriverId=@DriverId";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@DriverId", Session["UserId"]);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvRides.DataSource = dt;
                gvRides.DataBind();
            }
        }

        protected void gvRides_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int bookingId = Convert.ToInt32(e.CommandArgument);
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "";
                if (e.CommandName == "Accept")
                    query = "UPDATE Bookings SET DriverId=@DriverId, Status='Accepted' WHERE BookingId=@BookingId";
                else if (e.CommandName == "Complete")
                    query = "UPDATE Bookings SET Status='Completed' WHERE BookingId=@BookingId AND DriverId=@DriverId";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@DriverId", Session["UserId"]);
                cmd.Parameters.AddWithValue("@BookingId", bookingId);

                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }
            BindRides();
            lblMsg.Text = "Updated successfully!";
        }

        protected void btnDashboard_Click(object sender, EventArgs e)
        {
            if (Session["Role"] != null && Session["Role"].ToString() == "Driver")
                Response.Redirect("DriverDashboard.aspx");
            else
                lblMsg.Text = "Access denied!";
        }
    }
}
