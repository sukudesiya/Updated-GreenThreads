<%@ Page Title="" Language="C#" MasterPageFile="~/Master Pages/Main.Master" AutoEventWireup="true" CodeBehind="Buy.aspx.cs" Inherits="GreenThreads.WebForms.Buy" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="../Content/bootstrap.min.css" rel="stylesheet" />
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.6.0/jquery.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/4.6.0/js/bootstrap.min.js"></script>
    <style>
        body {
            background-color: #8cc751;
        }
        .item-list {
            display: flex;
            flex-wrap: wrap;
        }
        .item {
            border: 1px solid #ddd;
            padding: 15px;
            margin: 15px;
            width: 400px;
            text-align: center;
            background-color: #CBC773;
        }
        .item img {
            max-width: 100%;
            height: auto;
        }
        .item button {
            margin-top: 10px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container">
        <div class="row">
            <asp:DataList ID="DataList1" runat="server" OnItemCommand="DataList1_ItemCommand" RepeatColumns="3" CssClass="item-list">
                <ItemTemplate>
                    <div class="item">
                        <img src='<%# "data:image/jpeg;base64," + Convert.ToBase64String((byte[])Eval("Picture")) %>' alt="Item Image" style="width: 250px; height: 250px;" />
                        <h3><%# Eval("ItemName") %></h3>
                        <p>Size: <%# Eval("Size") %></p>
                        <p>Price: <%# Eval("Price", "{0:C}") %></p>
                        <asp:Button ID="btnViewItem" runat="server" Text="View Item" CommandName="ViewItem" CommandArgument='<%# Eval("ItemID") %>' CssClass="btn btn-info" />
                        <asp:Button ID="btnAddToCart" runat="server" Text="Add to Cart" CommandName="AddToCart" CommandArgument='<%# Eval("ItemID") %>' CssClass="btn btn-success" />
                    </div>
                </ItemTemplate>
            </asp:DataList>
        </div>
    </div>

    <!-- Modal -->
    <div class="modal fade" id="itemModal" tabindex="-1" role="dialog" aria-labelledby="itemModalLabel" aria-hidden="true">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="itemModalLabel">Item Details</h5>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
                <div class="modal-body">
                    <img id="modalImage" src="" alt="Item Image" class="img-fluid mb-3" />
                    <div id="modalDetails"></div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-dismiss="modal">Back to Browse</button>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
