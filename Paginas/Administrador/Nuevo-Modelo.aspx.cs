using Newtonsoft.Json;
using PUCotizador.BLL;
using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace PUCotizador.Paginas.Administrador
{
    public partial class Nuevo_Modelo : System.Web.UI.Page
    {
        private COnduladasBLL conduladasBLL;

        protected void Page_Load(object sender, EventArgs e)
        {
            conduladasBLL = new COnduladasBLL();

            if (!IsPostBack)
            {
                CargarTipoTela();
                CargarMarcas();
            }
        }

        // Cargar tipos de tela desde la base de datos
        private void CargarTipoTela()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["ConectaOn"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "SELECT idTipoTela, TipoTela FROM TipoTela";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    con.Open();
                    SqlDataReader reader = cmd.ExecuteReader();
                    ddlTipoTela.DataSource = reader;
                    ddlTipoTela.DataTextField = "TipoTela"; // Lo que se muestra
                    ddlTipoTela.DataValueField = "idTipoTela"; // Lo que se inserta
                    ddlTipoTela.DataBind();
                }
            }

            ddlTipoTela.Items.Insert(0, new ListItem("--Seleccione un tipo de tela--", "0"));
        }

        // Cargar marcas desde la base de datos
        private void CargarMarcas()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["ConectaOn"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "SELECT IdMarca, Marca FROM Marca";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    con.Open();
                    SqlDataReader reader = cmd.ExecuteReader();
                    ddlMarca.DataSource = reader;
                    ddlMarca.DataTextField = "Marca"; // Lo que se muestra en el dropdown
                    ddlMarca.DataValueField = "IdMarca"; // El valor que se guarda (ID)
                    ddlMarca.DataBind();
                }
            }

            ddlMarca.Items.Insert(0, new ListItem("--Seleccione una marca--", "0"));
        }

        // Evento al hacer clic en el botón AGREGAR
        protected void btnConfirmarAgregar_Click(object sender, EventArgs e)
        {
            // Validar que todos los campos requeridos estén llenos
            if (Page.IsValid)
            {
                // Recuperar los valores de los controles
                string estatus = ddlEstatus.SelectedValue;
                int tipoTelaId = int.Parse(ddlTipoTela.SelectedValue);
                string modelo = txtModelo.Text;
                int marcaId = int.Parse(ddlMarca.SelectedValue);
                string coloresJson = SerializeColoresToList();
                decimal anchoRollo = Convert.ToDecimal(txtAnchoRollo.Text.Trim());
                decimal precioMLCorte = Convert.ToDecimal(txtPrecioMLCorte.Text.Trim());
                decimal precioMLRollo = Convert.ToDecimal(txtPrecioMLRollo.Text.Trim());

                // Calcular los valores necesarios
                decimal precioMLCorteIVA = precioMLCorte * 1.16m;
                decimal precioMLRolloIVA = precioMLRollo * 1.16m;
                decimal costoXM2 = precioMLRolloIVA / anchoRollo;

                // Insertar en la base de datos
                bool exito = InsertarModelo(estatus, tipoTelaId, modelo, marcaId, coloresJson, anchoRollo, precioMLCorte, precioMLRollo, precioMLCorteIVA, precioMLRolloIVA, costoXM2);

                if (exito)
                {
                    // Puedes mostrar un mensaje de éxito o redirigir a otra página
                    Response.Redirect("MostarInventario.aspx");
                }
                else
                {
                    // Manejar el error si la inserción falla
                    // Puedes mostrar un mensaje de error o registrar el problema
                }
            }
        }

        // Método para serializar los colores a JSON
        private string SerializeColoresToList()
        {
            // Obtener los colores desde el TextBox y separarlos por coma
            string[] colores = Colores.Text.Split(new char[] { ',' }, StringSplitOptions.RemoveEmptyEntries);
            return JsonConvert.SerializeObject(colores);
        }

        // Método para insertar el modelo en la base de datos
        private bool InsertarModelo(string estatus, int tipoTelaId, string modelo, int marcaId, string coloresJson, decimal anchoRollo, decimal precioMLCorte, decimal precioMLRollo, decimal precioMLCorteIVA, decimal precioMLRolloIVA, decimal costoXM2)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["ConectaOn"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "INSERT INTO ListaTelas (Estatus, TipoTelaId, Modelo, MarcaId, Color, Ancho_Rollo, PRECIOMLXCORTE, PRECIOMLXROLLO, PRECIOMLCORTEIVA, PRECIOMLROLLOIVA, COSTOXM2) " +
                               "VALUES (@estatus, @TipoTelaId, @Modelo, @MarcaId, @Colores, @AnchoRollo, @PrecioMLCorte, @PrecioMLRollo, @PrecioMLCorteIVA, @PrecioMLRolloIVA, @CostoXM2)";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@estatus", estatus);
                    cmd.Parameters.AddWithValue("@TipoTelaId", tipoTelaId);
                    cmd.Parameters.AddWithValue("@Modelo", modelo); // Aquí debe estar @Modelo
                    cmd.Parameters.AddWithValue("@MarcaId", marcaId);
                    cmd.Parameters.AddWithValue("@Colores", coloresJson);
                    cmd.Parameters.AddWithValue("@AnchoRollo", anchoRollo);
                    cmd.Parameters.AddWithValue("@PrecioMLCorte", precioMLCorte);
                    cmd.Parameters.AddWithValue("@PrecioMLRollo", precioMLRollo);
                    cmd.Parameters.AddWithValue("@PrecioMLCorteIVA", precioMLCorteIVA);
                    cmd.Parameters.AddWithValue("@PrecioMLRolloIVA", precioMLRolloIVA);
                    cmd.Parameters.AddWithValue("@CostoXM2", costoXM2);

                    con.Open();
                    int rowsAffected = cmd.ExecuteNonQuery();

                    return rowsAffected > 0;
                }
            }
        }
    }
}
