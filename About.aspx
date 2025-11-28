<%@ Page Title="About" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="TaxiBookingSystem.About" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    
    <style>
        /* --- Base Layout --- */
        .about-container {
            max-width: 900px;
            margin: 40px auto;
            padding: 40px;
            background-color: #ffffff;
            border-radius: 12px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.08);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            color: #333;
        }

        /* --- Heading & Title --- */
        .about-container h2 {
            text-align: center;
            font-size: 2.5em;
            color: #17202A; /* Dark Blue */
            margin-bottom: 5px;
        }
        .about-container .tagline {
            text-align: center;
            font-size: 1.1em;
            color: #FFC107; /* Taxi Yellow Accent */
            font-weight: 600;
            margin-bottom: 40px;
        }

        /* --- Content Sections --- */
        .section {
            margin-bottom: 40px;
            padding: 20px 0;
            border-bottom: 1px solid #eee;
        }
        .section:last-child {
            border-bottom: none;
        }
        .section h3 {
            color: #333366; /* Deep Blue for section headers */
            font-size: 1.8em;
            margin-bottom: 15px;
            border-left: 4px solid #007bff;
            padding-left: 10px;
        }
        .section p {
            font-size: 1.1em;
            line-height: 1.7;
            color: #555;
        }
        .section ul {
            list-style: none;
            padding: 0;
        }
        .section ul li {
            padding: 8px 0;
            font-size: 1.1em;
            color: #444;
            border-bottom: 1px dashed #eee;
        }
        .section ul li:before {
            content: '✔';
            color: #28a745; /* Green checkmark */
            font-weight: bold;
            display: inline-block; 
            width: 1em;
            margin-left: -1em;
        }
        
        /* --- New Styling for Tech Stack (List layout) --- */
        .tech-list {
            display: flex;
            flex-wrap: wrap;
            padding: 0;
            list-style: none;
            justify-content: space-between;
        }
        .tech-list li {
            width: 48%; /* Two columns */
            margin-bottom: 10px;
            font-weight: 500;
            padding: 10px;
            border: 1px solid #eee;
            border-radius: 5px;
            background-color: #f9f9f9;
        }
        .tech-list li strong {
            color: #007bff;
            font-weight: 700;
        }
        
        /* --- Call to Action Button --- */
        .cta-button {
            display: block;
            width: 300px;
            margin: 30px auto 0 auto;
            text-align: center;
            padding: 15px;
            background-color: #FFC107; /* Bright Yellow/Taxi */
            color: #17202A;
            text-decoration: none;
            font-size: 1.2em;
            font-weight: 700;
            border-radius: 8px;
            transition: background-color 0.3s, transform 0.2s;
            box-shadow: 0 4px 8px rgba(0,0,0,0.15);
        }
        .cta-button:hover {
            background-color: #ff9800;
            transform: translateY(-2px);
        }
    </style>

    <div class="about-container">
        
        <h2>About Our Service</h2>
        <div class="tagline">Your Fast, Reliable, and Secure Travel Companion.</div>

        <div class="section">
            <h3>Our Mission 🎯</h3>
            <p>
                The **Taxi Booking System** was built to simplify urban transportation. We connect
                passengers with professional drivers quickly and efficiently, using smart routing 
                and real-time tracking to ensure your journey is as smooth as possible. Our focus 
                is on automating the entire ride-hailing workflow, from initial request to final dropoff.
            </p>
            

[Image of taxi on a digital map with GPS tracking lines]

        </div>
        
        <div class="section">
            <h3>Why Choose Us? ✨</h3>
            <p>We prioritize transparency, safety, and speed. Here's what sets us apart:</p>
            <ul>
                <li>Seamless booking process via the user panel.</li>
                <li>Real-time driver assignment and status updates.</li>
                <li>Integrated **Leaflet/OpenStreetMap** for accurate pick-up and drop-off locations.</li>
                <li>Dedicated driver dashboard for efficient trip management.</li>
                <li>Secure data handling and communication between users and drivers.</li>
            </ul>
        </div>
        
        <div class="section">
            <h3>Our Technology Stack ⚙️</h3>
            <p>
                The system is built on a robust and scalable architecture, ensuring high availability
                and rapid performance for both drivers and passengers.
            </p>
            <ul class="tech-list">
                <li><strong>Front-End:</strong> ASP.NET Web Forms, HTML5, CSS3, JavaScript.</li>
                <li><strong>Back-End Logic:</strong> C# (Code-Behind).</li>
                <li><strong>Database:</strong> SQL Server (or similar relational database).</li>
                <li><strong>Mapping:</strong> LeafletJS (Open Source) with OpenStreetMap/Nominatim services.</li>
            </ul>
        </div>

        <div class="section">
            <h3>Safety & Reliability 🛡️</h3>
            <p>
                Your safety is paramount. Every ride is tracked, and all bookings are logged 
                securely. Whether you're a daily commuter or a late-night traveler, you can 
                rely on our system for dependable service, 24 hours a day.
            </p>
        </div>
        
        <div style="text-align: center; margin-top: 40px;">
            <h3>Ready to Ride?</h3>
            <p style="font-size: 1.2em; color: #444;">
                Book your first ride today and experience the difference in speed and convenience.
            </p>
            <a href="UserPanel.aspx" class="cta-button">Book a Ride Now!</a>
        </div>
    </div>

</asp:Content>