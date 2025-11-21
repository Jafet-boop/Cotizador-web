using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PUCotizador.Paginas.Administrador
{
    public partial class Mostrar_ListaCotizacionesFrancesas : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ListaCotizacionesFrancesasGW();
            }
        }

        private void ListaCotizacionesFrancesasGW()
        {
            string connectionString = WebConfigurationManager.ConnectionStrings["ConectaOn"].ConnectionString;
            string query = @"
    SELECT 
        cf.idCostos,
        cf.DesgloseId,
        cf.FCortinero,
        cf.FCortina,
        cf.FTotal,
        cf.Precio_Cortinero,
        cf.Precio_Cortina,
        cf.Precio_CortinaCortinero,
        cf.FechaRegistro,
        u.nombre AS nombre_usuario,
        f.NombreClientef
    FROM 
        Cotizacion_F cf
    INNER JOIN 
        Componentes_f cmp ON cf.DesgloseId = cmp.IdDesglose
    INNER JOIN 
        Frances f ON cmp.francesaId = f.IdFrancesa
    LEFT JOIN 
        usuarios u ON cf.UsuarioId = u.IdUsuarios
    ORDER BY 
        cf.idCostos DESC;";

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        sda.Fill(dt);
                        GvListaCotizacionesFrancesas.DataSource = dt;
                        GvListaCotizacionesFrancesas.DataBind();
                    }
                }
            }
        }

    }
}