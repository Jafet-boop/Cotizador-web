using PUCotizador.BLL;
using PUCotizador.DAL;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Threading.Tasks;
using System.Web.Configuration;
using System.Web.Script.Serialization;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PUCotizador.Paginas.Cliente
{
    public partial class InsertOnduladas : System.Web.UI.Page
    {
        private COnduladasBLL conduladasBLL;

        protected void Page_Load(object sender, EventArgs e)
        {
            conduladasBLL = new COnduladasBLL();
            if (!IsPostBack)
            {
                CargarMarcas();
             
            }
        }

        private void CargarMarcas()
        {
            // Cadena de conexión 
            string connectionString = ConfigurationManager.ConnectionStrings["ConectaOn"].ConnectionString;

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                string query = "SELECT IdMarca, Marca FROM Marca"; 
                SqlCommand command = new SqlCommand(query, connection);
                connection.Open();

                SqlDataReader reader = command.ExecuteReader();
                ddlMarca.DataSource = reader;
                ddlMarca.DataTextField = "Marca";
                ddlMarca.DataValueField = "IdMarca";
                ddlMarca.DataBind();
            }
            ddlMarca.Items.Insert(0, new ListItem("--Seleccione una marca--", "0"));
        }

        protected void ddlMarca_SelectedIndexChanged(object sender, EventArgs e)
        {
            int idMarca = int.Parse(ddlMarca.SelectedValue);
            CargarModelos(idMarca);
        }
        private void CargarModelos(int idMarca)
        {
            // Cadena de conexión (asegúrate de tenerla configurada en tu web.config)
            string connectionString = ConfigurationManager.ConnectionStrings["ConectaOn"].ConnectionString;

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                string query = "SELECT Modelo FROM ListaTelas WHERE MarcaId = @IdMarca AND Estatus = 'CONTINUO'";
                SqlCommand command = new SqlCommand(query, connection);
                command.Parameters.AddWithValue("@IdMarca", idMarca);
                connection.Open();

                // Limpia los elementos existentes en el DropDownList
                ddModelo.Items.Clear();

                // Ejecuta la consulta y carga los modelos en el DropDownList
                using (SqlDataReader reader = command.ExecuteReader())
                {
                    while (reader.Read())
                    {
                        string modelo = reader["Modelo"].ToString();
                        ddModelo.Items.Add(new ListItem(modelo, modelo));
                    }
                }
            }
            ddModelo.Items.Insert(0, new ListItem("--Seleccione un modelo--", "0"));
        }


        protected void ddModelo_SelectedIndexChanged(object sender, EventArgs e)
        {
            string modelo = ddModelo.SelectedValue;
            CargarColores(modelo);
            CargarTipoTela(modelo);

        }

        private void CargarColores(string modelo)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["ConectaOn"].ConnectionString;

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                string query = "SELECT Color FROM ListaTelas WHERE Modelo = @Modelo";
                SqlCommand command = new SqlCommand(query, connection);
                command.Parameters.AddWithValue("@Modelo", modelo);
                connection.Open();

                SqlDataReader reader = command.ExecuteReader();
                if (reader.Read())
                {
                    string coloresJson = reader["Color"].ToString();
                    JavaScriptSerializer jsSerializer = new JavaScriptSerializer();
                    List<string> colores = jsSerializer.Deserialize<List<string>>(coloresJson);

                    ddlColor.DataSource = colores;
                    ddlColor.DataBind();
                }
            }
            ddlColor.Items.Insert(0, new ListItem("--Seleccione un color--", "0"));
        }


        private void CargarTipoTela(string modelo)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["ConectaOn"].ConnectionString;

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                string query = @"
            SELECT lt.TipoTelaId, tt.TipoTela
            FROM ListaTelas lt
            INNER JOIN TipoTela tt ON lt.TipoTelaId = tt.idTipoTela
            WHERE lt.Modelo = @Modelo";

                SqlCommand command = new SqlCommand(query, connection);
                command.Parameters.AddWithValue("@Modelo", modelo);
                connection.Open();

                SqlDataReader reader = command.ExecuteReader();
                if (reader.Read())
                {
                    int tipoTelaId = Convert.ToInt32(reader["TipoTelaId"]);
                    string tipoTela = reader["TipoTela"].ToString();

                    lblTelaGuardar.Text = tipoTela;
                    // Guardar tipoTelaId en una variable de clase para usarlo más tarde
                    ViewState["TipoTelaId"] = tipoTelaId;
                }
            }
        }


        protected async void btnSubmit_Click(object sender, EventArgs e)
        {
            try
            {
                // Obtener el valor del DropDownList ddlMarca
                int marcaId = int.Parse(ddlMarca.SelectedValue);
                string areaPrueba = txtAreaPrueba.Text;
                int porcentajeOnda = int.Parse(ddlPorcentaje.SelectedValue);
                int tipoTelaId = Convert.ToInt32(ViewState["TipoTelaId"]);
                string modelo = ddModelo.SelectedValue;// Aquí se obtiene el texto seleccionado en lugar del valor
                string color = ddlColor.SelectedValue;
                decimal ancho = decimal.Parse(txtAncho.Text);
                decimal alto = decimal.Parse(txtAlto.Text);
                string acoplamiento = txtAcoplamiento.Text;
                int instalacionId = int.Parse(ddInstalacion.SelectedValue);
                int aperturaId = int.Parse(ddApertura.SelectedValue);
                string NombreCliente = txtNombrecliente.Text;

                // Insertar los datos de forma asincrónica
                await Task.Run(() => conduladasBLL.InsertOnduladas(marcaId, areaPrueba, porcentajeOnda, tipoTelaId, modelo, color, ancho, alto, acoplamiento, instalacionId, aperturaId, NombreCliente));

                lblMessage.Text = "Datos insertados correctamente.";

                // Redirigir a la página DesgloseComponentes.aspx
                Response.Redirect("/Paginas/Cliente/Cotizacion.aspx");
            }
            catch (Exception ex)
            {
                string errorMessage = "Error: " + ex.Message;
                ClientScript.RegisterStartupScript(this.GetType(), "alert", $"alert('{errorMessage}');", true);
            }
        }
    }
}
