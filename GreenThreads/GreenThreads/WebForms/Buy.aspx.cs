using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using GreenThreads.Classes;


namespace GreenThreads.WebForms
{
    public partial class Buy : Page
    {
        private ApprovedItemsDataAccess dataAccess;

        protected void Page_Load(object sender, EventArgs e)
        {
            dataAccess = new ApprovedItemsDataAccess();
            if (!IsPostBack)
            {
                BindDataList();
            }
        }

        private void BindDataList()
        {
            List<Item> items = dataAccess.GetApprovedItems();
            DataList1.DataSource = items;
            DataList1.DataBind();
        }

        protected void DataList1_ItemCommand(object source, DataListCommandEventArgs e)
        {
            int itemId = Convert.ToInt32(e.CommandArgument);
            Item selectedItem = dataAccess.GetApprovedItems().Find(item => item.ItemID == itemId);

            if (e.CommandName == "ViewItem")
            {
                string details = $"<b>Item Name:</b> {selectedItem.ItemName}<br/>" +
                                 $"<b>Size:</b> {selectedItem.Size}<br/>" +
                                 $"<b>Category:</b> {selectedItem.Category}<br/>" +
                                 $"<b>Color:</b> {selectedItem.Color}<br/>" +
                                 $"<b>Condition:</b> {selectedItem.Condition}<br/>" +
                                 $"<b>Price:</b> {selectedItem.Price:C}<br/>" +
                                
                                 $"<b>Description:</b> {selectedItem.Description}<br/>";
                                

                // Show modal using ClientScript
                ScriptManager.RegisterStartupScript(this, GetType(), "ShowModal",
                    $"$('#modalImage').attr('src', 'data:image/jpeg;base64,{Convert.ToBase64String(selectedItem.Picture)}');" +
                    $"$('#modalDetails').html('{details}');" +
                    "$('#pnlModal').modal('show');", true);
            }
            else if (e.CommandName == "AddToCart")
            {
                // Add to cart logic
                List<Item> cartItems = Session["CartItems"] as List<Item> ?? new List<Item>();
                cartItems.Add(selectedItem);
                Session["CartItems"] = cartItems;

                // Show SweetAlert
                ScriptManager.RegisterStartupScript(this, GetType(), "AddToCartAlert",
                    "Swal.fire({ title: 'Added to Cart!', text: 'One Item has been added to your Cart.', icon: 'success', confirmButtonText: 'OK' });", true);
            }
        }
    }
}