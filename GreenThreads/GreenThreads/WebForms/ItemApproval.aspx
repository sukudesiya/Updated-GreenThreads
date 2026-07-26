<%@ Page Title="" Language="C#" MasterPageFile="~/Master Pages/Admin.Master" AutoEventWireup="true" CodeBehind="ItemApproval.aspx.cs" Inherits="GreenThreads.WebForms.ItemApproval" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
     <style type="text/css">
        .btn-approve {
            background-color: #28a745; /* Green color */
            color: white;
            width: 100px; /* Set equal width for both buttons */
            padding: 10px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

        .btn-reject {
            background-color: #6c757d; /* Gray color */
            color: white;
            width: 100px; /* Set equal width for both buttons */
            padding: 10px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

        .btn-approve:hover, .btn-reject:hover {
            opacity: 0.9; /* Add a hover effect */
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container">
        <div class="row">
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" OnRowCommand="GridView1_RowCommand" CssClass="table table-bordered" HeaderStyle-CssClass="thead-dark" CellPadding="4" ForeColor="#333333" GridLines="None" Width="1261px">
                <AlternatingRowStyle BackColor="White" />
                <Columns>
                    <asp:BoundField DataField="ItemName" HeaderText="Item Name" />
                    <asp:BoundField DataField="Size" HeaderText="Size" />
                    <asp:BoundField DataField="Price" HeaderText="Price" DataFormatString="{0:C}" />
                    <asp:BoundField DataField="Category" HeaderText="Category" />
                    <asp:BoundField DataField="Color" HeaderText="Color" />
                    <asp:BoundField DataField="Condition" HeaderText="Condition" />
                    <asp:BoundField DataField="Description" HeaderText="Description" />
                    <asp:BoundField DataField="DateAdded" HeaderText="Date Added" DataFormatString="{0:dd MMM yyyy}" />
                    <asp:TemplateField HeaderText="Picture">
                        <ItemTemplate>
                            <img src='<%# "data:image/jpeg;base64," + Convert.ToBase64String((byte[])Eval("Picture")) %>' alt="Item Image" style="height: 100px; width: 100px;" />
                        </ItemTemplate>
                    </asp:TemplateField>
                    
                  <asp:TemplateField HeaderText="Actions">
                  <ItemTemplate>
                   <asp:Button ID="btnApprove" runat="server" Text="Approve" CommandName="Approve" CommandArgument='<%# Eval("ItemID") %>' CssClass="btn-approve" />
                   <br /><br />
                   <asp:Button ID="btnReject" runat="server" Text="Reject" CommandName="Reject" CommandArgument='<%# Eval("ItemID") %>' CssClass="btn-reject" />
                   </ItemTemplate>
                   </asp:TemplateField>
                </Columns>

                <EditRowStyle BackColor="#2461BF" />
                <FooterStyle BackColor="#507CD1" Font-Bold="True" ForeColor="White" />
                <HeaderStyle CssClass="thead-dark" BackColor="#507CD1" Font-Bold="True" ForeColor="White" />
                <PagerStyle BackColor="#2461BF" ForeColor="White" HorizontalAlign="Center" />
                <RowStyle BackColor="#EFF3FB" />
                <SelectedRowStyle BackColor="#D1DDF1" Font-Bold="True" ForeColor="#333333" />
                <SortedAscendingCellStyle BackColor="#F5F7FB" />
                <SortedAscendingHeaderStyle BackColor="#6D95E1" />
                <SortedDescendingCellStyle BackColor="#E9EBEF" />
                <SortedDescendingHeaderStyle BackColor="#4870BE" />
            </asp:GridView>
        </div>
    </div>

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
</asp:Content>