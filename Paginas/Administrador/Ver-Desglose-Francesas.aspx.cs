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
    public partial class Ver_Desglose_Francesas : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string idCotizacion = Request.QueryString["id"];
                if (!string.IsNullOrEmpty(idCotizacion))
                {
                    CargarDesgloseFrancesas(idCotizacion);
                }

                else
                {
                    Response.Redirect("Mostrar-ListaCotizacionesFrancesas.aspx");
                }
            }
        }

        private void CargarDesgloseFrancesas(string idCotizacion)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["ConectaOn"].ConnectionString;
            string query = @" SELECT 
                    dc.IdDesglose,
                    dc.francesaId,
                    dc.Total_Ancho_Lienzo,
                    dc.Total_Altura_CM,
                    dc.Altura_Exacta,
                    dc.Carro_Embalado,
                    dc.Ancho_Rollo,
                    dc.Numero_Lienzos,
                    dc.RielTechoMuro,
                    dc.CarroMaestro,
                    dc.Tapon,
                    dc.Ganchos,
                    dc.Baston,
                    dc.Union_Riel,
                    dc.Tarlatana,
                    dc.TotalMLineal,
                    dc.TotalAltura,
                    dc.SoporteMuro,
                    dc.SoporteTecho
                FROM 
                    Componentes_f dc
                INNER JOIN 
                    Cotizacion_F c ON c.DesgloseId = dc.IdDesglose
                WHERE 
                    c.idCostos = @IdCotizacion";

            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    SqlCommand command = new SqlCommand(query, connection);
                    command.Parameters.AddWithValue("@IdCotizacion", idCotizacion);

                    SqlDataAdapter adapter = new SqlDataAdapter(command);
                    DataTable dataTable = new DataTable();
                    adapter.Fill(dataTable);

                    gvDesgloseFrancesa.DataSource = dataTable;
                    gvDesgloseFrancesa.DataBind();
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