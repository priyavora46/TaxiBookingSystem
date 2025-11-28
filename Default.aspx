<%@ Page Title="Home" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="TaxiBookingSystem.Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    
    <style>
        /* --- Global Variables and Reset --- */
        :root {
            --primary-color: #007bff; /* Deep Blue */
            --primary-hover: #0056b3;
            --secondary-color: #ffc107; /* Accent Yellow/Orange */
            --light-bg: #f7f7f7; 
            --dark-text: #333;
            --light-text: #666;
            --border-color: #e9ecef;
        }

        body {
            font-family: 'Poppins', sans-serif; 
            line-height: 1.6;
            color: var(--dark-text);
            margin: 0;
            padding: 0;
        }

        /* --- Typography and Headings --- */
        .section h2 {
            text-align: center;
            color: var(--dark-text);
            margin-bottom: 50px;
            font-size: 2.5rem;
            font-weight: 700;
            position: relative;
            padding-bottom: 10px;
        }
        .section h2::after {
            content: '';
            display: block;
            width: 60px;
            height: 4px;
            background-color: var(--primary-color);
            margin: 10px auto 0;
            border-radius: 2px;
        }
        h3 {
            color: var(--primary-color);
            font-weight: 600;
        }

        /* --- General Sections --- */
        .section {
            padding: 80px 20px;
        }

        /* --- Hero Section - Focus on Booking --- */
        .hero-section {
            /* Replace 'city-taxi-bg.jpg' with your actual image path in the Content folder */
            background: linear-gradient(rgba(0, 0, 0, 0.6), rgba(0, 0, 0, 0.6)), url('Content/city-taxi-bg.jpg') no-repeat center center; 
            background-size: cover;
            background-position: center top;
            color: white;
            padding: 120px 20px 80px; 
            text-align: center;
        }

        .hero-section h1 {
            font-size: 3.8rem;
            margin-bottom: 10px;
            font-weight: 700;
            text-shadow: 1px 1px 3px rgba(0,0,0,0.4);
        }

        .hero-section p {
            font-size: 1.35rem;
            max-width: 800px;
            margin: 0 auto 40px;
            font-weight: 300;
        }

        /* Booking Form Area Styles */
        .booking-box {
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 15px 30px rgba(0, 0, 0, 0.2);
            max-width: 1000px;
            margin: 40px auto 0;
            display: grid;
            grid-template-columns: repeat(4, 1fr); /* 4 columns for form fields */
            gap: 15px;
        }

        /* Adjust layout for smaller screens */
        @media (max-width: 992px) {
            .booking-box {
                grid-template-columns: 1fr 1fr;
            }
        }
        @media (max-width: 576px) {
            .booking-box {
                grid-template-columns: 1fr;
            }
        }

        .booking-input-group {
            position: relative;
        }

        .form-icon {
            position: absolute;
            top: 50%;
            left: 15px;
            transform: translateY(-50%);
            color: var(--primary-color);
            font-size: 1rem;
            z-index: 10; /* Ensure icon is above textbox */
        }

        .asp-textbox {
            padding: 15px 15px 15px 45px;
            border: 1px solid var(--border-color);
            border-radius: 6px;
            width: 100%;
            box-sizing: border-box;
            font-size: 1rem;
            color: var(--dark-text);
            background-color: var(--light-bg);
        }

        .btn-primary {
            /* Main CTA button style */
            background-color: var(--primary-color); 
            border: none;
            color: white !important; /* Important for ASP.NET control styling */
            padding: 15px 25px;
            font-size: 1.1rem;
            font-weight: 600;
            border-radius: 6px;
            cursor: pointer;
            transition: background-color 0.3s;
            text-decoration: none;
            line-height: 1.5;
            height: auto;
            width: 100%;
            margin-top: 0;
            align-self: center;
        }

        .btn-primary:hover {
            background-color: var(--primary-hover);
        }

        /* --- Why Choose Us (Feature Grid) --- */
        .feature-grid {
            display: flex;
            justify-content: center;
            gap: 30px;
            flex-wrap: wrap;
            margin-top: 40px;
        }

        .feature-card {
            width: 300px;
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05); 
            text-align: center;
            border: 1px solid var(--border-color);
            transition: box-shadow 0.3s, transform 0.3s;
        }

        .feature-card:hover {
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
            transform: translateY(-5px);
        }

        .section-icon {
            font-size: 3rem; 
            color: var(--primary-color); 
            margin-bottom: 15px;
            display: block;
        }
        .feature-card h3 {
            color: var(--dark-text);
            margin-top: 10px;
            font-size: 1.4rem;
        }

        /* --- How It Works --- */
        .step-item {
            width: 270px; 
            text-align: center;
            padding: 20px;
        }

        .step-number {
            font-size: 3rem;
            font-weight: 700;
            color: var(--secondary-color);
            line-height: 1;
            margin-bottom: 10px;
            display: block;
        }

        /* --- Dashboard Features --- */
        .dashboard-container {
            display: flex;
            justify-content: center;
            gap: 40px;
            flex-wrap: wrap;
        }
        .dashboard-card {
            width: 450px;
            background: white;
            padding: 35px;
            border-radius: 10px;
            box-shadow: 0 0 15px rgba(0,0,0,.08);
            border-left: 5px solid var(--secondary-color);
        }

        .dashboard-card h3 {
            text-align: center;
            color: var(--dark-text);
            font-size: 1.6rem;
            margin-bottom: 20px;
        }

        .dashboard-card ul {
            list-style: none;
            padding: 0;
            margin: 0;
        }

        .dashboard-card li {
            padding: 12px 0;
            border-bottom: 1px dashed var(--border-color);
            color: var(--light-text);
            font-size: 1.1rem;
            text-align: left;
        }
        .dashboard-card li:last-child {
            border-bottom: none;
        }

        /* --- CTA Section --- */
        .cta-button {
             background-color: var(--secondary-color) !important;
             color: var(--dark-text) !important;
             padding: 18px 50px !important;
             font-size: 1.2rem !important;
        }
        .cta-button:hover {
            background-color: #e0a800 !important;
        }
    </style>

    <div class="hero-section">
        <h1>Fast & Safe Taxi Booking</h1>
        <p>Your reliable travel partner. Quick pick-up and affordable fares, guaranteed.</p>
        
        <div class="booking-box">
            <div class="booking-input-group">
                <i class="fas fa-map-marker-alt form-icon"></i>
                <asp:TextBox ID="txtPickupLocation" runat="server" CssClass="asp-textbox" placeholder="Pickup Location"></asp:TextBox>
            </div>
            <div class="booking-input-group">
                <i class="fas fa-flag form-icon"></i>
                <asp:TextBox ID="txtDropoffLocation" runat="server" CssClass="asp-textbox" placeholder="Drop-off Location"></asp:TextBox>
            </div>
             <div class="booking-input-group">
                <i class="fas fa-calendar-alt form-icon"></i>
                <asp:TextBox ID="txtDate" runat="server" CssClass="asp-textbox" placeholder="Date/Time"></asp:TextBox>
            </div>
            <asp:Button ID="btnSearchAndBook" runat="server" Text="BOOK NOW" CssClass="btn-primary" PostBackUrl="~/Login.aspx" />
        </div>
        

        <a href="Register.aspx" style="margin-top: 25px; display: block; color: white; font-weight: 500;">
            New User? <span style="color: var(--secondary-color); text-decoration: underline;">**Register Here**</span>
        </a>
    </div>

    <div class="section" style="background:var(--light-bg);">
        <h2>Why Choose Our Service</h2>

        <div class="feature-grid">

            <div class="feature-card">
                <i class="fas fa-star section-icon"></i> 
                <h3>Verified Drivers</h3>
                <p style="color:var(--light-text);">Every driver is background-checked and highly rated for your peace of mind.</p>
            </div>

            <div class="feature-card">
                <i class="fas fa-tachometer-alt section-icon"></i> 
                <h3>Real-Time Tracking</h3>
                <p style="color:var(--light-text);">Track your ride's location and ETA live on the map from your device.</p>
            </div>

            <div class="feature-card">
                <i class="fas fa-road section-icon"></i> 
                <h3>24/7 Availability</h3>
                <p style="color:var(--light-text);">Our fleet is available round-the-clock, every day, for all your needs.</p>
            </div>

        </div>
    </div>

    <div class="section" style="background:white;">
        <h2>How To Book A Taxi</h2>

        <div class="feature-grid">
            <div class="step-item">
                <span class="step-number">1</span> 
                <i class="fas fa-location-arrow section-icon"></i> 
                <h3>Choose Route</h3>
                <p>Input your start and end points to see the estimated fare.</p>
            </div>

            <div class="step-item">
                <span class="step-number">2</span>
                <i class="fas fa-mobile-alt section-icon"></i>
                <h3>Get Confirmation</h3>
                <p>Receive an instant booking confirmation with driver details.</p>
            </div>

            <div class="step-item">
                <span class="step-number">3</span>
                <i class="fas fa-handshake section-icon"></i>
                <h3>Enjoy the Trip</h3>
                <p>Your taxi arrives promptly. Pay cash or online and enjoy the ride.</p>
            </div>
        </div>
    </div>

    <div class="section" style="background:var(--light-bg);">
        <h2>System Dashboards</h2>

        <div class="dashboard-container">

            <div class="dashboard-card">
                <h3>User Panel</h3>
                <ul>
                    <li><i class="fas fa-circle-check" style="color:#28a745; margin-right: 10px;"></i> Instant Booking & Pre-scheduling</li>
                    <li><i class="fas fa-circle-check" style="color:#28a745; margin-right: 10px;"></i> Live Ride Tracking & Safety Features</li>
                    <li><i class="fas fa-circle-check" style="color:#28a745; margin-right: 10px;"></i> Detailed Ride History & Invoicing</li>
                    <li><i class="fas fa-circle-check" style="color:#28a745; margin-right: 10px;"></i> Driver Rating and Feedback System</li>
                </ul>
            </div>

            <div class="dashboard-card">
                <h3>Driver Panel</h3>
                <ul>
                    <li><i class="fas fa-circle-check" style="color:#28a745; margin-right: 10px;"></i> Real-Time Request Acceptance</li>
                    <li><i class="fas fa-circle-check" style="color:#28a745; margin-right: 10px;"></i> GPS Navigation & Route Optimization</li>
                    <li><i class="fas fa-circle-check" style="color:#28a745; margin-right: 10px;"></i> Total Earnings & Commission Reports</li>
                    <li><i class="fas fa-circle-check" style="color:#28a745; margin-right: 10px;"></i> Manage Availability and Status</li>
                </ul>
            </div>
        </div>
    </div>

    <div class="section" style="text-align:center;">
        <h2 style="margin-bottom: 20px;">Book Your Ride Today!</h2>
        <p style="font-size:1.2rem; color:var(--light-text); margin-bottom: 30px;">Click the button below to log in and start your journey instantly.</p>
        <asp:Button ID="btnBookNowFinal" runat="server" Text="BOOK YOUR RIDE NOW" CssClass="btn-primary cta-button" PostBackUrl="~/Login.aspx" />
    </div>

</asp:Content>