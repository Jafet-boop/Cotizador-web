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
    public partial class Ver_Desglose : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string idCotizacion = Request.QueryString["id"];
                if (!string.IsNullOrEmpty(idCotizacion))
                {
                    CargarDesglose(idCotizacion);
                }

                else
                {
                    Response.Redirect("Mostrar-ListaCotizaciones.aspx");
                }
            }
        }
        private void CargarDesglose(string idCotizacion)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["ConectaOn"].ConnectionString;
            string query = @" SELECT 
                    dc.IdDesglose,
                    dc.CortinaId,
                    dc.Cantidad_broches,
                    dc.Cinta_Broches,
                    dc.AnchoFinal,
                    dc.AlturaFinal,
                    dc.CarrosMaestros,
                    dc.Correderas,
                    dc.Ancho_Rollo,
                    dc.Num_Lienzos,
                    dc.TotalML,
                    dc.RielTechoMuro,
                    dc.Tapon,
                    dc.Bastones,
                    dc.SoporteTecho,
                    dc.SoporteMuro,
                    dc.UnionRiel,
                    dc.Tarlatana
                FROM 
                    O_Desglose_Componentes dc
                INNER JOIN 
                    listaCotizaciones c ON c.DesgloseId = dc.IdDesglose
                WHERE 
                    c.IdCotizacion = @IdCotizacion";

            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    SqlCommand command = new SqlCommand(query, connection);
                    command.Parameters.AddWithValue("@IdCotizacion", idCotizacion);

                    SqlDataAdapter adapter = new SqlDataAdapter(command);
                    DataTable dataTable = new DataTable();
                    adapter.Fill(dataTable);

                    gvDesglose.DataSource = dataTable;
                    gvDesglose.DataBind();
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