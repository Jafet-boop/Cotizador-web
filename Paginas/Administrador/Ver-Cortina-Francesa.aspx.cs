using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PUCotizador.Paginas.Administrador
{
    public partial class Ver_Cortina_Francesa : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string cortinaId = Request.QueryString["id"];
                Response.Write("<script>console.log('Cortina ID: " + cortinaId + "');</script>");
                if (!string.IsNullOrEmpty(cortinaId))
                {
                    CargarCortinaFrancesa(cortinaId);
                }
                else
                {
                    Response.Redirect("Mostrar-ListaCotizacionesFrancesas.aspx");
                }
            }
        }

        private void CargarCortinaFrancesa(string cortinaId)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["ConectaOn"].ConnectionString;
            string query = @"SELECT 
                        F.IdFrancesa,
                        M.Marca AS Marca,
                        F.AreaPrueba,
                        TT.TipoTela AS TipoTela,
                        F.Modelo,
                        F.Color,
                        F.Ancho,
                        F.Alto,
                        F.Acoplamiento,
                        I.Instalacion AS Instalacion,
                        A.TipoApertura AS Apertura
                    FROM Frances F
                    INNER JOIN TipoTela TT ON F.TipoTelaId = TT.idTipoTela
                    INNER JOIN Marca M ON F.MarcaId = M.IdMarca
                    INNER JOIN Instalaciones I ON F.InstalacionId = I.IdInstalacion
                    INNER JOIN Aperturas A ON F.AperturaId = A.IdAperturas
                    WHERE F.IdFrancesa = @CortinaId";

            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    SqlCommand command = new SqlCommand(query, connection);
                    command.Parameters.AddWithValue("@CortinaId", cortinaId);

                    SqlDataAdapter adapter = new SqlDataAdapter(command);
                    DataTable dataTable = new DataTable();
                    adapter.Fill(dataTable);

                    if (dataTable.Rows.Count > 0)
                    {
                        Response.Write("<script>console.log('LOS DATOS SE CARGARON CORRECTAMENTE');</script>");
                    }
                    else
                    {
                        Response.Write("<script>console.log('ERROR AL CARGAR LOS DATOS');</script>");
                    }

                    GvFrancesas.DataSource = dataTable;
                    GvFrancesas.DataBind();
                }
            }
            catch (Exception ex)
            {
                // Manejar excepciones
                Response.Write("<script>alert('" + ex.Message + "');</script>");
            }
        }
    }
}