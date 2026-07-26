using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Windows;
using GreenThreads.Classes;

namespace GreenThreads.WebForms
{
    public partial class Cart2 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindDataList();
            }
        }

        

        protected void DataListCart1_ItemCommand(object source, DataListCommandEventArgs e)
        {
            if (e.CommandName == "Remove")
            {
                // Retrieve the cart items from the session
                List<Item> cartItems = (List<Item>)Session["CartItems"];
                if (cartItems != null)
                {
                    // Get the ItemID from CommandArgument
                    int itemId = Convert.ToInt32(e.CommandArgument);

                    // Find the item to remove
                    Item itemToRemove = cartItems.Find(item => item.ItemID == itemId);
                    if (itemToRemove != null)
                    {
                        cartItems.Remove(itemToRemove);
                    }

                    // Update the session with the new list
                    Session["CartItems"] = cartItems;

                    // Rebind the DataList to reflect the change
                    BindDataList();
                }
            }

        }
        private void BindDataList()
        {
            // Retrieve the cart items from the session
            List<Item> cartItems = Session["CartItems"] as List<Item>;

            if (cartItems != null && cartItems.Count > 0)
            {
                DataListCart1.DataSource = cartItems;
                DataListCart1.DataBind();

                // Calculate the total price
                decimal totalPrice = 0;
                foreach (var item in cartItems)
                {
                    totalPrice += item.Price;
                }

                lblTotalPrice.Text = totalPrice.ToString("C");
            }
            else
            {
                lblTotalPrice.Text = "R0.00";
            }
        }

        protected void btnCheckout_Click(object sender, EventArgs e)
        {
            // Redirect to the payment page
            Response.Redirect("Payment.aspx");
        }
    }
}