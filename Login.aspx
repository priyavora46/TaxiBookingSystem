<%@ Page Title="Login" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="TaxiBookingSystem.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    
    <div style="padding: 30px; border: 1px solid #ddd; border-radius: 8px; max-width: 400px; 
                margin: 50px auto; box-shadow: 0 4px 8px rgba(0,0,0,0.1); 
                font-family: Arial, sans-serif; background-color: #fff;">

        <h2 style="color: #333366; text-align: center; margin-bottom: 20px;">Login</h2>

        <asp:Label ID="lblError" runat="server" ForeColor="Red" 
                   style="font-weight: bold; display: block; text-align: center; margin-bottom: 15px;">
        </asp:Label>

        <!-- Email -->
        <div style="margin-bottom: 15px;">
            <span style="display: inline-block; width: 100px; font-weight: bold; color: #555;">Email:</span>
            <asp:TextBox ID="txtEmail" runat="server" 
                         style="padding: 10px; border: 1px solid #ccc; border-radius: 4px; 
                                width: calc(100% - 110px); box-sizing: border-box;">
            </asp:TextBox>
        </div>

        <!-- Password -->
        <div style="margin-bottom: 25px;">
            <span style="display: inline-block; width: 100px; font-weight: bold; color: #555;">Password:</span>
            <asp:TextBox ID="txtPass" runat="server" TextMode="Password" 
                         style="padding: 10px; border: 1px solid #ccc; border-radius: 4px; 
                                width: calc(100% - 110px); box-sizing: border-box;">
            </asp:TextBox>
        </div>

        <!-- Login Button (Yellow / Light Orange) -->
        <asp:Button ID="btnLogin" runat="server" Text="Login" OnClick="btnLogin_Click"
            style="width: 100%; background-color: #ffb84d; color: black; padding: 12px; 
                   border: none; border-radius: 4px; cursor: pointer; font-size: 18px; 
                   transition: 0.3s;"
        />

        <!-- Register Link -->
        <asp:HyperLink ID="lnkRegister" runat="server" NavigateUrl="Register.aspx"
            style="display:block; text-align:center; margin-top:20px; font-size:16px; 
                   color:#ff8c00; text-decoration:none; font-weight:bold;">
            Not registered? Create an account
        </asp:HyperLink>

    </div>

</asp:Content>
