using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Data.SqlClient;
using System.Web;
using System.Configuration;


namespace ClassLibrary1
{
    public class Class1
    {
        public class Authenticate
        {
            public static object ConfigurationManager { get; private set; }
            public static bool AuthenticateUser(string username, string password, out int roleId)
            {
                roleId = 0;
                string connectionString = ConfigurationManager.ConnectionString["iShuttle"].ConnectionString;
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    conn.Open();
                    string query = @"SELECT roleId FROM Users WHERE Username = @username AND Password = @password";
                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@username", username);
                    cmd.Parameters.AddWithValue("@password", password);
                    SqlDataReader reader = cmd.ExecuteReader();
                    if (reader.Read())
                    {
                        roleId = reader.GetInt32(0);
                        return true;
                    }
                }
                return false;
            }


            public static void RedirectAfterLogin(int roleId)
            {
                string redirectPage = "";
                switch (roleId)
                {
                    case 1002: //admin
                        redirectPage = "~/RequetsPerRoute.aspx";
                        break;

                    case 1001: // Student
                        redirectPage = "~/StudentLandingPage.aspx";
                        break;

                    default:
                        break;
                }

                if (!string.IsNullOrEmpty(redirectPage))
                {
                    throw new Exception($"Redirect to: {redirectPage}");
                }
            }
        }
    }
}
    

