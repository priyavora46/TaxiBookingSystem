<%@ Page Title="User Panel" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="UserPanel.aspx.cs" Inherits="TaxiBookingSystem.UserPanel" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    
    <style>
        /* General Layout Container */
        .user-panel-container {
            padding: 20px;
            max-width: 1000px;
            margin: 0 auto;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            color: #333;
        }

        /* Heading Style */
        .user-panel-container h2 {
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

        /* Form Input Group Layout */
        .form-group {
            margin-bottom: 15px;
            display: flex; /* Use flexbox for alignment */
            align-items: center;
        }
        
        /* Input Label Styling */
        .form-group span {
            display: inline-block;
            width: 100px; /* Fixed width for alignment */
            font-weight: 500;
            color: #555;
        }

        /* Textbox Styling */
        .form-group input[type="text"] {
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 4px;
            flex-grow: 1; /* Allows textbox to take remaining width */
            max-width: 300px;
            box-sizing: border-box;
            transition: border-color 0.3s;
        }
        .form-group input[type="text"]:focus {
            border-color: #007bff;
            outline: none;
        }

        /* Button General Styling */
        .btn-base {
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 1em;
            font-weight: 600;
            transition: background-color 0.3s;
            margin-right: 10px; /* Separator for multiple buttons */
        }

        /* Book Ride Button (Primary Action) */
        #<%= btnBook.ClientID %> {
            background-color: #007bff; /* Blue */
            color: white;
        }
        #<%= btnBook.ClientID %>:hover {
            background-color: #0056b3;
        }
        
        /* View History Button (Secondary Action) */
        #<%= btnHistory.ClientID %> {
            background-color: #6c757d; /* Grey */
            color: white;
        }
        #<%= btnHistory.ClientID %>:hover {
            background-color: #5a6268;
        }

        /* Map Container Styling */
        #map {
            border: 1px solid #ccc;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
            margin-top: 20px;
        }
    </style>

    <div class="user-panel-container">
        
        <h2>User Panel</h2>
        <asp:Label ID="lblMsg" runat="server" ForeColor="Green"></asp:Label><br />
        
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
            <asp:TextBox ID="txtDateTime" runat="server"></asp:TextBox>
        </div>
        
        <div class="form-group" style="margin-bottom: 30px;">
            <span style="width: 100px;"></span> <asp:Button ID="btnBook" runat="server" Text="Book Ride" OnClick="btnBook_Click" CssClass="btn-base" />
        </div>

        <div id="map" style="width:100%; height:400px;"></div>

        <link rel="stylesheet" href="https://unpkg.com/leaflet@1.9.4/dist/leaflet.css"
          integrity="sha256-o9N1jM2QJ3xgQkLr1PMW1ZfZNL8wz8e2H6W3RZ6Pa6w=" crossorigin=""/>
        <script src="https://unpkg.com/leaflet@1.9.4/dist/leaflet.js"
          integrity="sha256-o9N1jM2QJ3xgQkLr1PMW1ZfZNL8wz8e2H6W3RZ6Pa6w=" crossorigin=""></script>

        <script>
            // ... (Your existing JavaScript remains here)
            var map = L.map('map').setView([23.0225, 72.5714], 13); // Default: Ahmedabad

            L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
                maxZoom: 19,
                attribution: '&copy; <a href="https://www.openstreetmap.org/copyright">OpenStreetMap</a>'
            }).addTo(map);

            function addMarkers(pickup, dropoff) {
                // Clear existing markers before adding new ones
                map.eachLayer(function (layer) {
                    if (layer instanceof L.Marker) {
                        map.removeLayer(layer);
                    }
                });

                if (pickup) {
                    L.marker(pickup).addTo(map).bindPopup("Pickup Location").openPopup();
                }
                if (dropoff) {
                    L.marker(dropoff).addTo(map).bindPopup("Dropoff Location").openPopup();
                }
            }

            function geocodeAddress(address, callback) {
                fetch(`https://nominatim.openstreetmap.org/search?format=json&q=${encodeURIComponent(address)}`)
                    .then(res => res.json())
                    .then(data => {
                        if (data && data.length > 0) {
                            callback([parseFloat(data[0].lat), parseFloat(data[0].lon)]);
                        } else {
                            document.getElementById('<%= lblMsg.ClientID %>').innerText = "Warning: Address not found: " + address;
                            document.getElementById('<%= lblMsg.ClientID %>').style.color = "orange";
                            callback(null);
                        }
                    });
            }

            // Using the client IDs for event binding
            document.getElementById('<%= btnBook.ClientID %>').addEventListener('click', function (e) {
                // Prevent the ASP.NET postback initially to run geocoding
                // Note: The C# click event will only fire after this script completes IF you don't call e.preventDefault()

                var pickupAddr = document.getElementById('<%= txtPickup.ClientID %>').value;
                var dropAddr = document.getElementById('<%= txtDropoff.ClientID %>').value;
                
                // Only run geocoding if addresses are entered
                if (pickupAddr || dropAddr) {
                    e.preventDefault(); // Stop the postback if we are doing geocoding

                    geocodeAddress(pickupAddr, function (pickupCoord) {
                        geocodeAddress(dropAddr, function (dropCoord) {
                            addMarkers(pickupCoord, dropCoord);
                            if (pickupCoord) map.setView(pickupCoord, 13);
                            
                            // If successful, allow the postback to proceed for the C# code
                            if (pickupCoord && dropCoord) {
                                // Programmatically click the button again to trigger the C# event
                                document.getElementById('<%= btnBook.ClientID %>').removeEventListener('click', arguments.callee);
                                document.getElementById('<%= btnBook.ClientID %>').click();
                            }
                        });
                    });
                }
            });
        </script>
        
        <asp:Button ID="btnHistory" runat="server" Text="View Ride History" OnClick="btnHistory_Click" CssClass="btn-base" style="margin-top: 20px;" />
    </div>
</asp:Content>