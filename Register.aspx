<%@ Page Title="Register" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="TaxiBookingSystem.Register" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="form-box">
        <h2 style="text-align:center;">Create Account</h2>

        <asp:TextBox ID="txtName" CssClass="inputbox" runat="server" placeholder="Full Name"></asp:TextBox>
        <asp:TextBox ID="txtMobile" CssClass="inputbox" runat="server" placeholder="Phone Number"></asp:TextBox>
        <asp:TextBox ID="txtEmail" CssClass="inputbox" runat="server" placeholder="Email"></asp:TextBox>
        <asp:TextBox ID="txtPass" CssClass="inputbox" runat="server" TextMode="Password" placeholder="Password"></asp:TextBox>

        <asp:DropDownList ID="ddlRole" CssClass="inputbox" runat="server">
            <asp:ListItem Value="User">User</asp:ListItem>
            <asp:ListItem Value="Driver">Driver</asp:ListItem>
        </asp:DropDownList>

        <asp:Button ID="btnRegister" CssClass="btn" runat="server" Text="Register" OnClick="btnRegister_Click" />
        <asp:Label ID="lblError" runat="server" ForeColor="Red" />

    </div>

</asp:Content>
