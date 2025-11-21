using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PUCotizador.Paginas.Cliente
{
    public partial class Detalles_Cortina_Ondulada : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string desgloseId = Request.QueryString["id"];
                Response.Write("<script>console.log('Desglose ID: " + desgloseId + "');</script>");
                if (!string.IsNullOrEmpty(desgloseId))
                {
                    CargarCortinaOndulada(desgloseId);
                }
                else
                {
                    Response.Redirect("Cotizaciones-Realizadas.aspx");
                }
            }
        }

        private void CargarCortinaOndulada(string desgloseId)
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
                    INNER JOIN o_desglose_componentes DC ON O.IdOndulada = DC.CortinaId
                    WHERE DC.IdDesglose = @desgloseId;";

            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    SqlCommand command = new SqlCommand(query, connection);
                    command.Parameters.AddWithValue("@desgloseId", desgloseId);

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