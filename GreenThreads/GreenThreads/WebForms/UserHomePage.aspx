<%@ Page Title="" Language="C#" MasterPageFile="~/Master Pages/UserHomePage.Master" AutoEventWireup="true" CodeBehind="UserHomePage.aspx.cs" Inherits="GreenThreads.WebForms.UserHomePage" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .hero {
    background-image: url('../Pictures/WhatsApp Image 2024-08-10 at 09.18.46.jpeg');
    background-repeat: no-repeat;
    background-position: center center;
    background-size: cover;
    color: #FFF;
    padding: 10em 0 15em 0;
    text-align: center;
    position: relative;
    max-height: 800px;
    padding: 30em 0;
}



.hero h1, .hero p {
    font-family: 'Rose';
}

.hero h1 {
    font-size: 4em; /* Adjust this value to make the heading larger */
}

.hero p {
    font-size: 2em; /* Adjust this value to make the paragraph text larger */
}

.hero .mission-statement {
    font-size: 0.6em; /* Adjust this value to make the mission statement text larger */
    margin: 1em auto; /* Center the mission statement */
}

.content-background {
            background-color: #E6E6E6; /* Set your desired background color for the content page */
        }




.how-it-works-container {
    display: flex;
    justify-content: space-between;
    align-items: center;
    background-color: #B0BEC5;
    padding: 20px;
    margin-bottom: 0px;
}

    .how-it-works-container .container {
        display: flex;
        align-items: center;
    }

    .how-it-works-container .left-content {
        flex: 1;
        margin-right: auto; /* Pushes content to the left */
    }

    .how-it-works-container .right-content {
        flex: 1;
        display: flex;
        justify-content: flex-end;
        margin-left: auto; /* Pushes content to the right */
    }

.video {
    max-width: 100%; /* Ensure the video scales with its container */
    height: auto;
    max-height: 300px; /* Limit the height of the video if needed */
}

/* Testimonials Section */
.testimonials {
    position: relative;
    padding: 2em 0;
    color: white; /* Ensure the text is white for better visibility */
    text-align: center;
}

    .testimonials::before {
        content: "";
        position: absolute;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        background-image: url('../Pictures/pexels-shvetsa-4672485.jpeg'); /* Add your background image */
        background-size: cover;
        opacity: 0.3; /* Adjust this value to make the overlay darker or lighter */
        z-index: 1;
    }

    .testimonials::after {
        content: "";
        position: absolute;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        background: rgba(0, 0, 0, 0.5); /* Black overlay with 50% opacity */
        z-index: 2;
    }

    .testimonials .container {
        position: relative;
        z-index: 3;
    }

.testimonial-slider {
    text-align: center;
}

    .testimonial-slider blockquote {
        font-style: italic;
        margin: 0 auto;
        max-width: 600px;
    }

.round-button {
    background-color: #CBC773;
    color: white; /* White text */
    border: none; /* Remove default border */
    border-radius: 25px; /* Round corners */
    padding: 5px 10px; /* Adjust padding to make the button smaller */
    text-align: center; /* Center the text */
    text-decoration: none; /* Remove underline */
    display: inline-block; /* Inline-block element */
    font-size: 14px; /* Adjust font size to make the text smaller */
    cursor: pointer; /* Add a pointer cursor on hover */
}

    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <!-- Hero Section -->
    <section id="home" class="hero">
        <div class="container">
            <h1>Join the Sustainable Fashion Movement</h1>
            <p>Donate and Purchase Second-Hand Clothes with Ease.</p>
            <div class="mission-statement">
                <p>At GreenThreads, our mission is to promote sustainable fashion by making it easy for you to donate, exchange, and purchase second-hand clothes. We believe in reducing waste and supporting ethical fashion choices to create a greener future for everyone.</p>
            </div>
            <div class="round-button">
                <asp:Button ID="Button1" runat="server" Text="Donate Now!" CssClass="round-button" OnClick="Button1_Click"  />
            </div>
        </div>
    </section>
    
    <!-- how it works section-->
    <section id="how-it-works" class="how-it-works-container">
        <div class="container">
            <div class="left-content">
                <h2>How It Works</h2>
                <p><strong>Upload Clothes:</strong> List items you’re ready to give up.</p>
                <p><strong>Browse and Request:</strong> Explore thousands of clothes, shoes, and accessories and request items you love.</p>
                <p><strong>Complete Transac tions:</strong> Once your request is accepted, pay a transaction fee plus shipping costs. If you are selling drop items at your nearest pep.</p>
                <p><strong>Enjoy Sustainable Fashion:</strong> Receive your items and enjoy a more sustainable wardrobe!</p>
            </div>

            <div class="right-content">
                <video class="video" autoplay loop muted>
                    <source src="../Pictures/4146203-uhd_3840_2160_25fps.mp4" type="video/mp4" />
                    
                    Your browser does not support the video tag.
           
                </video>
            </div>
        </div>
    </section>
    <!--Reviews Section -->
    <section id="testimonials" class="testimonials">
        <div class="container">
            <h2>Reviews</h2>
            <div class="testimonial-slider">
                <blockquote>
                    <p>"Green Threads made it easy for me to donate clothes I no longer need and find new ones without spending a fortune."</p>
                    <cite>— Thando</cite>
                </blockquote>
                <blockquote>
                    <p>"I love the concept of sustainable fashion and Green Threads has made it accessible and fun."</p>
                    <cite>— Sheilla</cite>
                </blockquote>
            </div>
        </div>
    </section>
</asp:Content>
