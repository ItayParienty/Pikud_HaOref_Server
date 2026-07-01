using System;
using System.Data.OleDb;

namespace Pikud_HaOref
{
    public class Connection
    {
        // Connection string for Microsoft Access database
        private static string _connectionString = @"Provider=Microsoft.ACE.OLEDB.12.0;Data Source=|DataDirectory|\Pikud_HaOref_DB.accdb";

        // Returns an open connection to the database
        public static OleDbConnection GetConnection()
        {
            OleDbConnection con = new OleDbConnection(_connectionString);
            con.Open();
            return con;
        }
    }
}