<%@ Page Title="" Language="C#" MasterPageFile="~/Master Pages/Admin.Master" AutoEventWireup="true" CodeBehind="AdminHome.aspx.cs" Inherits="GreenThreads.WebForms.AdminHome" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="../Content/bootstrap.min.css" rel="stylesheet" />
    <link href="../StyleSheets/AdminHome.css" rel="stylesheet" />
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="header">
            <h2>Dashboard Overview</h2>
            <div class="search-bar">
                <input type="text" placeholder="Search...">
            </div>
        </div>

        <div class="cards">
            <div class="card">
                <h3>Today's Money</h3>
                <p>R18k</p>
                <span class="small-text">+23% than last week</span>
            </div>
            <div class="card">
                <h3>Today's Users</h3>
                <p>230</p>
                <span class="small-text">+3% than last month</span>
            </div>
            <div class="card">
                <h3>New Clients</h3>
                <p>500</p>
                <span class="small-text">+2% than yesterday</span>
            </div>
            <div class="card">
                <h3>Sales</h3>
                <p>R10,430</p>
                <span class="small-text">+5% than yesterday</span>
            </div>
        </div>

       
        <div class="charts">
            <div class="chart-container">
                <h3>Sales Overview</h3>
                <div class="chart">
                   
                </div>
            </div>
            <div class="chart-container">
                <h3>Client Acquisition</h3>
                <div class="chart">
                   
                </div>
            </div>
            <div class="chart-container">
                <h3>Website Traffic</h3>
                <div class="chart">
                    
                </div>
            </div>
        </div>
</asp:Content>
