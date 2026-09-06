using System.Configuration;
using System.Data.OleDb;

namespace PikudHaOref.Server
{
    public static class Connection
    {
        // Returns an open connection to the Access database
        public static OleDbConnection GetConnection()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["PikudHaOrefDB"].ConnectionString;
            OleDbConnection connection = new OleDbConnection(connectionString);
            connection.Open();
            return connection;
        }
    }
}
