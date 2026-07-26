<%@ Page Title="" Language="C#" MasterPageFile="~/Master Pages/Main.Master" AutoEventWireup="true" CodeBehind="LandingPage.aspx.cs" Inherits="GreenThreads.WebForms.LandingPage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="../Content/bootstrap.min.css" rel="stylesheet" />

   <style>
       .carousel-inner {
    width: 100%;
    max-height: 650px; /* Set a maximum height for the carousel */
}

.carousel-item img {
    object-fit: cover; /* Ensure the image covers the area without stretching */
    width: 100%;
    height: 100%; /* Maintain the height to fill the carousel container */
}
body {
    background-color:  #CBC773; 
}

.custom-card {
    background-color: #CBC773; 
    margin: 10px; 
    border: 1px solid #ddd; 
    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1); 
}

.custom-image {
    margin-top: 10px;
    width: 100%; 
    height: 200px; 
    object-fit: cover; 
}

.card-body {
    text-align: center; 
}
.text-section {
    display: flex;
    align-items: center; 
    padding: 20px; 
}

.image-section {
    display: flex;
    align-items: center; 
    justify-content: center;
    padding: 20px; 
}

.img-fluid {
    max-width: 100%; 
    height: auto; 
}

   </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

 <section>
     <div class="row">
            <div id="carouselExampleInterval" class="carousel slide" data-bs-ride="carousel">
                <div class="carousel-inner">
                    <div class="carousel-item active" data-bs-interval="3000">
                 <img src="../Pictures/Boxes.jpg" class="d-block w-100" alt="a" height="600"/>
         
                    </div>
                    <div class="carousel-item" data-bs-interval="3000">
                 <img src="../Pictures/pic-for-landing1.jpg" class="d-block w-100" alt="b"  height="600"/>
                    </div>
                    <div class="carousel-item" data-bs-interval="3000">
                       <img src="../Pictures/Pic-for-Landing2.jpg" class="d-block w-100" alt="c" height="600"/>
                    </div>
                </div>
                <button class="carousel-control-prev" type="button" data-bs-target="#carouselExampleInterval" data-bs-slide="prev">
                    <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                    <span class="visually-hidden">Previous</span>
                </button>
                <button class="carousel-control-next" type="button" data-bs-target="#carouselExampleInterval" data-bs-slide="next">
                    <span class="carousel-control-next-icon" aria-hidden="true"></span>
                    <span class="visually-hidden">Next</span>
                </button>
            </div>
        </div>
 </section> 
   
    <section style="background-color:azure;"> </section>
    <section>
   <div class="row">
            <div class="col-md-3">
                <div class="card custom-card">
                  <img src="../Pictures/Screenshot%20(7).png"  class="card-img-top custom-image" alt="Jeans" />
                    <div class="card-body">
                        <h5 class="card-title">Jeans & Shorts </h5>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card custom-card">
                    <img src="../Pictures/Screenshot%20(21).png" class="card-img-top custom-image" alt="Jacket" />
                    <div class="card-body">
                        <h5 class="card-title">Jackets & Sweaters</h5>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card custom-card">
                     <img src="../Pictures/Tracksuites.jpg" class="card-img-top custom-image" alt="Heels" />
                    <div class="card-body">
                        <h5 class="card-title">Tracksuits</h5>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card custom-card">
                   <img src="../Pictures/Shoes.jpg"  class="card-img-top custom-image" alt="Sneakers" />
                    <div class="card-body">
                        <h5 class="card-title">Shoes</h5>
                    </div>
                </div>
            </div>
       <div class="col-md-3">
                <div class="card custom-card">
                  <img src="../Pictures/Screenshot%20(18).png"  class="card-img-top custom-image" alt="Sneakers" />
                    <div class="card-body">
                        <h5 class="card-title">Dresses & Skirts </h5>
                    </div>
                </div>
            </div>
       <div class="col-md-3">
                <div class="card custom-card">
                  <img src="../Pictures/Shirts.jpg"  class="card-img-top custom-image" alt="Sneakers" />
                    <div class="card-body">
                        <h5 class="card-title">Shirts</h5>
                    </div>
                </div>
            </div>
       <div class="col-md-3">
                <div class="card custom-card">
                  <img src="../Pictures/T-shirts.jpg" class="card-img-top custom-image" alt="Sneakers" />
                    <div class="card-body">
                        <h5 class="card-title">T-shirts & Tops</h5>
                    </div>
                </div>
            </div>
       <div class="col-md-3">
                <div class="card custom-card">
                   <img src="../Pictures/Bags.jpg"  class="card-img-top custom-image" alt="Sneakers" />
                    <div class="card-body">
                        <h5 class="card-title">Bags</h5>
                    </div>
                </div>
            </div>
        </div>
    </section>
    <br />
    <section>
         <div class="row">
            <div class="col-md-6 text-section">
                <h2>Refresh Your Wardrobe and Save!</h2>
<p>Got clothes you no longer wear? <br />
    Turn them into cash by selling on GreenThreads! <br />
    It’s easy, rewarding, and helps the environment.<br />

Looking for great deals? <br />
    Discover stylish, affordable second-hand clothes and find your next favorite piece today.

Sell. Shop. Save. <br /> </p>
                
            </div>
            <div class="col-md-6 image-section">
                <img src="../Pictures/Section%203.png" class="img-fluid" alt="Welcome Image" />
            </div>
        </div>
    

    </section>
</asp:Content>
