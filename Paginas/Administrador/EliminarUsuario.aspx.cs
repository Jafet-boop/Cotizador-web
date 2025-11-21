using System;
using System.Collections;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Drawing;
using System.Linq;
using System.Web;
using System.Web.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PUCotizador.Paginas.Administrador
{
    public partial class EliminarUsuario : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string id = Request.QueryString["id"];
                if (!string.IsNullOrEmpty(id))
                {
                    CargarUsuarios(id);
                }
                else
                {
                    Response.Redirect("MostarUsuarios.aspx");
                }
            }
        }

        private void CargarUsuarios(string id)
        {
            string connectionString = WebConfigurationManager.ConnectionStrings["ConectaOn"].ConnectionString;
            string query = "SELECT * FROM Usuarios WHERE IdUsuarios = @IdUsuarios";

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@IdUsuarios", id);
                    con.Open();

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            lblNombre.Text = reader["Nombre"].ToString();
                            lblCorreo.Text = reader["correo"].ToString();
                            lblPasswd.Text = reader["passwd"].ToString();
                            lblrol.Text = reader["rol"].ToString();
                        }
                    }
                }
            }
        }

        protected void btnConfirmarEliminar_Click(object sender, EventArgs e)
        {
            string id = Request.QueryString["id"];
            if (!string.IsNullOrEmpty(id))
            {
                bool eliminado = EliminarUsuarioPorId(id);

                if (eliminado)
                {
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Usuario eliminado'); window.location='MostrarUsuarios.aspx';", true);
                }
                else
                {
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('El usuario no se pudo borrar');", true);
                }
            }
        }

        private bool EliminarUsuarioPorId(string id)
        {
            bool eliminado = false;
            string connectionString = WebConfigurationManager.ConnectionStrings["ConectaOn"].ConnectionString;
            string query = "DELETE FROM Usuarios WHERE IdUsuarios = @IdUsuarios";

            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@IdUsuarios", id);
                        con.Open();
                        int rowsAffected = cmd.ExecuteNonQuery();
                        eliminado = rowsAffected > 0;
                    }
                }
            }
            catch (Exception)
            {
                // Aquí puedes agregar lógica de registro de errores si es necesario.
                eliminado = false;
            }

            return eliminado;
        }
    }
}


