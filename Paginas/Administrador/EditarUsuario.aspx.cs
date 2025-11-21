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
    public partial class EditarUsuario : System.Web.UI.Page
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
                            txtNombre.Text = reader["Nombre"].ToString();
                            txtCorreo.Text = reader["correo"].ToString();
                            txtpasswd.Text = reader["passwd"].ToString();
                            ddlrol.SelectedValue = reader["rol"].ToString();

                        }
                    }
                }
            }
        }


        protected void btnConfirmarGuardar_Click(object sender, EventArgs e)
        {
            string id = Request.QueryString["id"];
            if (!string.IsNullOrEmpty(id))
            {
                string connectionString = WebConfigurationManager.ConnectionStrings["ConectaOn"].ConnectionString;
                string query = "UPDATE Usuarios SET Nombre = @Nombre, correo = @Correo, passwd = @Passwd, rol = @Rol WHERE IdUsuarios = @IdUsuarios";

                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@IdUsuarios", id);

                        // Solo actualizar si hay cambios y no están en blanco
                        if (!string.IsNullOrWhiteSpace(txtNombre.Text))
                        {
                            cmd.Parameters.AddWithValue("@Nombre", txtNombre.Text);
                        }
                        else
                        {
                            cmd.Parameters.AddWithValue("@Nombre", DBNull.Value);
                        }

                        if (!string.IsNullOrWhiteSpace(txtCorreo.Text))
                        {
                            cmd.Parameters.AddWithValue("@Correo", txtCorreo.Text);
                        }
                        else
                        {
                            cmd.Parameters.AddWithValue("@Correo", DBNull.Value);
                        }

                        if (!string.IsNullOrWhiteSpace(txtpasswd.Text))
                        {
                            cmd.Parameters.AddWithValue("@Passwd", txtpasswd.Text);
                        }
                        else
                        {
                            cmd.Parameters.AddWithValue("@Passwd", DBNull.Value);
                        }

                        if (!string.IsNullOrWhiteSpace(ddlrol.SelectedValue))
                        {
                            cmd.Parameters.AddWithValue("@Rol", ddlrol.SelectedValue);
                        }
                        else
                        {
                            cmd.Parameters.AddWithValue("@Rol", DBNull.Value);
                        }

                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                Response.Redirect("MostrarUsuarios.aspx");
            }
        }
    }
}



