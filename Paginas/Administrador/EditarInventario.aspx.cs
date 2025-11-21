using System;
using System.Data.SqlClient;
using System.Web.Configuration;

namespace PUCotizador.Paginas.Administrador
{
    public partial class EditarInventario : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string id = Request.QueryString["id"];
                if (!string.IsNullOrEmpty(id))
                {
                    LoadInventoryData(id);
                }
                else
                {
                    Response.Redirect("MostarInventario.aspx");
                }
            }
        }

        private void LoadInventoryData(string id)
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
                            ddlEstatus.SelectedValue = reader["Estatus"].ToString();
                            lblTipoTelaId.Text = reader["TipoTelaId"].ToString();
                            lblModelo.Text = reader["Modelo"].ToString();
                            lblMarcaId.Text = reader["MarcaId"].ToString();
                            lblColor.Text = reader["Color"].ToString();
                            lblAnchoRollo.Text = reader["Ancho_Rollo"].ToString();
                            txtPrecioMLCorte.Text = reader["PRECIOMLXCORTE"].ToString();
                            txtPrecioMLRollo.Text = reader["PRECIOMLXROLLO"].ToString();
                            lblPrecioMLCorteIVA.Text = reader["PRECIOMLCORTEIVA"].ToString();
                            lblPrecioMLRolloIVA.Text = reader["PRECIOMLROLLOIVA"].ToString();
                            lblCostoXM2.Text = reader["COSTOXM2"].ToString();
                        }
                    }
                }
            }
        }

        protected void btnConfirmarGuardar_Click(object sender, EventArgs e)
        {
            string connectionString = WebConfigurationManager.ConnectionStrings["ConectaOn"].ConnectionString;
            string updateQuery = "UPDATE ListaTelas SET Estatus = @Estatus, PRECIOMLXCORTE = @PrecioMLCorte, PRECIOMLCORTEIVA = @PrecioMLCorteIVA, PRECIOMLXROLLO = @PrecioMLRollo, PRECIOMLROLLOIVA = @PrecioMLRolloIVA, COSTOXM2 = @CostoXM2 WHERE IdTela = @IdTela";

            decimal precioMLCorte = Convert.ToDecimal(txtPrecioMLCorte.Text);
            decimal precioMLRollo = Convert.ToDecimal(txtPrecioMLRollo.Text);
            decimal anchoRollo = Convert.ToDecimal(lblAnchoRollo.Text);

            decimal precioMLCorteIVA = precioMLCorte * 1.16m;
            decimal precioMLRolloIVA = precioMLRollo * 1.16m;
            decimal costoXM2 = precioMLRolloIVA / anchoRollo;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(updateQuery, con))
                {
                    cmd.Parameters.AddWithValue("@Estatus", ddlEstatus.SelectedValue);
                    cmd.Parameters.AddWithValue("@PrecioMLCorte", precioMLCorte);
                    cmd.Parameters.AddWithValue("@PrecioMLCorteIVA", precioMLCorteIVA);
                    cmd.Parameters.AddWithValue("@PrecioMLRollo", precioMLRollo);
                    cmd.Parameters.AddWithValue("@PrecioMLRolloIVA", precioMLRolloIVA);
                    cmd.Parameters.AddWithValue("@CostoXM2", costoXM2);
                    cmd.Parameters.AddWithValue("@IdTela", lblIdTela.Text);

                    con.Open();
                    cmd.ExecuteNonQuery();
                }
            }

            lblPrecioMLCorteIVA.Text = precioMLCorteIVA.ToString("F2");
            lblPrecioMLRolloIVA.Text = precioMLRolloIVA.ToString("F2");
            lblCostoXM2.Text = costoXM2.ToString("F2");

            Response.Redirect("MostarInventario.aspx");
        }
    }
}
