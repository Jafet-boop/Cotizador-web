using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;

namespace PUCotizador.DAL
{
    public class OnduladasDAL
    {
        private readonly string connectionString = ConfigurationManager.ConnectionStrings["ConectaOn"].ConnectionString;

        public void EjecutarDesgloseComponentes(int onduladosId)
        {
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand("On_Desglose_Componentes", con))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@OnduladosId", onduladosId);

                    con.Open();
                    cmd.ExecuteNonQuery();
                }
            }
        }
    }
}

// DAL/OnduladasDAL.cs