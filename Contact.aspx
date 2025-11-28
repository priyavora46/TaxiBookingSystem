<%@ Page Title="Contact Us" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="TaxiBookingSystem.Contact" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <style>
        /* --- Base Layout --- */
        .contact-container {
            max-width: 1000px;
            margin: 40px auto;
            padding: 20px;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            color: #333;
        }

        /* --- Title & Heading --- */
        .contact-container h2 {
            text-align: center;
            font-size: 2.2em;
            color: #17202A;
            border-bottom: 3px solid #FFC107; /* Taxi Yellow Accent */
            padding-bottom: 10px;
            margin-bottom: 30px;
            font-weight: 600;
        }

        /* --- Two-Column Layout for Info and Form --- */
        .contact-flex {
            display: flex;
            flex-wrap: wrap; /* Allows columns to stack on small screens */
            gap: 30px;
            margin-bottom: 40px;
        }

        .contact-info, .contact-form {
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.05);
            background-color: #ffffff;
        }

        .contact-info {
            flex: 1; /* Takes equal space with form */
            min-width: 300px;
        }

        .contact-form {
            flex: 2; /* Takes twice the space of info column */
            min-width: 300px;
        }

        /* --- Contact Info Styling --- */
        .contact-info p {
            font-size: 1.05em;
            line-height: 1.8;
            margin-bottom: 20px;
        }
        .contact-info i {
            color: #FFC107; /* Bright Yellow/Taxi */
            font-size: 1.1em;
            width: 25px; /* Aligns icons */
        }
        .contact-info strong {
            color: #17202A;
            font-weight: 700;
        }

        /* --- Form Styling --- */
        .form-group {
            margin-bottom: 20px;
        }
        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #555;
        }
        .form-group input[type="text"],
        .form-group input[type="email"],
        .form-group textarea {
            width: 100%;
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 6px;
            box-sizing: border-box;
            font-size: 1em;
            transition: border-color 0.3s;
        }
        .form-group textarea {
            resize: vertical;
            min-height: 120px;
        }
        .form-group input:focus,
        .form-group textarea:focus {
            border-color: #007bff;
            outline: none;
        }

        /* --- Submit Button --- */
        #<%= btnSubmit.ClientID %> {
            width: 100%;
            padding: 12px;
            background-color: #007bff; /* Blue */
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 1.1em;
            font-weight: 600;
            cursor: pointer;
            transition: background-color 0.3s;
        }
        #<%= btnSubmit.ClientID %>:hover {
            background-color: #0056b3;
        }

        /* --- Map Styling --- */
        .map-iframe {
            width: 100%;
            height: 350px;
            border-radius: 12px;
            border: 1px solid #ddd;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.05);
        }
    </style>
    
    <div class="contact-container">
        
        <h2>Get In Touch</h2>

        <div class="contact-flex">
            
            <div class="contact-info">
                <h3>Contact Details 📞</h3>
                <p>
                    We're here to help! Whether you have a question about booking, need driver support, 
                    or want to report an issue, our team is available 24/7.
                </p>

                <p>
                    <i class="fa-solid fa-building"></i> 
                    <strong>Company:</strong> TaxiBooking Services
                </p>

                <p>
                    <i class="fa-solid fa-location-dot"></i> 
                    <strong>Address:</strong> Opp. City Bus Stand, Ahmedabad, Gujarat, India
                </p>
                
                <p>
                    <i class="fa-solid fa-phone"></i> 
                    <strong>Phone:</strong> +91 98765 43210
                </p>

                <p>
                    <i class="fa-solid fa-envelope"></i> 
                    <strong>Email:</strong> support@taxibooking.com
                </p>

                <p>
                    <i class="fa-solid fa-clock"></i> 
                    <strong>Hours:</strong> Mon - Sun • 24/7 Service
                </p>
            </div>
            
            <div class="contact-form">
                <h3>Send Us a Message 📧</h3>
                <asp:Label ID="lblFormMsg" runat="server" ForeColor="Blue" style="margin-bottom: 15px; display: block; font-weight: bold;"></asp:Label>

                <div class="form-group">
                    <label for="<%= txtName.ClientID %>">Your Name</label>
                    <asp:TextBox ID="txtName" runat="server" placeholder="Enter your full name"></asp:TextBox>
                </div>
                
                <div class="form-group">
                    <label for="<%= txtEmail.ClientID %>">Email Address</label>
                    <asp:TextBox ID="txtEmail" runat="server" TextMode="Email" placeholder="e.g., yourname@example.com"></asp:TextBox>
                </div>
                
                <div class="form-group">
                    <label for="<%= txtSubject.ClientID %>">Subject</label>
                    <asp:TextBox ID="txtSubject" runat="server" placeholder="Brief subject of your inquiry"></asp:TextBox>
                </div>
                
                <div class="form-group">
                    <label for="<%= txtMessage.ClientID %>">Message</label>
                    <asp:TextBox ID="txtMessage" runat="server" TextMode="MultiLine" placeholder="Type your detailed message here..."></asp:TextBox>
                </div>

                <asp:Button ID="btnSubmit" runat="server" Text="Send Message" OnClick="btnSubmit_Click" />
            </div>
            
        </div>

        <iframe class="map-iframe"
            src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3682.383754803558!2d72.571362214273!3d23.030357462863987"
            allowfullscreen=""
            loading="lazy"
            title="Our Location on Map">
        </iframe>
    </div>

</asp:Content>