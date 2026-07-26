<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="GreenThreads.WebForms.Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Log in</title>
    <!-- Include SweetAlert CDN -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/sweetalert2@11/dist/sweetalert2.min.css">
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <style>
        body {
            background-image:linear-gradient(rgba(255, 255, 255, 0.1), rgba(255, 255, 255, 0.3)),  url('images/Untitled design.png');
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            background-attachment: fixed;
            display: flex;
            align-items: center;
            justify-content: center;
            min-height: 100vh;
            margin: 0;
            font-family: Arial, sans-serif;
        }

        .container {
            background-color:#EFEFEFE8;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            width: 100%;
            max-width: 400px; /* Limit the width of the container */
        }

        .form-label {
            font-weight: bold;
            margin-bottom: 10px;
        }

        .form-control {
            margin-bottom: 15px;
            width: 100%; /* Ensure the input fields are full width */
            padding: 10px; /* Increase padding for height */
            border-radius: 12px; /* Rounded corners */
            border: 1px solid #ccc; /* Border color */
            box-sizing: border-box; /* Ensure padding doesn't affect width */
            font-size: 16px; /* Font size for better readability */
        }

        .btn {
            padding: 10px 20px;
            font-size: 16px;
            width: 100%; /* Make the button full width */
            background-color: #CBC773;
            border-radius: 12px;
        }

        .btn-center {
            display: block;
            margin: 0 auto;
        }

        .login-header {
            text-align: center;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <div class="container">
                <div class="login-header">
                    <h2>Login to Your Account</h2>
                    <p>Enter your credentials.<asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:AppHiveConnectionString %>" DeleteCommand="DELETE FROM [Users] WHERE [UserID] = @UserID" InsertCommand="INSERT INTO [Users] ([Username], [Password], [FullName], [UserRoleId]) VALUES (@Username, @Password, @FullName, @UserRoleId)" SelectCommand="SELECT * FROM [Users]" UpdateCommand="UPDATE [Users] SET [Username] = @Username, [Password] = @Password, [FullName] = @FullName, [UserRoleId] = @UserRoleId WHERE [UserID] = @UserID">
                        <DeleteParameters>
                            <asp:Parameter Name="UserID" Type="Int32" />
                        </DeleteParameters>
                        <InsertParameters>
                            <asp:Parameter Name="Username" Type="String" />
                            <asp:Parameter Name="Password" Type="String" />
                            <asp:Parameter Name="FullName" Type="String" />
                            <asp:Parameter Name="UserRoleId" Type="Int32" />
                        </InsertParameters>
                        <UpdateParameters>
                            <asp:Parameter Name="Username" Type="String" />
                            <asp:Parameter Name="Password" Type="String" />
                            <asp:Parameter Name="FullName" Type="String" />
                            <asp:Parameter Name="UserRoleId" Type="Int32" />
                            <asp:Parameter Name="UserID" Type="Int32" />
                        </UpdateParameters>
                    </asp:SqlDataSource></p>
                </div>
                <div class="form-group">
                    <asp:Label ID="LabelUsername" runat="server" Text="Username" CssClass="form-label"></asp:Label>
                    <asp:TextBox ID="TextBoxUsername" runat="server" CssClass="form-control" placeholder="Enter your email"></asp:TextBox>
                </div>
                <div class="form-group">
                    <asp:Label ID="LabelPassword" runat="server" Text="Password" CssClass="form-label"></asp:Label>
                    <asp:TextBox ID="TextBoxPassword" runat="server" CssClass="form-control" TextMode="Password" placeholder="Enter your password"></asp:TextBox>
                </div>
                <div>
                    <asp:HyperLink ID="HyperLinkLogIn" runat="server" NavigateUrl="~/WebForms/Register.aspx">New here? Sign up</asp:HyperLink>
                </div>
                <div class="form-group mt-4">
                    <asp:Button ID="LoginButton" runat="server" Text="Log In" CssClass="btn btn-primary" OnClick="LoginButton_Click" />
                </div>
                <div>
                    <asp:Label ID="LabelErrorMessage" runat="server" Text=""></asp:Label>
                </div>
            </div>
        </div>
    </form>
    <script>
        let alertInstance;

        function showAlert() {
            alertInstance = Swal.fire({
                title: 'Good job!',
                text: 'You have successfully registered!',
                icon: 'success',
                showConfirmButton: true,
                allowOutsideClick: true,
                allowEscapeKey: false,
                allowEnterKey: false,
                willOpen: () => {
                    console.log('Success alert is about to be shown');
                }

            });
        }

        function showErrorAlert() {
            alertInstance = Swal.fire({
                title: 'Error!',
                text: 'Login details are incorrect. Please try again.',
                icon: 'error',
                showConfirmButton: true,
                allowOutsideClick: true,
                allowEscapeKey: true,
                allowEnterKey: true,
                willOpen: () => {
                    console.log('Error alert is about to be shown');
                }
            });
        }

        function closeAlert() {
            if (alertInstance) {
                Swal.close();
                alertInstance = null;
            }
        }
    </script>
</body>
</html>