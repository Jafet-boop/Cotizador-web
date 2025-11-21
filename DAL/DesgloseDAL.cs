using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Diagnostics.Contracts;
using System.Threading.Tasks;

namespace PUCotizador.DAL
{
    public class DesgloseDAL
    {
        private readonly string connectionString = ConfigurationManager.ConnectionStrings["ConectaOn"].ConnectionString;


        //----obtiene ultimo desglose---
        public async Task<int> ObtenerUltimoIdDesgloseAsync()
        {
            int ultimoId = 0;
            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    SqlCommand command = new SqlCommand("ObtenerUltimoIdDes", connection);
                    command.CommandType = CommandType.StoredProcedure;

                    await connection.OpenAsync();
                    object result = await command.ExecuteScalarAsync();

                    if (result != null && result != DBNull.Value)
                    {
                        ultimoId = Convert.ToInt32(result);
                    }
                }
            }
            catch (Exception ex)
            {
                // Manejar la excepción o registrarla según sea necesario
                Console.WriteLine("Error al obtener el último ID de desglose: " + ex.Message);
            }

            return ultimoId;
        }


        //Carga ultimo id de cortinas onduladas

        public async Task<int> obtenerultimoidOnduladasAsync()
        {
            int onduladasid = 0;

            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    SqlCommand command = new SqlCommand("ObtenerUltimoIdCort", connection);
                    command.CommandType = CommandType.StoredProcedure;

                    await connection.OpenAsync();
                    object result = await command.ExecuteScalarAsync();

                    if (result != null && result != DBNull.Value)
                    {
                        onduladasid = Convert.ToInt32(result);
                    }
                }
            }
            catch (Exception ex)
            {
                // Manejar la excepción o registrarla según sea necesario
                Console.WriteLine("Error al obtener el último ID de desglose: " + ex.Message);
            }

            return onduladasid;
        }

    
        //----carga tabla de cotizacion---
        public async Task<DataTable> GetCotizacionAsync(int desgloseId, int usuarioId)
        {
            DataTable dt = new DataTable();
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    using (SqlCommand cmd = new SqlCommand("On_Cotizacion", con))
                    {
                        cmd.CommandType = CommandType.StoredProcedure;
                        cmd.Parameters.AddWithValue("@DesgloseId", desgloseId);
                        cmd.Parameters.AddWithValue("@UsuarioId", usuarioId);

                        await con.OpenAsync();
                        using (SqlDataReader reader = await cmd.ExecuteReaderAsync())
                        {
                            dt.Load(reader);
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                // Manejar la excepción o registrarla según sea necesario
                Console.WriteLine("Error al obtener la cotización: " + ex.Message);
            }

            return dt;
        }

    //---obtiene la corización con el ultimo id de desglose y pide como párametro el usuarioId para arrojar el precio correcto---
        public async Task<DataTable> ObtenerCotizacionConUltimoId(int usuarioId)
        {
            int ultimoIdDesglose = await ObtenerUltimoIdDesgloseAsync();
            DataTable cotizacion = GetCotizacion(ultimoIdDesglose, usuarioId);
            return cotizacion;
        }

    //---Obtiene la cotización final---
        private DataTable GetCotizacion(int desgloseId, int usuarioId)
        {
            DataTable dt = new DataTable();
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    using (SqlCommand cmd = new SqlCommand("On_Cotizacion", con))
                    {
                        cmd.CommandType = CommandType.StoredProcedure;
                        cmd.Parameters.AddWithValue("@DesgloseId", desgloseId);
                        cmd.Parameters.AddWithValue("@UsuarioId", usuarioId);

                        con.Open();
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            dt.Load(reader);
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                // Manejar la excepción o registrarla según sea necesario
                Console.WriteLine("Error al obtener la cotización: " + ex.Message);
            }

            return dt;
        }

        public async Task EliminarCotizacionesDelMesAsync()
        {
            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                SqlCommand command = new SqlCommand("EliminarCotizacionesNoMesActual", connection);
                command.CommandType = CommandType.StoredProcedure;

                await connection.OpenAsync();
                await command.ExecuteNonQueryAsync();
            }
        }
    }
}
