using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PUCotizador.Paginas.Administrador
{
    public partial class NuevoUsuario : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnNuevoUsuario_Click(object sender, EventArgs e)
        {
            // Recupera los valores ingresados en los controles de la página
            string nombre = txtNombre.Text.Trim();
            string correo = txtCorreo.Text.Trim();
            string contrasena = txtContrasena.Text.Trim();
            string rol = ddRol.SelectedValue;

            // Cadena de conexión desde web.config
            string connectionString = WebConfigurationManager.ConnectionStrings["ConectaOn"].ConnectionString;

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                // Consulta SQL para insertar un nuevo usuario
                string query = "INSERT INTO Usuarios (Nombre, correo, passwd, rol) VALUES (@Nombre, @Correo, @Contrasena, @Rol)";

                using (SqlCommand command = new SqlCommand(query, connection))
                {
                    // Agrega parámetros al comando SQL
                    command.Parameters.AddWithValue("@Nombre", nombre);
                    command.Parameters.AddWithValue("@Correo", correo);
                    command.Parameters.AddWithValue("@Contrasena", contrasena);
                    command.Parameters.AddWithValue("@Rol", rol);

                    try
                    {
                        // Abre la conexión y ejecuta la consulta
                        connection.Open();
                        command.ExecuteNonQuery();
                        connection.Close();

                        // Muestra un mensaje de éxito
                        ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Usuario agregado exitosamente'); window.location='MostrarUsuarios.aspx';", true);
                    }
                    catch (Exception ex)
                    {
                        // Maneja cualquier error que pueda ocurrir
                        ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Error: " + ex.Message + "');", true);
                    }
                }
            }
        }
    }
}
