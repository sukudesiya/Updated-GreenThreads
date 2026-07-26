<%@ Page Title="Checkout" Language="C#" MasterPageFile="~/Master Pages/Main.Master" AutoEventWireup="true" CodeBehind="Payment.aspx.cs" Inherits="GreenThreads.WebForms.Payment" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 0;
        }

        .container {
            display: flex;
            justify-content: center;
            max-width: 500px;
            margin: 50px auto;
            padding: 20px;
            background-color: white;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            border-radius: 8px;
        }

        .checkout-form {
            width: 60%;
            padding: 20px;
        }

        .order-summary {
            width: 35%;
            padding: 20px;
            background-color: #f9f9f9;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }

        h2 {
            color: #81A469;
            margin-bottom: 20px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            margin-bottom: 5px;
            color: #333;
        }

        .form-group input {
            width: calc(100% - 22px);
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }

        .form-group-half {
            display: flex;
            justify-content: space-between;
        }

        .form-group-half .form-group {
            width: 48%;
        }

        .place-order-button {
            background-color: #81A469;
            color: white;
            border: none;
            padding: 15px;
            font-size: 16px;
            border-radius: 5px;
            width: 100%;
            cursor: pointer;
        }

        .place-order-button:hover {
            background-color: #6a9459;
        }

        .order-summary h3 {
            color: #333;
            margin-bottom: 10px;
        }

        .order-summary table {
            width: 100%;
            border-collapse: collapse;
        }

        .order-summary th, .order-summary td {
            text-align: left;
            padding: 10px;
            border-bottom: 1px solid #ddd;
        }

        .order-summary th {
            color: #81A469;
        }

        .order-summary td:last-child {
            text-align: right;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container">
        <div class="checkout-form">
            <h2>Checkout</h2>
            <div class="form-group">
                <label for="cardHolder">Card Holder</label>
                <asp:TextBox ID="cardHolder" runat="server" CssClass="form-control" required="true" placeholder="Enter your name"></asp:TextBox>
            </div>
            <div class="form-group">
                <label for="cardNumber">Card Number</label>
                <asp:TextBox ID="cardNumber" runat="server" CssClass="form-control" required="true" placeholder="1234567890123456"></asp:TextBox>
            </div>
            <div class="form-group-half">
                <div class="form-group">
                    <label for="cvv">CVV</label>
                    <asp:TextBox ID="cvv" runat="server" CssClass="form-control" required="true" placeholder="123"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label for="expiryDate">Expire Date</label>
                    <asp:TextBox ID="expiryDate" runat="server" CssClass="form-control" TextMode="Date" required="true"></asp:TextBox>
                </div>
            </div>
            <asp:Button ID="submitPayment" runat="server" Text="Place Order"  CssClass="place-order-button" OnClick="submitPayment_Click" />
        </div>
    </div>
</asp:Content>