using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace GreenThreads.WebForms
{
    public partial class Selling : System.Web.UI.Page
    {
        private string connectionString = ConfigurationManager.ConnectionStrings["Green_ThreadsConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LabelDateValue.Text = DateTime.Now.ToString("MMMM dd, yyyy");

                // Check if user is logged in
                if (Session["UserID"] == null)
                {
                    // Redirect to login page if not logged in
                    Response.Redirect("Login.aspx");
                }
            }
        }

        protected void SellButton_Click(object sender, EventArgs e)
        {
            // Retrieve the logged-in user ID from session
            if (Session["UserID"] == null)
            {
                ShowAlert("You must be logged in to sell an item.");
                return;
            }
            int userId = (int)Session["UserID"];

            // Get input values from the form
            string itemName = TextBoxItemName.Text.Trim();
            string size = TextBoxSize.Text.Trim();
            string category = DropDownListCategory.SelectedValue;
            string color = TextBoxColor.Text.Trim();
            string condition = DropDownList2.SelectedValue;

            // Check if the price input is valid before parsing
            if (!decimal.TryParse(TextBoxPrice.Text.Trim(), out decimal price))
            {
                // If parsing fails, show an error message and return
                ShowAlert("Please enter a valid price.");
                return;
            }

            string description = TextBoxDescription.Text.Trim();
            byte[] picture = FileUploadControl.FileBytes; // Upload picture
            DateTime dateAdded = DateTime.Now;

            if (InsertNewItem(userId, itemName, size, category, color, condition, price, description, picture, dateAdded))
            {
                // Successful insertion
                string script = "Swal.fire({title: 'Success', text: 'Your item has been successfully added. Pending for approval.', icon: 'success'}).then(() => { window.location.href = 'Selling.aspx'; });";
                ClientScript.RegisterStartupScript(this.GetType(), "successAlert", script, true);
            }
            else
            {
                // Failed insertion
                ShowAlert("Failed to insert the item. Please try again.");
            }

            // Clear the form fields after successful submission
            ClearForm();
        }

        private bool InsertNewItem(int userId, string itemName, string size, string category, string color, string condition, decimal price, string description, byte[] picture, DateTime dateAdded)
        {
            string query = @"
                INSERT INTO Sell (UserID, ItemName, Size, Category, Color, Condition, Price, Description, Picture, DateAdded)
                VALUES (@UserID, @ItemName, @Size, @Category, @Color, @Condition, @Price, @Description, @Picture, @DateAdded)";

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                using (SqlCommand command = new SqlCommand(query, connection))
                {
                    command.Parameters.AddWithValue("@UserID", userId);
                    command.Parameters.AddWithValue("@ItemName", itemName);
                    command.Parameters.AddWithValue("@Size", size);
                    command.Parameters.AddWithValue("@Category", category);
                    command.Parameters.AddWithValue("@Color", color);
                    command.Parameters.AddWithValue("@Condition", condition);
                    command.Parameters.AddWithValue("@Price", price);
                    command.Parameters.AddWithValue("@Description", description);
                    command.Parameters.AddWithValue("@Picture", picture);
                    command.Parameters.AddWithValue("@DateAdded", dateAdded);

                    try
                    {
                        connection.Open();
                        command.ExecuteNonQuery();
                        return true;
                    }
                    catch (SqlException ex)
                    {
                        // Log the exception for debugging
                        System.Diagnostics.Debug.WriteLine(ex.Message);
                        return false;
                    }
                }
            }
        }

        private void ShowAlert(string message)
        {
            string script = $"Swal.fire('Error', '{message}', 'error');";
            ClientScript.RegisterStartupScript(this.GetType(), "SweetAlertScript", script, true);
        }

        private void ClearForm()
        {
            TextBoxItemName.Text = string.Empty;
            TextBoxSize.Text = string.Empty;
            TextBoxColor.Text = string.Empty;
            TextBoxDescription.Text = string.Empty;
            TextBoxPrice.Text = string.Empty;
            DropDownListCategory.SelectedIndex = -1;
            DropDownList2.SelectedIndex = -1;
        }

        protected void CancelButton_Click(object sender, EventArgs e)
        {
            Response.Redirect("LandingPage.aspx");
        }
    }
}



