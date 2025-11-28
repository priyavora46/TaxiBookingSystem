<%@ Page Title="Ride History" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="RideHistory.aspx.cs" Inherits="TaxiBookingSystem.RideHistory" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <style>
        /* General Layout Container */
        .history-panel-container {
            padding: 20px;
            max-width: 1200px;
            margin: 0 auto;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            color: #333;
        }

        /* Heading Style */
        .history-panel-container h2 {
            color: #17202A; /* Dark Grey/Blue */
            border-bottom: 3px solid #FFC107; /* Taxi Yellow Accent */
            padding-bottom: 10px;
            margin-bottom: 30px;
            font-weight: 600;
        }

        /* GridView General Styling */
        .history-grid {
            width: 100%;
            border-collapse: collapse;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            border-radius: 6px;
            overflow: hidden; /* Ensures borders/shadows apply nicely */
            margin-bottom: 30px;
        }

        /* GridView Header Styling (Applied via HeaderStyle) */
        .history-grid th {
            background-color: #333366 !important; /* Dark Blue */
            color: white !important;
            font-weight: bold;
            text-align: left;
            padding: 14px 15px;
            border-right: 1px solid #444; /* Small separator for headers */
        }
        .history-grid th:last-child {
            border-right: none;
        }

        /* GridView Row Styling */
        .history-grid td {
            padding: 12px 15px;
            border-bottom: 1px solid #ddd;
        }

        /* Alternating Row Color (Applied via AlternatingRowStyle) */
        .history-grid tr:nth-child(even) {
            background-color: #f7f7f7;
        }
        
        /* Highlight Status based on text (requires C# code, but we set a class) */
        /* For example: if status is 'Completed' */
        .status-completed {
            font-weight: bold;
            color: #28a745; /* Green */
        }
        /* For example: if status is 'Canceled' */
        .status-canceled {
            font-weight: bold;
            color: #dc3545; /* Red */
        }
        /* For example: if status is 'Pending' */
        .status-pending {
            font-weight: bold;
            color: #ffc107; /* Yellow */
        }

        /* Map Container Styling */
        #map {
            border: 1px solid #ccc;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
            margin-top: 20px;
        }
    </style>

    <div class="history-panel-container">
        
        <h2>Ride History 🗺️</h2>
        
        <asp:GridView ID="gvHistory" runat="server" 
            AutoGenerateColumns="False" 
            CssClass="history-grid" 
            GridLines="None"
            CellPadding="10">
            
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

            // Example history markers (NOTE: In a real app, this data would come from the server/C# code)
            var rides = [
                { pickup: [23.0225, 72.5714], dropoff: [23.0345, 72.5800] },
                { pickup: [23.0100, 72.5550], dropoff: [23.0250, 72.5650] }
            ];

            rides.forEach(function (r) {
                L.marker(r.pickup, { icon: L.divIcon({ className: 'map-marker pickup-marker' }) }).addTo(map).bindPopup("Pickup");
                L.marker(r.dropoff, { icon: L.divIcon({ className: 'map-marker dropoff-marker' }) }).addTo(map).bindPopup("Dropoff");
            });

            // Re-center map to fit all markers if present (better UX)
            if (rides.length > 0) {
                var bounds = [];
                rides.forEach(r => {
                    bounds.push(r.pickup);
                    bounds.push(r.dropoff);
                });
                if (bounds.length > 0) {
                    map.fitBounds(bounds, { padding: [50, 50] });
                }
            }
        </script>
    </div>
</asp:Content>