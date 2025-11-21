using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web.Configuration;
using System.Web.Script.Serialization;
using System.Web.UI;

namespace PUCotizador.Paginas.Administrador
{
    public partial class Nuevo_Color : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string id = Request.QueryString["id"];
                if (!string.IsNullOrEmpty(id))
                {
                    CargarInventario(id);
                }
                else
                {
                    Response.Redirect("MostarInventario.aspx");
                }
            }
        }

        private void CargarInventario(string id)
        {
            string connectionString = WebConfigurationManager.ConnectionStrings["ConectaOn"].ConnectionString;
            string query = "SELECT * FROM ListaTelas WHERE IdTela = @IdTela";

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@IdTela", id);
                    con.Open();

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            lblIdTela.Text = reader["IdTela"].ToString();
                            lblEstatus.Text = reader["Estatus"].ToString();
                            lblTipoTelaId.Text = reader["TipoTelaId"].ToString();
                            lblModelo.Text = reader["Modelo"].ToString();
                            lblMarcaId.Text = reader["MarcaId"].ToString();

                            // Assuming colors are stored in JSON format
                            string colorJson = reader["Color"].ToString();
                            List<string> colors = new JavaScriptSerializer().Deserialize<List<string>>(colorJson);
                            txbColor.Text = string.Join(", ", colors);

                            lblAnchoRollo.Text = reader["Ancho_Rollo"].ToString();
                            lblPrecioMlCorte.Text = reader["PRECIOMLXCORTE"].ToString();
                            lblPrecioRollo.Text = reader["PRECIOMLXROLLO"].ToString();
                            lblPrecioMLCorteIVA.Text = reader["PRECIOMLCORTEIVA"].ToString();
                            lblPrecioMLRolloIVA.Text = reader["PRECIOMLROLLOIVA"].ToString();
                            lblCostoXM2.Text = reader["COSTOXM2"].ToString();
                        }
                    }
                }
            }
        }

        protected void btnConfirmarAgregarColor_Click(object sender, EventArgs e)
        {
            string connectionString = WebConfigurationManager.ConnectionStrings["ConectaOn"].ConnectionString;
            string updateQuery = "UPDATE ListaTelas SET Color = @Color WHERE IdTela = @IdTela";

            // Split the colors by comma and trim any extra spaces
            List<string> colors = txbColor.Text.Split(',').Select(c => c.Trim()).ToList();

            // Serialize the list of colors to JSON
            string colorJson = new JavaScriptSerializer().Serialize(colors);

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(updateQuery, con))
                {
                    cmd.Parameters.AddWithValue("@Color", colorJson);
                    cmd.Parameters.AddWithValue("@IdTela", lblIdTela.Text);
                    con.Open();
                    cmd.ExecuteNonQuery();
                }
            }
            Response.Redirect("MostarInventario.aspx");
        }
    }
}
