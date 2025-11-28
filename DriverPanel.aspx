<%@ Page Title="Driver Panel" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="DriverPanel.aspx.cs" Inherits="TaxiBookingSystem.DriverPanel" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    
    <style>
        /* Container Styling */
        .driver-panel-container {
            padding: 20px;
            max-width: 1000px;
            margin: 0 auto;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        /* Heading Styling */
        .driver-panel-container h2 {
            color: #17202A; /* Dark Grey/Blue */
            border-bottom: 3px solid #FFC107; /* Taxi Yellow Accent */
            padding-bottom: 10px;
            margin-bottom: 25px;
            font-weight: 600;
        }

        /* Message Label Styling */
        #<%= lblMsg.ClientID %> {
            font-weight: bold;
            display: block;
            margin-bottom: 15px;
            font-size: 1.1em;
        }

        /* GridView General Styling */
        .driver-grid {
            width: 100%;
            border-collapse: collapse;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
            border-radius: 6px;
            overflow: hidden; /* Ensures borders/shadows apply nicely */
        }

        /* GridView Header Styling (Applied via HeaderStyle) */
        .driver-grid th {
            background-color: #333366 !important; /* Dark Blue */
            color: white !important;
            font-weight: bold;
            text-align: left;
            padding: 12px 15px;
        }

        /* GridView Row Styling */
        .driver-grid td {
            padding: 10px 15px;
            border-bottom: 1px solid #ddd;
        }

        /* Alternating Row Color (Applied via AlternatingRowStyle) */
        .driver-grid tr:nth-child(even) {
            background-color: #f7f7f7;
        }

        /* Button General Styling */
        .driver-grid .btn-action {
            padding: 6px 12px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 0.9em;
            transition: background-color 0.3s;
            color: white; /* Default text color for buttons */
        }

        /* Accept Button Specific Styling */
        .btn-accept {
            background-color: #28a745; /* Green */
        }
        .btn-accept:hover {
            background-color: #218838;
        }

        /* Complete Button Specific Styling */
        .btn-complete {
            background-color: #007bff; /* Blue */
            margin-left: 5px;
        }
        .btn-complete:hover {
            background-color: #0056b3;
        }

        /* Dashboard Button Styling */
        .btn-dashboard {
            background-color: #6c757d; /* Grey */
            color: white;
            padding: 10px 15px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 1em;
            text-decoration: none;
            display: inline-block;
            margin-top: 20px;
            transition: background-color 0.3s;
        }
        .btn-dashboard:hover {
            background-color: #5a6268;
        }
    </style>

    <div class="driver-panel-container">
        
        <h2>Driver Panel</h2>
        <asp:Label ID="lblMsg" runat="server" ForeColor="Green"></asp:Label><br />

        <asp:GridView ID="gvRides" runat="server" 
            AutoGenerateColumns="False" 
            OnRowCommand="gvRides_RowCommand" 
            GridLines="None"
            CellPadding="10"
            CssClass="driver-grid" 
            HeaderStyle-CssClass="driver-grid-header"
            RowStyle-CssClass="driver-grid-row"
            AlternatingRowStyle-CssClass="driver-grid-alt-row">
            
            <Columns>
                <asp:BoundField DataField="BookingId" HeaderText="Booking ID" />
                <asp:BoundField DataField="PickupLocation" HeaderText="Pickup" />
                <asp:BoundField DataField="DropoffLocation" HeaderText="Dropoff" />
                <asp:BoundField DataField="DateTime" HeaderText="Date/Time" />
                <asp:BoundField DataField="Status" HeaderText="Status" />

                <asp:ButtonField Text="Accept" CommandName="Accept" ButtonType="Button" 
                    ControlStyle-CssClass="btn-action btn-accept" 
                />
                <asp:ButtonField Text="Complete" CommandName="Complete" ButtonType="Button" 
                    ControlStyle-CssClass="btn-action btn-complete" 
                />
            </Columns>
            
            <HeaderStyle BackColor="#333366" ForeColor="White" Font-Bold="True" />
            <RowStyle BackColor="#ffffff" />
            <AlternatingRowStyle BackColor="#f7f7f7" />

        </asp:GridView>

        <br />
        <asp:Button ID="btnDashboard" runat="server" Text="Go to Dashboard" OnClick="btnDashboard_Click" CssClass="btn-dashboard" />

    </div>
</asp:Content>