using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using GreenThreads.Classes;
using System.Data.SqlClient;
using System.Configuration;

namespace GreenThreads.WebForms
{
    public partial class ItemApproval : System.Web.UI.Page
    {
        private ListedItemDataAccess dataAccess;

        protected void Page_Load(object sender, EventArgs e)
        {
            dataAccess = new ListedItemDataAccess();

            if (!IsPostBack)
            {
                BindGridView();
            }
        }

        private void BindGridView()
        {
            // Retrieve data from data source
            List<ListedItem> listedItems = dataAccess.GetListedItems();
            // Bind data to GridView
            GridView1.DataSource = listedItems;
            GridView1.DataBind();
        }

        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Approve")
            {
                // Directly retrieve the ItemID from the CommandArgument
                int itemID = Convert.ToInt32(e.CommandArgument);

                // Retrieve the selected item using the itemID
                ListedItem selectedItem = dataAccess.GetListedItems().Find(item => item.ItemID == itemID);
                

                // Insert the item into ApprovedItems table
                InsertApprovedItem(selectedItem);

                // Remove the item from the original data source
                RemoveItemFromDataSource(itemID);

                
                BindGridView();

                
                string script = "Swal.fire({title: 'Item Approved', text: 'The selected item has been approved.', icon: 'success'});";
                ScriptManager.RegisterStartupScript(this, GetType(), "itemApprovedAlert", script, true);
            }
            else if (e.CommandName == "Reject")
            {
                // Directly retrieve the ItemID from the CommandArgument
                int itemID = Convert.ToInt32(e.CommandArgument);

                // Retrieve the selected item using the itemID
                ListedItem selectedItem = dataAccess.GetListedItems().Find(item => item.ItemID == itemID);
                

                // Insert the item into ApprovedItems table
                InsertRejectedItem(selectedItem);

                // Remove the item from the original data source
                RemoveItemFromDataSource(itemID);

                
                BindGridView();

                
                string script = "Swal.fire({title: 'Item Approved', text: 'The selected item has been approved.', icon: 'success'});";
                ScriptManager.RegisterStartupScript(this, GetType(), "itemApprovedAlert", script, true);
            }
        }

        private void InsertApprovedItem(ListedItem item)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["Green_ThreadsConnectionString"].ConnectionString;
            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                string query = "INSERT INTO ApprovedItems (ItemID, ItemName, Size, Category, Color, Condition, Price, Description, Picture, DateAdded) " +
                               "VALUES (@ItemID, @ItemName, @Size, @Category, @Color, @Condition, @Price, @Description, @Picture, @DateAdded)";

                using (SqlCommand command = new SqlCommand(query, connection))
                {
                    command.Parameters.AddWithValue("@ItemID", item.ItemID);
                    command.Parameters.AddWithValue("@ItemName", item.ItemName);
                    command.Parameters.AddWithValue("@Size", item.Size);
                    command.Parameters.AddWithValue("@Category", item.Category);
                    command.Parameters.AddWithValue("@Color", item.Color);
                    command.Parameters.AddWithValue("@Condition", item.Condition);
                    command.Parameters.AddWithValue("@Price", item.Price);
                    command.Parameters.AddWithValue("@Description", item.Description);
                    command.Parameters.AddWithValue("@Picture", item.Picture);
                    command.Parameters.AddWithValue("@DateAdded", item.DateAdded);

                    connection.Open();
                    command.ExecuteNonQuery();
                }
            }
        }
        private void InsertRejectedItem(ListedItem item)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["Green_ThreadsConnectionString"].ConnectionString;
            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                string query = "INSERT INTO RejectedItems (ItemID, ItemName, Size, Category, Color, Condition, Price, Description, Picture, DateAdded) " +
                               "VALUES (@ItemID, @ItemName, @Size, @Category, @Color, @Condition, @Price, @Description, @Picture, @DateAdded)";

                using (SqlCommand command = new SqlCommand(query, connection))
                {
                    command.Parameters.AddWithValue("@ItemID", item.ItemID);
                    command.Parameters.AddWithValue("@ItemName", item.ItemName);
                    command.Parameters.AddWithValue("@Size", item.Size);
                    command.Parameters.AddWithValue("@Category", item.Category);
                    command.Parameters.AddWithValue("@Color", item.Color);
                    command.Parameters.AddWithValue("@Condition", item.Condition);
                    command.Parameters.AddWithValue("@Price", item.Price);
                    command.Parameters.AddWithValue("@Description", item.Description);
                    command.Parameters.AddWithValue("@Picture", item.Picture);
                    command.Parameters.AddWithValue("@DateAdded", item.DateAdded);

                    connection.Open();
                    command.ExecuteNonQuery();
                }
            }
        }

        private void RemoveItemFromDataSource(int itemID)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["Green_ThreadsConnectionString"].ConnectionString;
            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                string query = "DELETE FROM Sell WHERE ItemID = @ItemID";

                using (SqlCommand command = new SqlCommand(query, connection))
                {
                    command.Parameters.AddWithValue("@ItemID", itemID);
                    connection.Open();
                    command.ExecuteNonQuery();
                }
            }

        }
            protected void btnLogOut_Click(object sender, EventArgs e)
        {
            Response.Redirect("LogIn.aspx");
        }
    }
}