using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace TaxiBookingSystem
{
    public partial class RideHistory : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["TaxiDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null)
                Response.Redirect("Login.aspx");

            if (!IsPostBack)
                BindHistory();
        }

        private void BindHistory()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "";
                if (Session["Role"].ToString() == "User")
                    query = "SELECT * FROM Bookings WHERE UserId=@UserId";
                else
                    query = "SELECT * FROM Bookings WHERE DriverId=@DriverId";

                SqlCommand cmd = new SqlCommand(query, con);
                if (Session["Role"].ToString() == "User")
                    cmd.Parameters.AddWithValue("@UserId", Session["UserId"]);
                else
                    cmd.Parameters.AddWithValue("@DriverId", Session["UserId"]);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvHistory.DataSource = dt;
                gvHistory.DataBind();
            }
        }
    }
}
