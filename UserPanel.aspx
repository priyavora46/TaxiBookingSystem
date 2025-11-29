<%@ Page Title="User Panel" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeBehind="UserPanel.aspx.cs"
    Inherits="TaxiBookingSystem.UserPanel" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <style>
        .user-panel-container {
            padding: 20px;
            max-width: 1000px;
            margin: 0 auto;
        }
        h2 {
            border-bottom: 3px solid #FFC107;
            padding-bottom: 10px;
            margin-bottom: 25px;
            font-weight: 600;
        }
        #<%= lblMsg.ClientID %> {
            font-weight: bold;
            font-size: 1.1em;
        }
        .form-group {
            margin-bottom: 15px;
            display: flex;
            align-items: center;
        }
        .form-group span {
            width: 100px;
        }
        .form-group input[type="text"] {
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 4px;
            flex-grow: 1;
            max-width: 300px;
        }
        .btn-base {
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-weight: 600;
            margin-right: 10px;
        }
        #<%= btnBook.ClientID %> {
            background-color: #FFB300;
        }
        #<%= btnHistory.ClientID %> {
            background-color: #6c757d;
            color: white;
        }
    </style>

    <div class="user-panel-container">

        <h2>User Panel</h2>

        <asp:Label ID="lblMsg" runat="server" ForeColor="Green"></asp:Label><br /><br />

        <div class="form-group">
            <span>Pickup:</span>
            <asp:TextBox ID="txtPickup" runat="server"></asp:TextBox>
        </div>

        <div class="form-group">
            <span>Dropoff:</span>
            <asp:TextBox ID="txtDropoff" runat="server"></asp:TextBox>
        </div>

        <div class="form-group">
            <span>DateTime:</span>
            <asp:TextBox ID="txtDateTime" runat="server" placeholder="dd/MM/yyyy HH:mm"></asp:TextBox>
        </div>

        <div class="form-group" style="margin-bottom: 30px;">
            <span></span>
            <asp:Button ID="btnBook" runat="server" Text="Book Ride"
                CssClass="btn-base" OnClick="btnBook_Click" />
        </div>

        <div id="map" style="width:100%; height:400px; border:1px solid #ccc;"></div>

        <!-- Leaflet -->
        <link rel="stylesheet"
           href="https://unpkg.com/leaflet@1.9.4/dist/leaflet.css" />
        <script src="https://unpkg.com/leaflet@1.9.4/dist/leaflet.js"></script>

        <script>

            // Init map
            var map = L.map('map').setView([23.0225, 72.5714], 13);

            L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
                maxZoom: 19
            }).addTo(map);

            function addMarkers(pickup, dropoff) {
                map.eachLayer(function (layer) {
                    if (layer instanceof L.Marker) map.removeLayer(layer);
                });

                if (pickup) L.marker(pickup).addTo(map).bindPopup("Pickup");
                if (dropoff) L.marker(dropoff).addTo(map).bindPopup("Dropoff");
            }

            function geocodeAddress(address, callback) {
                fetch(`https://nominatim.openstreetmap.org/search?format=json&q=${encodeURIComponent(address)}`)
                    .then(res => res.json())
                    .then(data => {
                        if (data && data.length > 0) {
                            callback([parseFloat(data[0].lat), parseFloat(data[0].lon)]);
                        } else {
                            document.getElementById('<%= lblMsg.ClientID %>').innerText =
                                "Address not found: " + address;
                            document.getElementById('<%= lblMsg.ClientID %>').style.color = "orange";
                            callback(null);
                        }
                    });
            }

            // FIXED — No preventDefault()
            document.getElementById('<%= btnBook.ClientID %>').addEventListener('click', function () {

                var pickup = document.getElementById('<%= txtPickup.ClientID %>').value.trim();
                var drop = document.getElementById('<%= txtDropoff.ClientID %>').value.trim();

                if (!pickup || !drop) return;  // Allow postback

                // Geocode but DO NOT block postback
                geocodeAddress(pickup, function (p) {
                    geocodeAddress(drop, function (d) {
                        addMarkers(p, d);
                        if (p) map.setView(p, 13);
                    });
                });

                // ASP.NET postback continues normally
            });

        </script>

        <asp:Button ID="btnHistory" runat="server" Text="View Ride History"
            CssClass="btn-base" OnClick="btnHistory_Click" />

    </div>

</asp:Content>
