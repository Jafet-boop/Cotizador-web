using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;

namespace PUCotizador.DAL
{
    public class FrancesDAL
    {

        private readonly string connectionString = ConfigurationManager.ConnectionStrings["ConectaOn"].ConnectionString;

        public void LlenadoFrances(int marcaId, string areaPrueba, int tipoTelaId, string modelo, string color, decimal ancho, decimal alto, string acoplamiento, int instalacionId, int aperturaId, string NombreClientef)
        {

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                using (SqlCommand command = new SqlCommand("llenado_frances", connection))
                {
                    command.CommandType = CommandType.StoredProcedure;
                    command.Parameters.AddWithValue("@MarcaId", marcaId);
                    command.Parameters.AddWithValue("@AreaPrueba", areaPrueba);
                    command.Parameters.AddWithValue("@TipoTelaId", tipoTelaId);
                    command.Parameters.AddWithValue("@Modelo", modelo);
                    command.Parameters.AddWithValue("@Color", color);
                    command.Parameters.AddWithValue("@Ancho", ancho);
                    command.Parameters.AddWithValue("@Alto", alto);
                    command.Parameters.AddWithValue("@Acoplamiento", acoplamiento);
                    command.Parameters.AddWithValue("@InstalacionId", instalacionId);
                    command.Parameters.AddWithValue("@AperturaId", aperturaId);
                    command.Parameters.AddWithValue("@NombreClientef", NombreClientef);

                    try
                    {
                        connection.Open();
                        command.ExecuteNonQuery();
                    }
                    catch (Exception ex)
                    {
                        // Manejo de errores
                        Console.WriteLine(ex.Message);
                        throw; // Lanzar la excepción para manejarla en la BLL
                    }
                }
            }
        }
    }
}