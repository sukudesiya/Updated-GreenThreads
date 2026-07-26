<%@ Page Title="" Language="C#" MasterPageFile="~/Master Pages/Main.Master" AutoEventWireup="true" CodeBehind="Cart2.aspx.cs" Inherits="GreenThreads.WebForms.Cart2" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .cart-container {
            display: flex;
            justify-content: center;
            margin-top: 30px;
            flex-direction: column; /* Added to stack items vertically */
            align-items: center; /* Center horizontally */
        }

        .cart-title {
            font-size: 2em;
            font-weight: bold;
            margin-bottom: 20px;
            color: #333;
        }

        .cart-card {
            background-color: #f8f9fa; /* Light grey background */
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            padding: 20px;
            width: 400px; /* Full width */
            max-width: 600px; /* Max width for the card */
            text-align: center;
        }

        .cart-item {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 15px;
            border-bottom: 1px solid #ddd;
            padding-bottom: 15px;
        }

        .cart-item img {
            border-radius: 10px;
            width: 100px;
            height: auto;
            margin-right: 15px;
        }

        .cart-item-info {
            flex-grow: 1;
            text-align: left;
        }

        .cart-item-info h3 {
            margin: 0;
        }

        .total-price {
            font-weight: bold;
            font-size: 1.5em;
            margin-top: 20px;
            text-align: right;
        }

        .checkout-button-container {
            text-align: center;
            margin-top: 20px;
        }

        .checkout-button {
            background-color: #28a745; /* Green background */
            border: none;
            color: white;
            padding: 15px 32px;
            text-align: center;
            text-decoration: none;
            display: inline-block;
            font-size: 16px;
            margin: 10px 2px;
            cursor: pointer;
            border-radius: 5px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
            transition: background-color 0.3s, box-shadow 0.3s;
            width: 150px; /* Full width of the button */
        }

        .checkout-button:hover {
            background-color: #218838; /* Darker green on hover */
            box-shadow: 0 6px 12px rgba(0, 0, 0, 0.3);
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container">
        <div class="cart-container">
            <!-- Cart title -->
            <div class="cart-title">
                Cart
            </div>
            <div class="cart-card">
                <asp:DataList ID="DataListCart1" runat="server" RepeatColumns="1" OnItemCommand="DataListCart1_ItemCommand">
                    <ItemTemplate>
                        <div class="cart-item">
                            <img src='<%# "data:image/jpeg;base64," + Convert.ToBase64String((byte[])Eval("Picture")) %>' alt="Item Image" />
                            <div class="cart-item-info">
                                <h3><%# Eval("ItemName") %></h3>
                                <p>Size: <%# Eval("Size") %></p>
                                <p>Price: <%# Eval("Price", "{0:C}") %></p>
                            </div>
                            <asp:Button ID="btnRemove" runat="server" Text="Remove" CommandName="Remove" CommandArgument='<%# Eval("ItemID") %>' CssClass="btn btn-danger" />
                        </div>
                    </ItemTemplate>
                </asp:DataList>
                <div class="total-price">
                    Total: <asp:Label ID="lblTotalPrice" runat="server" Text=""></asp:Label>
                </div>
                <div class="checkout-button-container">
                    <asp:Button ID="btnCheckout" runat="server" Text="Checkout" CssClass="checkout-button" OnClick="btnCheckout_Click" />
                </div>
            </div>
        </div>
    </div>
</asp:Content>