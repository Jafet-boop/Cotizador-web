using PUCotizador.BLL;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.Script.Serialization;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PUCotizador.Paginas.Cliente
{
    public partial class InsertFrancesas : System.Web.UI.Page
    {
        private FCotizacionBLL cotizarBLL = new FCotizacionBLL();
        private FDesgloseBLL desgloseBLL = new FDesgloseBLL();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadMarcas();
            }
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            // Obtener los valores de los controles web
            int marcaId = Convert.ToInt32(ddlMarca.SelectedValue);
            string areaPrueba = txtAreaPrueba.Text.Trim();
            int tipoTelaId;
            if (!int.TryParse(hfTipoTelaId.Value, out tipoTelaId))
            {
                lblError.Text = "Error: el tipo de tela no es válido.";
                lblError.Visible = true;
                return;
            }
            string modelo = ddModelo.SelectedValue;
            string color = ddColor.Text.Trim();
            decimal ancho = Convert.ToDecimal(txtAncho.Text.Trim());
            decimal alto = Convert.ToDecimal(txtAlto.Text.Trim());
            string acoplamiento = txtAcoplamiento.Text.Trim();
            int instalacionId = Convert.ToInt32(ddInstalacion.SelectedValue);
            int aperturaId = Convert.ToInt32(ddApertura.SelectedValue);
            string NombreClientef = txtNombrecliente.Text.Trim();

            try
            {
                // Llamar al método de la capa BLL para insertar los datos
                FrancesBLL francesBLL = new FrancesBLL();
                francesBLL.InsertFrances(marcaId, areaPrueba, tipoTelaId, modelo, color, ancho, alto, acoplamiento, instalacionId, aperturaId, NombreClientef);

                // Obtener el último IdFrancesa
                int francesId = cotizarBLL.ObtenerUltimoFrancesa();

                // Ejecutar Componentes_Frances con el último IdFrancesa
                desgloseBLL.EjecutarComponentesFrances(francesId);

                // Mostrar mensaje de éxito
                lblMessage.Text = "Datos insertados correctamente.";
                lblMessage.ForeColor = System.Drawing.Color.Green;
                lblMessage.Visible = true;

                // Redirigir a la página de cotización
                Response.Redirect("/Paginas/Cliente/CotizacionFrancesas.aspx");
            }
            catch (Exception ex)
            {
                // Mostrar mensaje de error
                lblMessage.Text = "Error al insertar los datos: " + ex.Message;
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Visible = true;
            }
        }

        private void LoadMarcas()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["ConectaOn"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "SELECT IdMarca, Marca FROM Marca";
                SqlCommand cmd = new SqlCommand(query, conn);
                conn.Open();
                SqlDataReader reader = cmd.ExecuteReader();
                ddlMarca.DataSource = reader;
                ddlMarca.DataTextField = "Marca";
                ddlMarca.DataValueField = "IdMarca";
                ddlMarca.DataBind();
            }
            ddlMarca.Items.Insert(0, new ListItem("--Seleccione una marca--", "0"));
        }

        protected void ddlMarca_SelectedIndexChanged(object sender, EventArgs e)
        {
            int marcaId = int.Parse(ddlMarca.SelectedValue);
            LoadModelos(marcaId);
        }

        private void LoadModelos(int marcaId)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["ConectaOn"].ConnectionString;


            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "SELECT  Modelo FROM ListaTelas WHERE MarcaId = @MarcaId";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@MarcaId", marcaId);
                conn.Open();
                SqlDataReader reader = cmd.ExecuteReader();
                ddModelo.DataSource = reader;
                ddModelo.DataValueField = "Modelo";
                ddModelo.DataTextField = "Modelo";
                ddModelo.DataBind();
            }
            ddModelo.Items.Insert(0, new ListItem("--Seleccione un modelo--", "0"));
        }

        protected void ddModelo_SelectedIndexChanged(object sender, EventArgs e)
        {
            string modelo = ddModelo.SelectedValue;
            LoadTiposTela(modelo);
            LoadColores(modelo);
        }

        private void LoadTiposTela(string modelo)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["ConectaOn"].ConnectionString;
            string query = @"
    SELECT TT.idTipoTela, TT.TipoTela 
    FROM ListaTelas LT
    JOIN TipoTela TT ON LT.TipoTelaId = TT.idTipoTela
    WHERE LT.Modelo = @Modelo";

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@Modelo", modelo);
                conn.Open();
                SqlDataReader reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                    ddTipoTela.Text = reader["TipoTela"].ToString();
                    hfTipoTelaId.Value = reader["idTipoTela"].ToString();

                }
                else
                {
                    ddTipoTela.Text = "No disponible";
                    hfTipoTelaId.Value = string.Empty;
                }
            }
        }

        private void LoadColores(string modelo)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["ConectaOn"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "SELECT Color FROM ListaTelas WHERE Modelo = @Modelo";

                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@Modelo", modelo);
                conn.Open();
                SqlDataReader reader = cmd.ExecuteReader();
                if (reader.Read())
                {
                    string coloresjson = reader["Color"].ToString();
                    JavaScriptSerializer jsSerializer = new JavaScriptSerializer();
                    List<string> Colores = jsSerializer.Deserialize<List<string>>(coloresjson);

                    ddColor.DataSource = Colores;
                    ddColor.DataBind();
                }
                else
                {
                    ddColor.Items.Clear();
                    ddColor.Items.Add(new ListItem("No disponible", ""));
                }
                conn.Close();
            }
            ddColor.Items.Insert(0, new ListItem("--Seleccione un color--", "0"));
        }
    }
}

