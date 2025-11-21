using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.Web.UI;

namespace PUCotizador.Paginas.Administrador
{
    public partial class Ver_Cortina_Ondulada : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string cortinaId = Request.QueryString["id"];
                Response.Write("<script>console.log('Cortina ID: " + cortinaId + "');</script>");
                if (!string.IsNullOrEmpty(cortinaId))
                {
                    CargarCortinaOndulada(cortinaId);
                }
                else
                {
                    Response.Redirect("Mostrar-ListaCotizaciones.aspx");
                }
            }
        }

        private void CargarCortinaOndulada(string cortinaId)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["ConectaOn"].ConnectionString;
            string query = @"SELECT 
                        O.IdOndulada,
                        M.Marca AS Marca,
                        O.AreaPrueba,
                        O.PorcentajeOnda,
                        TT.TipoTela AS TipoTela,
                        O.Modelo,
                        O.Color,
                        O.Ancho,
                        O.Alto,
                        O.Acoplamiento,
                        I.Instalacion AS Instalacion,
                        A.TipoApertura AS Apertura
                    FROM Onduladas O
                    INNER JOIN TipoTela TT ON O.TipoTelaId = TT.idTipoTela
                    INNER JOIN Marca M ON O.MarcaId = M.IdMarca
                    INNER JOIN Instalaciones I ON O.InstalacionId = I.IdInstalacion
                    INNER JOIN Aperturas A ON O.AperturaId = A.IdAperturas
                    WHERE O.IdOndulada = @CortinaId";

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

                    GvOnduladas.DataSource = dataTable;
                    GvOnduladas.DataBind();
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
