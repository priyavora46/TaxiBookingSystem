<%@ Page Title="Driver Dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="DriverDashboard.aspx.cs" Inherits="TaxiBookingSystem.DriverDashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    
    <style>
        /* General Layout Container */
        .dashboard-container {
            padding: 20px;
            max-width: 1200px;
            margin: 0 auto;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            color: #333;
        }

        /* Heading Style */
        .dashboard-container h2 {
            color: #17202A; /* Dark Grey/Blue */
            border-bottom: 3px solid #FFC107; /* Taxi Yellow Accent */
            padding-bottom: 10px;
            margin-bottom: 30px;
            font-weight: 600;
        }

        /* Message Label Style */
        #<%= lblMsg.ClientID %> {
            font-weight: bold;
            display: block;
            margin-bottom: 15px;
            font-size: 1.1em;
        }

        /* GridView General Styling */
        .dashboard-grid {
            width: 100%;
            border-collapse: collapse;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            border-radius: 6px;
            overflow: hidden; 
            margin-bottom: 30px;
        }

        /* GridView Header Styling (Applied via HeaderStyle) */
        .dashboard-grid th {
            background-color: #333366 !important; /* Dark Blue */
            color: white !important;
            font-weight: bold;
            text-align: left;
            padding: 14px 15px;
        }

        /* GridView Row Styling */
        .dashboard-grid td {
            padding: 12px 15px;
            border-bottom: 1px solid #ddd;
        }

        /* Alternating Row Color (Applied via AlternatingRowStyle) */
        .dashboard-grid tr:nth-child(even) {
            background-color: #f7f7f7;
        }
        
        /* Map Container Styling */
        #map {
            border: 1px solid #ccc;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
            margin-top: 20px;
        }
    </style>

    <div class="dashboard-container">
        
        <h2>Driver Dashboard 🚦</h2>
        <asp:Label ID="lblMsg" runat="server" ForeColor="Green"></asp:Label><br />

        <asp:GridView ID="gvMyRides" runat="server" 
            AutoGenerateColumns="False" 
            GridLines="None"
            CellPadding="10"
            CssClass="dashboard-grid"
            >
            <Columns>
                <asp:BoundField DataField="BookingId" HeaderText="Booking ID" />
                <asp:BoundField DataField="PickupLocation" HeaderText="Pickup" />
                <asp:BoundField DataField="DropoffLocation" HeaderText="Dropoff" />
                <asp:BoundField DataField="DateTime" HeaderText="Date/Time" />
                <asp:BoundField DataField="Status" HeaderText="Status" ItemStyle-Width="100px" />
            </Columns>

            <HeaderStyle BackColor="#333366" ForeColor="White" Font-Bold="True" />
            <RowStyle BackColor="#ffffff" />
            <AlternatingRowStyle BackColor="#f7f7f7" />
        </asp:GridView>

        <div id="map" style="width:100%; height:400px;"></div>

        <link rel="stylesheet" href="https://unpkg.com/leaflet@1.9.4/dist/leaflet.css" />
        <script src="https://unpkg.com/leaflet@1.9.4/dist/leaflet.js"></script>

        <script>
            var map = L.map('map').setView([23.0225, 72.5714], 13);
            L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
                maxZoom: 19,
                attribution: '&copy; OpenStreetMap'
            }).addTo(map);

            // Example: markers for rides dynamically from DB (replace with actual lat/lng)
            var rides = [
                { pickup: [23.0225, 72.5714], dropoff: [23.0345, 72.5800] }
            ];

            rides.forEach(function (ride) {
                L.marker(ride.pickup).addTo(map).bindPopup("Pickup").openPopup();
                L.marker(ride.dropoff).addTo(map).bindPopup("Dropoff").openPopup();
            });
        </script>
    </div>
</asp:Content>