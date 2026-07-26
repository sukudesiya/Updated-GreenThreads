<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Donation.aspx.cs" Inherits="GreenThreads.WebForms.Donation" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title> Donation</title>
    <!-- Include SweetAlert CDN -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/sweetalert2@11/dist/sweetalert2.min.css">
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <!-- Custom CSS -->
    <style>
        body {
            background-image: linear-gradient(rgba(255, 255, 255, 0.1), rgba(255, 255, 255, 0.3)), url('images/Untitled design.png');
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            background-attachment: fixed;
            align-items: center;
            justify-content: center;
            min-height: 100vh;
            margin: 0;
            font-family: Arial, sans-serif;
        }

        .container {
            display: flex;
            flex-direction: column;
            align-items: center;
            width: 100vw;
            max-width: 600px;
            margin: 0 auto;
            padding: 20px;
        }

        .header {
            justify-content: space-between;
            align-items: center;
            background-color: #B0BEC5;
            padding: 10px 20px;
            border-radius: 10px;
            width: 100%;
        }

        .heading {
            color: white;
        }

        .main {
            background-color: white;
            padding: 20px;
            border-radius: 10px;
            margin-top: 20px;
            width: 100%;
            max-width: 600px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }

        .user-info-form h2 {
            text-align: center;
            color: #646926;
            margin-bottom: 20px;
        }

        .section-header {
            color: #646926;
            margin-bottom: 10px;
        }

        .form-group {
            margin-bottom: 15px;
        }

        .form-group label {
            display: block;
            margin-bottom: 5px;
            color: #646926;
        }

        .form-group input,
        .form-group select {
            width: calc(100% - 22px);
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }

        .form-group .large-textbox {
            width: calc(100% - 22px);
            height: 100px;
        }

        .divider {
            border-top: 1px solid #ccc;
            margin: 20px 0;
        }

        .button-group {
            display: flex;
            justify-content: space-between;
            margin-top: 20px;
        }

        .cancel-button {
               background-color: #6c757d; /* Grey color like Reject */
               color: white;
               width: 100px; /* Set equal width */
               padding: 10px;
               border: none;
               border-radius: 5px;
               cursor: pointer;
        }

        .donate-button {
               background-color: #646926; /* Green color like Approve */
               color: white;
               width: 100px; /* Set equal width */
               padding: 10px;
               border: none;
               border-radius: 5px;
               cursor: pointer;
        }

        button,
        .asp-button {
            padding: 15px;
            color: white;
            border: none;
            border-radius: 5px;
            font-size: 1em;
            cursor: pointer;
            width: 42%;
        }

       .cancel-button:hover, 
       .donate-button:hover {
               opacity: 0.9; /* Add a hover effect */
                    }

        footer {
            background-color: #81A469;
            color: white;
            text-align: center;
            padding: 10px 0;
            position: fixed;
            bottom: 0;
            width: 100%;
        }


        footer p {
            margin: 0;
        }

        /* Custom SweetAlert button styles */
        .swal2-confirm {
            width: 120px; /* Adjust width as needed */
            padding: 10px 20px; /* Adjust padding */
            background-color: #646926; /* Background color */
            border: none; /* Remove border */
            border-radius: 5px; /* Round corners */
            color: white; /* Text color */
            font-size: 1em; /* Font size */
            cursor: pointer; /* Pointer cursor on hover */
        }

        .swal2-confirm:hover {
            background-color: #4b5742; /* Darker background color on hover */
        }

        .swal2-cancel {
            width: 120px; /* Adjust width as needed */
            padding: 10px 20px; /* Adjust padding */
            background-color: #bdbdb9; /* Background color */
            border: none; /* Remove border */
            border-radius: 5px; /* Round corners */
            color: white; /* Text color */
            font-size: 1em; /* Font size */
            cursor: pointer; /* Pointer cursor on hover */
        }

        .swal2-cancel:hover {
            background-color: #a3a3a0; /* Darker background color on hover */
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <div class="container">
                <header class="header">
                    <div class="heading">
                        <h1>Donation</h1>
                    </div>
                    <nav class="nav">
                        <ul>
                            <li class="active"><a href="#">Donation Process</a></li>
                        </ul>
                    </nav>
                </header>
                <main class="main">
                    <div class="user-info-form">
                        <h2>Your Info</h2>
                        <div class="section">
                            <h3 class="section-header">Personal Information</h3>
                            <div class="form-group">
                                <label for="full-name">Full Name<asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:Green_ThreadsConnectionString %>" DeleteCommand="DELETE FROM [Donations] WHERE [DonationId] = @DonationId" InsertCommand="INSERT INTO [Donations] ([FullName], [Email], [Phone], [City], [PostalCode], [Item], [Quantity], [AdditionalInfo], [DonationDate]) VALUES (@FullName, @Email, @Phone, @City, @PostalCode, @Item, @Quantity, @AdditionalInfo, @DonationDate)" SelectCommand="SELECT * FROM [Donations]" UpdateCommand="UPDATE [Donations] SET [FullName] = @FullName, [Email] = @Email, [Phone] = @Phone, [City] = @City, [PostalCode] = @PostalCode, [Item] = @Item, [Quantity] = @Quantity, [AdditionalInfo] = @AdditionalInfo, [DonationDate] = @DonationDate WHERE [DonationId] = @DonationId">
                                    <DeleteParameters>
                                        <asp:Parameter Name="DonationId" Type="Int32" />
                                    </DeleteParameters>
                                    <InsertParameters>
                                        <asp:Parameter Name="FullName" Type="String" />
                                        <asp:Parameter Name="Email" Type="String" />
                                        <asp:Parameter Name="Phone" Type="Int32" />
                                        <asp:Parameter Name="City" Type="String" />
                                        <asp:Parameter Name="PostalCode" Type="Int32" />
                                        <asp:Parameter Name="Item" Type="String" />
                                        <asp:Parameter Name="Quantity" Type="Int32" />
                                        <asp:Parameter Name="AdditionalInfo" Type="String" />
                                        <asp:Parameter Name="DonationDate" Type="DateTime" />
                                    </InsertParameters>
                                    <UpdateParameters>
                                        <asp:Parameter Name="FullName" Type="String" />
                                        <asp:Parameter Name="Email" Type="String" />
                                        <asp:Parameter Name="Phone" Type="Int32" />
                                        <asp:Parameter Name="City" Type="String" />
                                        <asp:Parameter Name="PostalCode" Type="Int32" />
                                        <asp:Parameter Name="Item" Type="String" />
                                        <asp:Parameter Name="Quantity" Type="Int32" />
                                        <asp:Parameter Name="AdditionalInfo" Type="String" />
                                        <asp:Parameter Name="DonationDate" Type="DateTime" />
                                        <asp:Parameter Name="DonationId" Type="Int32" />
                                    </UpdateParameters>
                                </asp:SqlDataSource>
                                </label>
                                &nbsp;<asp:TextBox ID="FullName" runat="server" CssClass="form-control" />
                            </div>
                            <div class="form-group">
                                <label for="email">Email Address</label>
                                <asp:TextBox ID="Email" runat="server" CssClass="form-control" TextMode="Email" />
                            </div>
                            <div class="form-group">
                                <label for="phone">Phone Number</label>
                                <asp:TextBox ID="Phone" runat="server" CssClass="form-control" TextMode="SingleLine" />
                            </div>
                        </div>
                        <div class="divider"></div>
                        <div class="section">
                            <h3 class="section-header">Location</h3>
                            <div class="form-group">
                                <label for="city">City</label>
                                <asp:TextBox ID="City" runat="server" CssClass="form-control" />
                            </div>
                            <div class="form-group">
                                <label for="zip">Postal Code</label>
                                <asp:TextBox ID="PostalCode" runat="server" CssClass="form-control" />
                            </div>
                        </div>
                        <div class="divider"></div>
                        <div class="section">
                            <h3 class="section-header">Item Description</h3>
                            <div class="form-group">
                                <label for="DropDownList1">Item</label>
                                <asp:DropDownList ID="DropDownList1" runat="server" CssClass="form-control">
                                    <asp:ListItem Value="Select">Select</asp:ListItem>
                                    <asp:ListItem Value="shoes">Shoes</asp:ListItem>
                                    <asp:ListItem Value="pants">Pants</asp:ListItem>
                                    <asp:ListItem Value="jacket">Jacket</asp:ListItem>
                                    <asp:ListItem Value="top">Top</asp:ListItem>
                                    <asp:ListItem Value="bag">Bag</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                            <div class="form-group">
                                <label for="quantity">Quantity</label>
                                <asp:TextBox ID="Quantity" runat="server" CssClass="form-control" TextMode="Number" />
                            </div>
                            <div class="form-group">
                                <label for="additional-info">Additional Information</label>
                                <asp:TextBox ID="AdditionalInfo" runat="server" CssClass="form-control large-textbox" TextMode="MultiLine" />
                            </div>
                        </div>
                        <div class="button-group">
                        <asp:Button ID="CancelButton" runat="server" CssClass="cancel-button" Text="Cancel" OnClick="CancelButton_Click" />
                        <asp:Button ID="DonateButton" runat="server" CssClass="donate-button" Text="Donate" OnClientClick="return handleDonate();" />
                        </div>
                    </div>
                </main>
                <br />
                <br />
                <br />
            </div>
        </div>
    </form>
    <script>
        function handleDonate() {
            var name = document.getElementById("FullName").value;
            var email = document.getElementById("Email").value;
            var phone = document.getElementById("Phone").value;
            var city = document.getElementById("City").value;
            var zip = document.getElementById("PostalCode").value;
            var item = document.getElementById("DropDownList1").value;
            var quantity = document.getElementById("Quantity").value;
            var additionalInfo = document.getElementById("AdditionalInfo").value;

            Swal.fire({
                title: 'Donation Summary',
                html: `
                    <p><strong>Name:</strong> ${name}</p>
                    <p><strong>Email:</strong> ${email}</p>
                    <p><strong>Phone:</strong> ${phone}</p>
                    <p><strong>City:</strong> ${city}</p>
                    <p><strong>ZIP Code:</strong> ${zip}</p>
                    <p><strong>Item:</strong> ${item}</p>
                    <p><strong>Quantity:</strong> ${quantity}</p>
                    <p><strong>Additional Info:</strong> ${additionalInfo}</p>
                `,
                icon: 'success',
                confirmButtonText: 'Proceed',
                confirmButtonColor: '#646926',
                cancelButtonText: 'Cancel',
                cancelButtonColor: '#bdbdb9',
                customClass: {
                    confirmButton: 'swal2-confirm',
                    cancelButton: 'swal2-cancel'
                },
                didClose: () => {
                    Swal.fire({
                        title: 'Donation Successful!',
                        text: 'Thank you for your donation.',
                        icon: 'success',
                        confirmButtonText: 'OK',
                        confirmButtonColor: '#646926',
                        customClass: {
                            confirmButton: 'swal2-confirm'
                        }
                    });
                }
            });

            // Prevent default button click action
            return false;
        }
    </script>
</body>
</html>