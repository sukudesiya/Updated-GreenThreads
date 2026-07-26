<%@ Page Title="" Language="C#" MasterPageFile="~/Master Pages/Main.Master" AutoEventWireup="true" CodeBehind="Selling.aspx.cs" Inherits="GreenThreads.WebForms.Selling" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
     <link href="../Content/bootstrap.min.css" rel="stylesheet" />
    <style>
        /* General Styles */
body {
    background-color: #D3D3D3;
    font-family: Arial, sans-serif;
}

/* Container Styles */
.container {
    display: flex;
    flex-wrap: wrap;
    gap: 20px;
    background-color:  #CBC773;
    padding: 20px;
    border: 5px solid #81A469;
    border-radius: 10px;
    box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
    max-width: 1000px;
    margin: 0 auto;
}

/* Form Container and Items */
.form-container {
    display: flex;
    flex-wrap: wrap;
    gap: 20px;
    width: 100%;
}

.flex-item {
    flex: 1 1 45%;
    min-width: 280px;
}

/* Form Group Styles */
.form-group.d-flex {
    display: flex;
    justify-content: space-between;
    align-items: center;
}

/* Label Styles */
.form-label {
  font-weight: bold;
    margin-bottom: 0px; /* Adjust this value */
    display: block;
    font-size: 14px;
}

.form-label1 {
    font-weight: bold;
    margin-bottom: 1px;
    display: block;
    font-size: 14px;
}

/* Form Control Styles */
.form-control {
    margin-bottom: 10px;
    padding: 10px;
    border-radius: 5px;
    border: 1px solid #ccc;
    width: 100%;
    box-sizing: border-box;
}

/* Textbox and Dropdown Styles */
.style-txt {
    height: 40px;
    padding: 8px;
    border-radius: 5px;
    background-color: #f9f9f9;
    font-size: 14px;
    border: 1px solid #ddd;
    width: 100%;
}

    .styled-textbox ml-3 {
        margin-top: 20px;
    }
/* Description Box */
.styled-textbox {
   height: 100px; /* Keep the height larger as required */
    padding: 10px;
    border: 1px solid #ddd;
    border-radius: 5px;
    background-color: #f8f9fa;
    font-size: 14px;
    box-sizing: border-box;
    width: 100%;
    vertical-align: top; /* Align the top of the box with others */
}

    .styled-textbox ml-3{

    }
    /* Button Styles */
    .btn {
        padding: 12px 20px;
        font-size: 16px;
        border-radius: 5px;
        cursor: pointer;
    }

.btn-secondary {
    background-color: #6c757d;
    color: white;
    border: none;
}

.btn-success {
    background-color: #28a745;
    color: white;
    border: none;
}

.btn:hover {
    opacity: 0.9;
}

/* Image Styles */
.img-thumbnail {
    max-width: 100%;
    height: auto;
    display: block;
    margin: 10px auto;
    border-radius: 5px;
    border: 1px solid #ccc;
}

/* File Upload Styles */
.form-control-file {
    padding: 10px;
    border-radius: 5px;
    border: 1px solid #ccc;
    background-color: #f8f9fa;
}

/* Date Label Styles */
.form-label.ml-2 {
    margin-left: 10px;
}

