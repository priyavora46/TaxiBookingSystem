using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace TaxiBookingSystem
{
    public partial class DriverDashboard : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["TaxiDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null || Session["Role"].ToString() != "Driver")
                Response.Redirect("Login.aspx");

            if (!IsPostBack)
                BindMyRides();
        }

        private void BindMyRides()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT * FROM Bookings WHERE DriverId=@DriverId";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@DriverId", Session["UserId"]);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvMyRides.DataSource = dt;
                gvMyRides.DataBind();
            }
        }
    }
}
