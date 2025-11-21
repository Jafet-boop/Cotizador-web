using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;

namespace PUCotizador.DAL
{
    public class FDesgloseDAL
    {
        private readonly string connectionString = ConfigurationManager.ConnectionStrings["ConectaOn"].ConnectionString;

        public void EjecutarComponentesFrances(int francesId)
        {
            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                SqlCommand command = new SqlCommand("Componentes_Frances", connection);
                command.CommandType = CommandType.StoredProcedure;
                command.Parameters.AddWithValue("@francesId", francesId);

                connection.Open();
                command.ExecuteNonQuery();
            }
        }
    }
}