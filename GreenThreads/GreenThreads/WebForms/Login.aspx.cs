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
    public partial class Login : System.Web.UI.Page
    {
        private string connectionString = ConfigurationManager.ConnectionStrings["Green_ThreadsConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // Any logic to execute on page load can be added here.
        }

        protected void LoginButton_Click(object sender, EventArgs e)
        {
            string userName = TextBoxUsername.Text.Trim();
            string password = TextBoxPassword.Text.Trim(); // Password should be hashed in practice

            int userId = GetUserId(userName, password);

            if (userId != -1)
            {
                // Store username and userID in session
                Session["Username"] = userName;
                Session["UserID"] = userId;

                int userRoleId = GetUserRoleId(userName, password);

                // Redirect to appropriate page based on UserRoleId
                if (userRoleId == 1) // Admin
                {
                    string script = "Swal.fire({title: 'Success', text: 'Login successful!', icon: 'success'}).then(() => { window.location.href = 'AdminHome.aspx'; });";
                    ClientScript.RegisterStartupScript(this.GetType(), "successAdminAlert", script, true);
                }
                else if (userRoleId == 2) // Regular User
                {
                    string script = "Swal.fire({title: 'Success', text: 'Login successful!', icon: 'success'}).then(() => { window.location.href = 'LandingPage.aspx'; });";
                    ClientScript.RegisterStartupScript(this.GetType(), "successUserAlert", script, true);
                }
                else
                {
                    string script = "Swal.fire({title: 'Unauthorized', text: 'You do not have access to this system.', icon: 'warning'});";
                    ClientScript.RegisterStartupScript(this.GetType(), "unauthorizedAlert", script, true);
                }
            }
            else
            {
                // Invalid login attempt
                string script = "Swal.fire('Error', 'Invalid username or password.', 'error');";
                ClientScript.RegisterStartupScript(this.GetType(), "loginErrorAlert", script, true);
            }
        }

        private int GetUserRoleId(string userName, string password)
        {
            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                string query = @"
                SELECT UserRoleId 
                FROM dbo.Users 
                WHERE UserName = @UserName AND Password = @Password"; // Ensure you hash passwords in practice

                using (SqlCommand command = new SqlCommand(query, connection))
                {
                    command.Parameters.AddWithValue("@UserName", userName);
                    command.Parameters.AddWithValue("@Password", password); // Hash passwords in production

                    connection.Open();
                    object result = command.ExecuteScalar();
                    if (result != null)
                    {
                        return Convert.ToInt32(result); // Return the UserRoleId
                    }
                    else
                    {
                        return -1; // Return -1 if user is not found
                    }
                }
            }
        }

        private int GetUserId(string userName, string password)
        {
            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                string query = @"
                SELECT UserID 
                FROM dbo.Users 
                WHERE UserName = @UserName AND Password = @Password"; // Hash passwords in production

                using (SqlCommand command = new SqlCommand(query, connection))
                {
                    command.Parameters.AddWithValue("@UserName", userName);
                    command.Parameters.AddWithValue("@Password", password);

                    connection.Open();
                    object result = command.ExecuteScalar();
                    if (result != null)
                    {
                        return Convert.ToInt32(result); // Return the UserID
                    }
                    else
                    {
                        return -1; // Return -1 if user is not found
                    }
                }
            }
        }
    }
}