using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data.SqlClient;

namespace GreenThreads.WebForms
{
    public partial class Donation : System.Web.UI.Page
    {
        private string connectionString = ConfigurationManager.ConnectionStrings["Green_ThreadsConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void DonateButton_Click(object sender, EventArgs e)
        {
            try
            {
                // Retrieve data from form fields
                string fullName = FullName.Text.Trim();
                string email = Email.Text.Trim();
                string phone = Phone.Text.Trim();
                string city = City.Text.Trim();
                string postalCode = PostalCode.Text.Trim();
                string selectedValue = DropDownList1.SelectedValue;
                int quantity;

                // Ensure that quantity is a valid integer
                if (!int.TryParse(Quantity.Text.Trim(), out quantity))
                {
                    ShowAlert("Invalid quantity. Please enter a valid number.");
                    return;
                }

                string additionalInfo = AdditionalInfo.Text.Trim();

                // Insert donation into the database
                InsertDonation(fullName, email, phone, city, postalCode, selectedValue, quantity, additionalInfo);

                // Provide feedback to the user
                ShowAlert("Thank you! Your item has been successfully donated.");

                // Clear form fields
                ClearFormFields();
            }
            catch (Exception ex)
            {
                // Log the exception and provide feedback
                // LogException(ex); // Implement logging as needed
                ShowAlert("An error occurred: " + ex.Message);
            }
        }

        private void InsertDonation(string fullName, string email, string phone, string city, string postalCode, string item, int quantity, string additionalInfo)
        {
            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                string query = "INSERT INTO Donations (FullName, Email, Phone, City, PostalCode, Item, Quantity, AdditionalInfo) " +
                               "VALUES (@FullName, @Email, @Phone, @City, @PostalCode, @Item, @Quantity, @AdditionalInfo)";

                using (SqlCommand command = new SqlCommand(query, connection))
                {
                    command.Parameters.AddWithValue("@FullName", fullName);
                    command.Parameters.AddWithValue("@Email", email);
                    command.Parameters.AddWithValue("@Phone", phone);
                    command.Parameters.AddWithValue("@City", city);
                    command.Parameters.AddWithValue("@PostalCode", postalCode);
                    command.Parameters.AddWithValue("@Item", item);
                    command.Parameters.AddWithValue("@Quantity", quantity);
                    command.Parameters.AddWithValue("@AdditionalInfo", string.IsNullOrWhiteSpace(additionalInfo) ? (object)DBNull.Value : additionalInfo);

                    connection.Open();
                    command.ExecuteNonQuery();
                }
            }
        }

        private void ShowAlert(string message)
        {
            string script = $"alert('{message}');";
            ClientScript.RegisterStartupScript(this.GetType(), "alert", script, true);
        }

        private void ClearFormFields()
        {
            FullName.Text = string.Empty;
            Email.Text = string.Empty;
            Phone.Text = string.Empty;
            City.Text = string.Empty;
            PostalCode.Text = string.Empty;
            DropDownList1.SelectedIndex = 0; // Reset to default item
            Quantity.Text = string.Empty;
            AdditionalInfo.Text = string.Empty;
        }

        protected void CancelButton_Click(object sender, EventArgs e)
        {
            Response.Redirect("UserHomePage.aspx");
        }
    }
}
