<%@ Page Title="" Language="C#" MasterPageFile="~/Master Pages/UserHomePage.Master" AutoEventWireup="true" CodeBehind="AboutUs.aspx.cs" Inherits="GreenThreads.WebForms.AboutUs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
<style>
    .about-us-image {
    width: auto;
    max-height: 500px; /* Adjust this value to control the maximum height */
    margin-right: 5em; /* Space between the image and the text */
}
.content-background {
        background-color: #E6E6E6;
}

.about-us-content {
    max-width: 600px;
    text-align: left;

}

    .about-us-content h1 {
        font-size: 2em;
        margin-bottom: 0.5em;
    }

    .about-us-content p {
        font-size: 1em;
        line-height: 1.6;
        margin: 0 auto;
        max-width: 800px;
    }

.about-us .mission, .about-us .vision, .about-us .values {
    background: rgba(0, 0, 0, 0.7); /* Dark overlay */
    padding: 2em;
    margin: 2em 0;
    border-radius: 8px;
}

.about-us .section-title {
    font-size: 2em;
    margin-bottom: 1em;
}

.about-us-container {
    display: flex;
    align-items: center;
    padding: 2em;
}
/* stats part*/

.statistics {
    padding: 2em;
    background-color: #f0f0f0; /* Light gray background for contrast */
    margin-top: 2em;
    border-radius: 8px;
    text-align: left;
}

    .statistics h2 {
        font-size: 2em;
        margin-bottom: 0.5em;
    }

    .statistics p, .statistics ul {
        font-size: 1.2em; /* Adjust this value to change the font size */
        line-height: 1.6;
        margin-bottom: 1.5em;
    }

    .statistics ul {
        list-style-type: disc;
        padding-left: 2em;
    }

    .statistics li {
        margin-bottom: 0.5em;
    }

    .statistics h3 {
        font-size: 1.8em;
        margin-top: 1em;
        margin-bottom: 0.5em;
    }
/* Fancy Statistics Section */
.fancy-statistics {
    background-color: #98d56e; /* Green background */
    color: #fff;
    padding: 2em;
    border-radius: 8px;
    text-align: center;
    margin-top: 2em;
}

    .fancy-statistics h2 {
        font-size: 2.5em;
        margin-bottom: 1em;
    }

    .fancy-statistics p {
        font-size: 1.3em;
        margin-bottom: 2em;
    }

.stat-item {
    display: inline-block;
    margin: 1em 2em;
    text-align: center;
}

    .stat-item .icon {
        margin-bottom: 0.5em;
    }

    .stat-item h3 {
        font-size: 1.8em;
        margin-bottom: 0.5em;
    }

.stat-value {
    font-size: 2.5em;
    font-weight: bold;
}

</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <section>
        <!-- Image Section -->
        <div class="about-us-container">
            <img src="../Pictures/WhatsApp%20Image%202024-08-08%20at%2011.25.18.jpeg" alt="about us image" class="about-us-image" />
            <div class="about-us-content">
                <h1>About Us</h1>
                <p>At GreenThreads, we are passionate about making fashion sustainable and accessible for everyone. Our platform allows you to donate, exchange, and purchase second-hand clothes, all while promoting eco-friendly practices and reducing waste.  We aim to reduce textile waste and support ethical fashion choices for a greener future. We envision a world where fashion is sustainable and accessible for everyone. A world where clothes are reused and recycled, and the fashion industry operates in harmony with the environment. We value sustainability, community, and transparency. We believe in making a positive impact on the environment and society by promoting responsible fashion choices and supporting ethical practices.</p>
            </div>
        </div>
    </section>

    <section>
        <div class="statistics">
            <h2>Why Donate and Buy Second-Hand Clothes?</h2>
            <p>Donating and buying second-hand clothes have numerous environmental and social benefits:</p>
            <ul>
                <li>Reduces the amount of textile waste that ends up in landfills, which release harmful toxins into the environment.</li>
                <li>Supports sustainable fashion practices by promoting the reuse and recycling of clothing.</li>
                <li>Helps reduce the demand for new clothing production, which often involves environmentally damaging processes.</li>
                <li>Provides affordable clothing options for people in need, fostering a sense of community and support.</li>
            </ul>
            <h3>The Environmental Impact</h3>
            <p>In developing countries, a significant amount of clothing waste is exported to landfills, where it decomposes and releases harmful chemicals into the soil and water. These toxins can cause severe environmental damage, affecting both human health and local ecosystems. Additionally, the dyes and chemicals that are used to treat clothing can build up and can end up contaminating nearby groundwater and soils. By donating and purchasing second-hand clothes, we can help mitigate these negative impacts and promote a healthier planet.</p>
            <p>Websites like GreenThreads play a crucial role in this effort by providing a platform for people to exchange, donate, and buy second-hand clothes, contributing to a more sustainable and eco-friendly fashion industry.</p>

            <!-- Fancy Statistics Section -->
            <div class="fancy-statistics">
                <h2>Sustainability</h2>
                <p>Each time an item is shared on GreenThreads, this helps reduce textile waste in landfills, decreases the demand for new clothing production, conserves resources, and minimizes environmental impact. Additionally, these platforms provide affordable clothing options, supporting community and fostering eco-friendly practices. Learn how much waste textiles make up, how much new clothing is produced each year, and how much of clothes get recycled to new garments.</p>
                <div class="stat-item">
                    <div class="icon">
                        <svg width="50" height="50" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                            <path d="M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2zm1 17.93c-3.95.49-7.44-2.54-7.93-6.49-.22-1.78.1-3.53.82-5.07L15 15v1c0 2.21-1.79 4-4 4v1.93zM12.7 4.2C13.37 4.07 14.05 4 14.75 4c3.31 0 6 2.69 6 6 0 .7-.07 1.38-.2 2.05l-8.55-8.55C11.62 4.1 12.32 4.06 13 4.05V4c.23 0 .46.02.7.05L12.7 4.2z" fill="#fff" />
                        </svg>
                    </div>
                    <h3>Waste</h3>
                    <p class="stat-value">7%</p>
                </div>
                <div class="stat-item">
                    <div class="icon">
                        <svg width="50" height="50" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                            <path d="M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2zm1 17.93c-3.95.49-7.44-2.54-7.93-6.49-.22-1.78.1-3.53.82-5.07L15 15v1c0 2.21-1.79 4-4 4v1.93zM12.7 4.2C13.37 4.07 14.05 4 14.75 4c3.31 0 6 2.69 6 6 0 .7-.07 1.38-.2 2.05l-8.55-8.55C11.62 4.1 12.32 4.06 13 4.05V4c.23 0 .46.02.7.05L12.7 4.2z" fill="#fff" />
                        </svg>
                    </div>
                    <h3>New Clothing</h3>
                    <p class="stat-value">80 and 100 billion</p>
                </div>
                <div class="stat-item">
                    <div class="icon">
                        <svg width="50" height="50" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                            <path d="M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2zm1 17.93c-3.95.49-7.44-2.54-7.93-6.49-.22-1.78.1-3.53.82-5.07L15 15v1c0 2.21-1.79 4-4 4v1.93zM12.7 4.2C13.37 4.07 14.05 4 14.75 4c3.31 0 6 2.69 6 6 0 .7-.07 1.38-.2 2.05l-8.55-8.55C11.62 4.1 12.32 4.06 13 4.05V4c.23 0 .46.02.7.05L12.7 4.2z" fill="#fff" />
                        </svg>
                    </div>
                    <h3>Recycle</h3>
                    <p class="stat-value">1%</p>
                </div>
            </div>
        </div>

    </section>
</asp:Content>
