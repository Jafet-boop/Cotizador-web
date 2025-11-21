using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Threading.Tasks;
using System.Web;

namespace PUCotizador.DAL
{
    public class FCotizacionDAL
    {
        private readonly string connectionString = ConfigurationManager.ConnectionStrings["ConectaOn"].ConnectionString;

        public async Task<int> ObtenerUltimoDesgloseAsync()
        {
            int ultimodesglose = 0;

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                SqlCommand command = new SqlCommand("ObtenerUltimoIdDesglose", connection);
                command.CommandType = CommandType.StoredProcedure;

                try
                {
                    await connection.OpenAsync();
                    object result = await command.ExecuteScalarAsync();

                    if (result != null && result != DBNull.Value)
                    {
                        ultimodesglose = Convert.ToInt32(result);
                    }
                }
                catch (Exception ex)
                {
                    // Manejar la excepción según corresponda
                    throw new Exception("Error al obtener el último ID de desglose de forma asíncrona", ex);
                }
            }

            return ultimodesglose;
        }

        public int ObtenerUltimoFrancesa()
        {
            int ultimofrances = 0;

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                SqlCommand command = new SqlCommand("ObtenerUltimoIdFrancesa", connection);
                command.CommandType = CommandType.StoredProcedure;

                connection.Open();
                object result = command.ExecuteScalar();


                if (result != null && result != DBNull.Value)
                {
                    ultimofrances = Convert.ToInt32(result);
                }
            }
            return ultimofrances;
        }

        public async Task<DataTable> CotizarAsync(int desgloseId, int usuarioId)
        {
            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                using (SqlCommand command = new SqlCommand("Cotizar_frances", connection))
                {
                    command.CommandType = CommandType.StoredProcedure;
                    command.Parameters.AddWithValue("@DesgloseId", desgloseId);
                    command.Parameters.AddWithValue("@UsuarioId", usuarioId);

                    DataTable resultTable = new DataTable();

                    try
                    {
                        await connection.OpenAsync();
                        using (SqlDataAdapter adapter = new SqlDataAdapter(command))
                        {
                            await Task.Run(() => adapter.Fill(resultTable));
                        }
                    }
                    catch (Exception ex)
                    {
                        // Manejar la excepción según corresponda
                        throw new Exception("Error al ejecutar el procedimiento almacenado 'Cotizar' de forma asíncrona", ex);
                    }

                    return resultTable;
                }
            }
        }

        public async Task EliminarCotizacionesDelMesFrancesasAsync()
        {
            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                SqlCommand command = new SqlCommand("EliminarCotizacionesNoMesActualFrancesas", connection);
                command.CommandType = CommandType.StoredProcedure;

                await connection.OpenAsync();
                await command.ExecuteNonQueryAsync();
            }
        }
    }
}