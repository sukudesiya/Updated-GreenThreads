<%@ Page Title="" Language="C#" MasterPageFile="~/Master Pages/UserHomePage.Master" AutoEventWireup="true" CodeBehind="Features.aspx.cs" Inherits="GreenThreads.WebForms.Features" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    
   <style>
       /* New Section Styles */
.intro-section {
    display: flex;
    justify-content: space-between; /* Ensures items are evenly spaced */
    align-items: center;
    background-color: #f9f9f9;
    padding: 1em 0;
}

    .intro-section .intro-text h2 {
        font-size: 1.5em;
        margin-bottom: 0.5em;
    }

    .intro-section .intro-text p {
        font-size: 1.2em;
        line-height: 1.6;
        margin-bottom: 1.5em;
    }

    .intro-section .intro-text h3 {
        font-size: 1.2em; /* Adjust this value to change the font size of the headings */
        margin-bottom: 0.5em;
    }

    .intro-section .intro-text a {
        background-color: #28a745;
        border: none;
        color: white;
        padding: 0.75em 1.5em;
        text-align: center;
        text-decoration: none;
        display: inline-block;
        font-size: 1.2em;
        cursor: pointer;
        border-radius: 0.25em;
    }

    .intro-section img {
        max-width: 500px;
        height: auto;
        border-radius: 8px;
        margin: 1em;
    }

.separator {
    border-left: 5px solid #B0BEC5; /* Adjust the thickness and color */
    height: 400px; /* Adjust the height percentage */
    margin: 0 2em; /* Adjust the margin to ensure it's properly positioned */
}

   </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <!-- Features Section -->
    <section id="intro" class="intro-section">
        <img src="../Pictures/WhatsApp%20Image%202024-08-08%20at%2011.25.13.jpeg" />
        <div class="separator"></div>
        <div class="intro-text">
            <h2>Features</h2>
            <h3>Donate</h3>
            <p>Give your gently used clothes a second life by donating them to our platform. Your donations help those in need and reduce textile waste.</p>
            <h3>Purchase</h3>
            <p>Buy high-quality, second-hand clothes at affordable prices. Support sustainable fashion and look great doing it.</p>

        </div>


    </section>
</asp:Content>
