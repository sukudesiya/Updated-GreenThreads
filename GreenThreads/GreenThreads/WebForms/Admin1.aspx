<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Admin1.aspx.cs" Inherits="GreenThreads.WebForms.Admin1" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Admin Dashboard</title>
    <link href="../StyleSheets/Admin1.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="wrapper">
            <!-- Sidebar -->
            <div class="sidebar">
                <h2 id="lblUsername">Master Admin</h2>
                <ul>
                    <!-- Update these links to navigate to the appropriate pages -->
                    <li><a href="Admin1.aspx">Dashboard</a></li>
                    <li><a href="ItemApproval.aspx">Item Approval</a></li>
                    <li><a href="PageManagement.aspx">Approved Items</a></li>
                    <li><a href="Metadata.aspx">Rejected Items</a></li>
                    <li><a href="SliderManagement.aspx">Slider Management</a></li>
                    <li><a href="ViewReports.aspx">View Reports</a></li>
                    <li><a href="ServicesManagement.aspx">Services Management</a></li>
                    <li><a href="Settings.aspx">Settings</a></li>
                    <li><a href="Login.aspx">Log Out</a></li> <!-- Redirects to the login page -->
                </ul>
            </div>

            <!-- Main Content -->
            <div class="main-content">
                <div class="header">
                    <h2>Dashboard</h2>
                </div>
                <div class="cards">
                    <a href="StaticPages.aspx" class="card" style="background-color: #4CAF50;">
                        <h3>4</h3>
                        <p>Total Static Page</p>
                    </a>
                    <a href="SliderManagement.aspx" class="card" style="background-color: #FF9800;">
                        <h3>15</h3>
                        <p>Total Slider</p>
                    </a>
                    <a href="TeamManagement.aspx" class="card" style="background-color: #F44336;">
                        <h3>70</h3>
                        <p>Total Team</p>
                    </a>
                    <a href="ServicesManagement.aspx" class="card" style="background-color: #009688;">
                        <h3>20</h3>
                        <p>Total Services</p>
                    </a>
                    <a href="PortfolioManagement.aspx" class="card" style="background-color: #03A9F4;">
                        <h3>30</h3>
                        <p>Total Portfolio</p>
                    </a>
                    <a href="UserManagement.aspx" class="card" style="background-color: #E91E63;">
                        <h3>50</h3>
                        <p>Total User</p>
                    </a>
                    <a href="EnquiryManagement.aspx" class="card" style="background-color: #8BC34A;">
                        <h3>65</h3>
                        <p>Total Enquiries</p>
                    </a>
                </div>
            </div>
        </div>
    </form>
</body>
</html>