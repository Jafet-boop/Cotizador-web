using System;
using System.Threading.Tasks;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using PUCotizador.DAL;

namespace PUCotizador.DAL
{
    public class UsuariosDAL
    {
        private string dbconexion;

        public UsuariosDAL()
        {
            dbconexion = ConfigurationManager.ConnectionStrings["ConectaOn"].ConnectionString;
        }

        public async Task<bool> ValidarInicioSesion(string correo, string contraseña)
        {
            bool inicioSesionExitoso = false;

            using (SqlConnection connection = new SqlConnection(dbconexion))
            {
                SqlCommand command = new SqlCommand("ValidarInicioSesion", connection);
                command.CommandType = CommandType.StoredProcedure;
                command.Parameters.AddWithValue("@Correo", correo);
                command.Parameters.AddWithValue("@Contraseña", contraseña);

                try
                {
                    await connection.OpenAsync();
                    int count = (int)await command.ExecuteScalarAsync();
                    if (count > 0)
                    {
                        inicioSesionExitoso = true;
                    }
                }
                catch (Exception)
                {
                    inicioSesionExitoso = false;
                }
            }
            return inicioSesionExitoso;
        }

        public async Task<string> ObtenerRolUsuario(string correo)
        {
            string rol = "";

            using (SqlConnection connection = new SqlConnection(dbconexion))
            {
                SqlCommand command = new SqlCommand("ObtenerRolUsuario", connection);
                command.CommandType = CommandType.StoredProcedure;
                command.Parameters.AddWithValue("@Correo", correo);

                try
                {
                    await connection.OpenAsync();
                    rol = (string)await command.ExecuteScalarAsync();
                }
                catch (Exception)
                {
                    rol = "";
                }
            }

            return rol;
        }

        public async Task<int> ObtenerIdUsuariosPorCorreo(string correo)
        {
            int userID = 0;

            using (SqlConnection connection = new SqlConnection(dbconexion))
            {
                SqlCommand command = new SqlCommand("ObtenerIdUsuariosPorCorreo", connection);
                command.CommandType = CommandType.StoredProcedure;
                command.Parameters.AddWithValue("@Correo", correo); 

                try
                {
                    await connection.OpenAsync();
                    userID = (int)await command.ExecuteScalarAsync();
                }
                catch (Exception)
                {
                    userID = 0;
                }
            }

            return userID;
        }
    }
}

   
