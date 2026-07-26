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
    public partial class Register : System.Web.UI.Page
    {
        private string connectionString = ConfigurationManager.ConnectionStrings["Green_ThreadsConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void SignUpButton_Click(object sender, EventArgs e)
        {
            string fullName = TextBoxFullName.Text;
            string userName = TextBoxUsername.Text;
            string password = TextBoxPassword.Text; // Ensure you hash passwords

            if (IsUserExists(userName))
            {
                // Username already exists
                string script = "Swal.fire('Error', 'Username already exists. Please try again.', 'error');";
                ClientScript.RegisterStartupScript(this.GetType(), "duplicateUserAlert", script, true);
            }
            else if (RegisterNewUser(fullName, userName, password))
            {
                // Successful registration
                string script = "Swal.fire({title: 'Success', text: 'Registration successful!', icon: 'success'}).then(() => { window.location.href = 'Login.aspx'; });";
                ClientScript.RegisterStartupScript(this.GetType(), "successRegisterAlert", script, true);

                Session["Username"] = userName;
            }
            else
            {
                // Failed registration
                string script = "Swal.fire('Error', 'Registration failed. Please try again.', 'error');";
                ClientScript.RegisterStartupScript(this.GetType(), "errorRegisterAlert", script, true);
            }
        }

        private bool IsUserExists(string userName)
        {
            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                string query = "SELECT COUNT(*) FROM dbo.Users WHERE UserName = @UserName"; // Check if username already exists

                using (SqlCommand command = new SqlCommand(query, connection))
                {
                    command.Parameters.AddWithValue("@UserName", userName);

                    connection.Open();
                    int count = Convert.ToInt32(command.ExecuteScalar());
                    return count > 0;
                }
            }
        }

        private bool RegisterNewUser(string fullName, string userName, string password)
        {
            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                string query = @"
                INSERT INTO dbo.Users (FullName, UserName, Password, UserRoleId)
                VALUES (@FullName, @UserName, @Password, 2)"; // Assuming 2 is the role ID for users

                using (SqlCommand command = new SqlCommand(query, connection))
                {
                    command.Parameters.AddWithValue("@FullName", fullName);
                    command.Parameters.AddWithValue("@UserName", userName);
                    command.Parameters.AddWithValue("@Password", password); // Hash passwords in practice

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