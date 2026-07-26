using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Configuration;
using System.Data.SqlClient;

namespace GreenThreads.Classes
{
    public class ListedItem
    {
        // Class Attributes
        public int ItemID { get; set; }
        public string ItemName { get; set; }
        public int Size { get; set; }
        public string Category { get; set; }
        public string Color { get; set; }
        public string Condition { get; set; }
        public decimal Price { get; set; }
        public string Description { get; set; }
        public byte[] Picture { get; set; }
        public DateTime DateAdded { get; set; }
    }

    public class ListedItemDataAccess
    {
        private string connectionString;

        public ListedItemDataAccess()
        {
            connectionString = ConfigurationManager.ConnectionStrings["Green_ThreadsConnectionString"].ConnectionString;
        }

        public List<ListedItem> GetListedItems()
        {
            List<ListedItem> listedItems = new List<ListedItem>();

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                string query = "SELECT ItemID, ItemName, Size, Category, Color, Condition, Price, Description, Picture, DateAdded FROM Sell";
                SqlCommand command = new SqlCommand(query, connection);
                connection.Open();
                SqlDataReader reader = command.ExecuteReader();

                while (reader.Read())
                {
                    ListedItem item = new ListedItem
                    {
                        ItemID = reader["ItemID"] != DBNull.Value ? Convert.ToInt32(reader["ItemID"]) : 0,
                        ItemName = reader["ItemName"] != DBNull.Value ? Convert.ToString(reader["ItemName"]) : string.Empty,
                        Size = reader["Size"] != DBNull.Value && int.TryParse(reader["Size"].ToString(), out int size) ? size : 0,
                        Category = reader["Category"] != DBNull.Value ? Convert.ToString(reader["Category"]) : string.Empty,
                        Color = reader["Color"] != DBNull.Value ? Convert.ToString(reader["Color"]) : string.Empty,
                        Condition = reader["Condition"] != DBNull.Value ? Convert.ToString(reader["Condition"]) : string.Empty,
                        Price = reader["Price"] != DBNull.Value && decimal.TryParse(reader["Price"].ToString(), out decimal price) ? price : 0.0m,
                        Description = reader["Description"] != DBNull.Value ? Convert.ToString(reader["Description"]) : string.Empty,
                        Picture = reader["Picture"] != DBNull.Value ? (byte[])reader["Picture"] : null,
                        DateAdded = reader["DateAdded"] != DBNull.Value && DateTime.TryParse(reader["DateAdded"].ToString(), out DateTime dateAdded) ? dateAdded : DateTime.MinValue
                    };
                    listedItems.Add(item);
                }
            }

            return listedItems;
        }
    }
}