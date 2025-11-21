using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;

namespace PUCotizador.DAL
{
    public class COnduladasDAL
    {
        private readonly string connectionString = ConfigurationManager.ConnectionStrings["ConectaOn"].ConnectionString;

        public void InsertOnduladas(int marcaId, string areaPrueba, int porcentajeOnda, int tipoTelaId, string modelo, string color, decimal ancho, decimal alto, string acoplamiento, int instalacionId, int aperturaId, string NombreCliente)
        {
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand("O_llenado", con))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@MarcaId", marcaId);
                    cmd.Parameters.AddWithValue("@AreaPrueba", areaPrueba);
                    cmd.Parameters.AddWithValue("@PorcentajeOnda", porcentajeOnda);
                    cmd.Parameters.AddWithValue("@TipoTelaId", tipoTelaId);
                    cmd.Parameters.AddWithValue("@Modelo", modelo);
                    cmd.Parameters.AddWithValue("@Color", color);
                    cmd.Parameters.AddWithValue("@Ancho", ancho);
                    cmd.Parameters.AddWithValue("@Alto", alto);
                    cmd.Parameters.AddWithValue("@Acoplamiento", acoplamiento);
                    cmd.Parameters.AddWithValue("@InstalacionId", instalacionId);
                    cmd.Parameters.AddWithValue("@AperturaId", aperturaId);
                    cmd.Parameters.AddWithValue("@NombreCliente", NombreCliente);

                    con.Open();
                    cmd.ExecuteNonQuery();
                }
            }
        }
    }
}