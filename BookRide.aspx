<%@ Page Title="Book Ride" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="BookRide.aspx.cs" Inherits="TaxiBookingSystem.BookRide" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="form-box">
        <h2>Book Your Ride</h2>

        <asp:TextBox ID="txtPickup" runat="server" CssClass="inputbox" placeholder="Pickup Location"></asp:TextBox>

        <asp:TextBox ID="txtDrop" runat="server" CssClass="inputbox" placeholder="Drop Location"></asp:TextBox>

        <asp:Button ID="btnBook" runat="server" Text="Confirm Booking" CssClass="btn" OnClick="btnBook_Click" />

        <asp:Label ID="lblMsg" runat="server" CssClass="msg"></asp:Label>
    </div>

</asp:Content>