/* Button Container Styles */
.form-group.d-flex.justify-content-between {
    gap: 20px;
}
.custom-sell-button {
    width: 120px; /* You can adjust this value as per your requirements */
}

    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <section>
       <div class="container mt-4">
            <h2 class="mb-4">Sell Your Item</h2>
            <div class="form-container d-flex flex-wrap gap-4">
                
                <div class="form-group flex-item">
                    <asp:Label ID="LabelItemName" runat="server" Text="Item Name" CssClass="form-label"></asp:Label>
                    <asp:TextBox ID="TextBoxItemName" runat="server" CssClass="form-control style-txt"></asp:TextBox>
                </div>
                <div class="form-group flex-item">
                    <asp:Label ID="LabelSize" runat="server" Text="Size " CssClass="form-label"></asp:Label>
                    <asp:TextBox ID="TextBoxSize" runat="server" CssClass="form-control style-txt"></asp:TextBox>
                </div>
                <div class="form-group flex-item">
                    <asp:Label ID="LabelCategory" runat="server" Text="Category" CssClass="form-label"></asp:Label>
                    <asp:DropDownList ID="DropDownListCategory" runat="server" CssClass="form-control style-txt">
                        <asp:ListItem Text="Select Category" Value=""></asp:ListItem>
                        <asp:ListItem Text="Jeans/Shorts" Value="Clothing"></asp:ListItem>
                        <asp:ListItem Text="Jackets/Sweaters" Value="Shoes"></asp:ListItem>
                        <asp:ListItem Text="Dresses/Skirts" Value="Accessories"></asp:ListItem>
                        <asp:ListItem Text="T-shirts/Tops" Value="Clothing"></asp:ListItem>
                        <asp:ListItem Text="Tracksuits" Value="Shoes"></asp:ListItem>
                        <asp:ListItem Text="Shirts" Value="Accessories"></asp:ListItem>
                        <asp:ListItem Text="Bags" Value="Shoes"></asp:ListItem>
                        <asp:ListItem Text="Shoes" Value="Accessories"></asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="form-group flex-item">
                    <asp:Label ID="LabelColor" runat="server" Text="Color " CssClass="form-label"></asp:Label>
                    <asp:TextBox ID="TextBoxColor" runat="server" CssClass="form-control style-txt"></asp:TextBox>
                </div>
                <div class="form-group flex-item">
                    <asp:Label ID="LabelCondition" runat="server" Text="Condition" CssClass="form-label"></asp:Label>
                    <asp:DropDownList ID="DropDownList2" runat="server" CssClass="form-control style-txt">
                        <asp:ListItem Text="Select Condition" Value=""></asp:ListItem>
                        <asp:ListItem Text="New" Value="New"></asp:ListItem>
                        <asp:ListItem Text="Like New" Value="Like New"></asp:ListItem>
                        <asp:ListItem Text="Used" Value="Used"></asp:ListItem>
                    </asp:DropDownList>
                </div>
               <div class="form-group flex-item">
                    <asp:Label ID="LabelPrice" runat="server" Text="Price" CssClass="form-label"></asp:Label>
                    <asp:TextBox ID="TextBoxPrice" runat="server" CssClass="form-control style-txt"></asp:TextBox>
                </div>

                <div class="form-group flex-item">
                    <asp:Label ID="LabelDescription" runat="server" Text="Description" CssClass="form-label"></asp:Label>
                    <asp:TextBox ID="TextBoxDescription" runat="server" TextMode="MultiLine" CssClass="form-control styled-textbox"></asp:TextBox>
                </div>

                <div class="form-group flex-item">
                    <asp:Label ID="LabelUploadPicture" runat="server" Text="Upload Picture:" CssClass="form-label"></asp:Label>
                    <asp:FileUpload ID="FileUploadControl" runat="server" CssClass="form-control-file"/>
                </div>

             <div class="form-group flex-item d-flex justify-content-start align-items-center">
                    <asp:Label ID="LabelDate" runat="server" Text="Date:" CssClass="form-label"></asp:Label>
                    <asp:Label ID="LabelDateValue" runat="server" CssClass="form-label ml-2" Text='<%# DateTime.Now.ToString("MMMM dd, yyyy") %>' />
                </div>

                <!-- Button Section with proper alignment -->
                <div class="form-group w-100 d-flex justify-content-between mt-4">
                    <div class="align-self-start">
                        <asp:Button ID="CancelButton" runat="server" Text="Cancel" CssClass="btn btn-secondary w-100" OnClick="CancelButton_Click" />
                    </div>
                    <div class="align-self-end">
                       <asp:Button ID="SellButton" runat="server" Text="Sell" CssClass="btn btn-success custom-sell-button" OnClick="SellButton_Click" />
                        
                    </div>
                </div>
            </div>
        
            </div>
        </section>
</asp:Content>