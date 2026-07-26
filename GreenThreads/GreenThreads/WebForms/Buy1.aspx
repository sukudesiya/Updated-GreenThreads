<%@ Page Title="" Language="C#" MasterPageFile="~/Master Pages/Main.Master" AutoEventWireup="true" CodeBehind="Buy1.aspx.cs" Inherits="GreenThreads.WebForms.Buy1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="../Content/bootstrap.min.css" rel="stylesheet" />
    <link href="../StyleSheets/Buy.css" rel="stylesheet" />
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="ItemID" DataSourceID="SqlDataSource1">
        <Columns>
            <asp:BoundField DataField="ItemID" HeaderText="ItemID" InsertVisible="False" ReadOnly="True" SortExpression="ItemID" />
            <asp:BoundField DataField="UserID" HeaderText="UserID" SortExpression="UserID" />
            <asp:BoundField DataField="ItemName" HeaderText="ItemName" SortExpression="ItemName" />
            <asp:BoundField DataField="Size" HeaderText="Size" SortExpression="Size" />
            <asp:BoundField DataField="Category" HeaderText="Category" SortExpression="Category" />
            <asp:BoundField DataField="Color" HeaderText="Color" SortExpression="Color" />
            <asp:BoundField DataField="Condition" HeaderText="Condition" SortExpression="Condition" />
            <asp:BoundField DataField="Price" HeaderText="Price" SortExpression="Price" />
            <asp:BoundField DataField="Status" HeaderText="Status" SortExpression="Status" />
            <asp:BoundField DataField="Description" HeaderText="Description" SortExpression="Description" />
            <asp:BoundField DataField="PicturePath" HeaderText="PicturePath" SortExpression="PicturePath" />
            <asp:BoundField DataField="DateAdded" HeaderText="DateAdded" SortExpression="DateAdded" />
        </Columns>
    </asp:GridView>
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:AppHiveConnectionString %>" DeleteCommand="DELETE FROM [SellingItems] WHERE [ItemID] = @ItemID" InsertCommand="INSERT INTO [SellingItems] ([UserID], [ItemName], [Size], [Category], [Color], [Condition], [Price], [Status], [Description], [PicturePath], [DateAdded]) VALUES (@UserID, @ItemName, @Size, @Category, @Color, @Condition, @Price, @Status, @Description, @PicturePath, @DateAdded)" SelectCommand="SELECT * FROM [SellingItems]" UpdateCommand="UPDATE [SellingItems] SET [UserID] = @UserID, [ItemName] = @ItemName, [Size] = @Size, [Category] = @Category, [Color] = @Color, [Condition] = @Condition, [Price] = @Price, [Status] = @Status, [Description] = @Description, [PicturePath] = @PicturePath, [DateAdded] = @DateAdded WHERE [ItemID] = @ItemID">
        <DeleteParameters>
            <asp:Parameter Name="ItemID" Type="Int32" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="UserID" Type="Int32" />
            <asp:Parameter Name="ItemName" Type="String" />
            <asp:Parameter Name="Size" Type="String" />
            <asp:Parameter Name="Category" Type="String" />
            <asp:Parameter Name="Color" Type="String" />
            <asp:Parameter Name="Condition" Type="String" />
            <asp:Parameter Name="Price" Type="Decimal" />
            <asp:Parameter Name="Status" Type="String" />
            <asp:Parameter Name="Description" Type="String" />
            <asp:Parameter Name="PicturePath" Type="String" />
            <asp:Parameter Name="DateAdded" Type="DateTime" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="UserID" Type="Int32" />
            <asp:Parameter Name="ItemName" Type="String" />
            <asp:Parameter Name="Size" Type="String" />
            <asp:Parameter Name="Category" Type="String" />
            <asp:Parameter Name="Color" Type="String" />
            <asp:Parameter Name="Condition" Type="String" />
            <asp:Parameter Name="Price" Type="Decimal" />
            <asp:Parameter Name="Status" Type="String" />
            <asp:Parameter Name="Description" Type="String" />
            <asp:Parameter Name="PicturePath" Type="String" />
            <asp:Parameter Name="DateAdded" Type="DateTime" />
            <asp:Parameter Name="ItemID" Type="Int32" />
        </UpdateParameters>
    </asp:SqlDataSource>
    <p>
    </p>

</asp:Content>
