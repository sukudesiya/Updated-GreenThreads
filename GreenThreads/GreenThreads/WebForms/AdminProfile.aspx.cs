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
    public partial class AdminProfile : System.Web.UI.Page
    {
        private string connectionString = ConfigurationManager.ConnectionStrings["Green_ThreadsConnectionString"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Check if the session exists
                if (Session["Username"] != null)
                {
                    // Retrieve the username from the session and display it in the textbox
                   username.Text = Session["Username"].ToString();
                }
               
            }
        }
        protected void saveChanges_Click(object sender, EventArgs e)
        {
            string userName = username.Text; // ReadOnly textbox displaying the username
            string CURRENTPassword = currentPassword.Text;
            string NEWPassword = newPassword.Text;

            // Validate current password
            if (IsPasswordCorrect(userName, CURRENTPassword))
            {
                // Update the password
                if (UpdatePassword(userName, NEWPassword))
                {
                    // Password successfully updated
                    string script = "Swal.fire({title: 'Success', text: 'Password updated successfully!', icon: 'success'}).then(() => { window.location.href = 'AdminHome.aspx'; });";
                    ClientScript.RegisterStartupScript(this.GetType(), "passwordUpdateSuccess", script, true);
                }
                else
                {
                    // Failed to update password
                    string script = "Swal.fire('Error', 'Failed to update the password. Please try again.', 'error');";
                    ClientScript.RegisterStartupScript(this.GetType(), "passwordUpdateFailed", script, true);
                }
            }
            else
            {
                // Incorrect current password
                string script = "Swal.fire('Error', 'The current password is incorrect. Please try again.', 'error');";
                ClientScript.RegisterStartupScript(this.GetType(), "incorrectPasswordAlert", script, true);
            }
        }
        private bool IsPasswordCorrect(string userName, string currentPassword)
        {
            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                string query = "SELECT COUNT(*) FROM dbo.Users WHERE UserName = @UserName AND Password = @Password";

                using (SqlCommand command = new SqlCommand(query, connection))
                {
                    command.Parameters.AddWithValue("@UserName", userName);
                    command.Parameters.AddWithValue("@Password", currentPassword); // Hashing recommended in practice

                    connection.Open();
                    int count = Convert.ToInt32(command.ExecuteScalar());
                    return count > 0;
                }
            }
        }
        private bool UpdatePassword(string userName, string newPassword)
        {
            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                string query = "UPDATE dbo.Users SET Password = @NewPassword WHERE UserName = @UserName";

                using (SqlCommand command = new SqlCommand(query, connection))
                {
                    command.Parameters.AddWithValue("@NewPassword", newPassword); // Hashing recommended in practice
                    command.Parameters.AddWithValue("@UserName", userName);

                    connection.Open();
                    try
                    {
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
    }
}