using System;
using System.IO;
using System.Net;
using System.Web.Script.Serialization;

namespace TaxiBookingSystem
{
    public class GeoHelper
    {
        public static double[] GetCoordinates(string address)
        {
            string url = $"https://nominatim.openstreetmap.org/search?q={Uri.EscapeDataString(address)}&format=json&limit=1";
            HttpWebRequest request = (HttpWebRequest)WebRequest.Create(url);
            request.UserAgent = "TaxiBookingSystemApp";

            try
            {
                using (HttpWebResponse response = (HttpWebResponse)request.GetResponse())
                {
                    StreamReader reader = new StreamReader(response.GetResponseStream());
                    string json = reader.ReadToEnd();
                    var serializer = new JavaScriptSerializer();
                    dynamic data = serializer.Deserialize<dynamic>(json);

                    if (data.Length > 0)
                    {
                        double lat = double.Parse(data[0]["lat"]);
                        double lon = double.Parse(data[0]["lon"]);
                        return new double[] { lat, lon };
                    }
                }
            }
            catch
            {
                return new double[] { 23.0225, 72.5714 }; // Default fallback (Ahmedabad)
            }
            return new double[] { 23.0225, 72.5714 };
        }
    }
}
