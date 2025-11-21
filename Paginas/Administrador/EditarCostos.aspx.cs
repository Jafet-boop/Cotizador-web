using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PUCotizador.Paginas.Administrador
{
    public partial class EditarCostos : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Request.QueryString["IdMaterial"] != null)
                {
                    int idMaterial = Convert.ToInt32(Request.QueryString["IdMaterial"]);
                }
                else
                {
                    Response.Redirect("MostrarCostos.aspx");
                }
            }
        }

    

    protected void btnGuardar_Click(object sender, EventArgs e)
        {
            if (Request.QueryString["IdMaterial"] != null)
            {
                int idMaterial = Convert.ToInt32(Request.QueryString["IdMaterial"]); // Corregido de IdMarca a IdMaterial
                decimal nuevoPrecio;

                if (decimal.TryParse(txtPrecioUnitario.Text, out nuevoPrecio))
                {
                    string connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["ConectaOn"].ConnectionString;
                    using (SqlConnection connection = new SqlConnection(connectionString))
                    {
                        string query = "UPDATE Materiales_Costos SET precio_unitario = @nuevoPrecio WHERE IdMaterial = @idMaterial";
                        using (SqlCommand cmd = new SqlCommand(query, connection))
                        {
                            cmd.Parameters.AddWithValue("@nuevoPrecio", nuevoPrecio);
                            cmd.Parameters.AddWithValue("@idMaterial", idMaterial);

                            connection.Open();
                            cmd.ExecuteNonQuery();
                            connection.Close();
                        }
                    }
                    Response.Redirect("MostrarCostos.aspx");
                }
            }
        }
    }
}