<%@ Page Title="" Language="C#" MasterPageFile="~/Master Pages/Admin.Master" AutoEventWireup="true" CodeBehind="AdminProfile.aspx.cs" Inherits="GreenThreads.WebForms.AdminProfile" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 0;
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
            width: 100%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }

        .save-button {
            background-color: #81A469;
            color: white;
            border: none;
            padding: 10px;
            font-size: 16px;
            border-radius: 5px;
            cursor: pointer;
            width: 100%;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container">
        <h2>Update Profile</h2>
        
            <div class="form-group">
                <asp:Label ID="usernameLabel" runat="server" AssociatedControlID="username" Text="Username"></asp:Label>
                <asp:TextBox ID="username" runat="server" placeholder="Enter new username" ReadOnly="true"></asp:TextBox>
            </div>
            <div class="form-group">
                <asp:Label ID="currentPasswordLabel" runat="server" AssociatedControlID="currentPassword" Text="Current Password"></asp:Label>
                <asp:TextBox ID="currentPassword" runat="server" TextMode="Password" placeholder="Enter current password"></asp:TextBox>
            </div>
            <div class="form-group">
                <asp:Label ID="newPasswordLabel" runat="server" AssociatedControlID="newPassword" Text="New Password"></asp:Label>
                <asp:TextBox ID="newPassword" runat="server" TextMode="Password" placeholder="Enter new password"></asp:TextBox>
            </div>
            <asp:Button ID="saveChanges" runat="server" Text="Save Changes" CssClass="save-button" OnClick="saveChanges_Click"  />
       
    </div>
</asp:Content>
