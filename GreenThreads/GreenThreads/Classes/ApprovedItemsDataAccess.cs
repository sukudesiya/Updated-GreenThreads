using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Configuration;
using System.Data.SqlClient;



namespace GreenThreads.Classes
{
    public class ApprovedItemsDataAccess
    {
        private readonly string connectionString;

        public ApprovedItemsDataAccess()
        {
            connectionString = ConfigurationManager.ConnectionStrings["Green_ThreadsConnectionString"].ConnectionString;
        }

        public List<Item> GetApprovedItems()
        {
            List<Item> items = new List<Item>();

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "SELECT * FROM ApprovedItems";
                SqlCommand cmd = new SqlCommand(query, conn);
                conn.Open();
                SqlDataReader reader = cmd.ExecuteReader();

                while (reader.Read())
                {
                    items.Add(new Item
                    {
                        ItemID = Convert.ToInt32(reader["ItemID"]),
                        ItemName = reader["ItemName"].ToString(),
                        Size = reader["Size"].ToString(),
                        Category = reader["Category"].ToString(),
                        Color = reader["Color"].ToString(),
                        Condition = reader["Condition"].ToString(),
                        Price = Convert.ToDecimal(reader["Price"]),
                        Description = reader["Description"].ToString(),
                        Picture = (byte[])reader["Picture"],
                        DateAdded = Convert.ToDateTime(reader["DateAdded"])
                    });
                }
            }

            return items;
        }
    }

    public class Item
    {
        public int ItemID { get; set; }
        public string ItemName { get; set; }
        public string Size { get; set; }
        public string Category { get; set; }
        public string Color { get; set; }
        public string Condition { get; set; }
        public decimal Price { get; set; }
        public string Description { get; set; }
        public byte[] Picture { get; set; }
        public DateTime DateAdded { get; set; }
    }
}