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
    public partial class Mostrar_ListaCotizaciones : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ListaCotizacionesGW();
            }
        }

        private void ListaCotizacionesGW()
        {
            string connectionString = WebConfigurationManager.ConnectionStrings["ConectaOn"].ConnectionString;
            string query = @"
                    SELECT 
    lc.IdCotizacion,
    u.nombre AS nombre_usuario,
    lc.DesgloseId,
    lc.Cortinero,
    lc.Cortina,
    lc.Total,
    lc.ncortineros,
    lc.ncortinas,
    lc.ntotal,
    lc.FechaRegistro,
    o.NombreCliente
FROM 
    listacotizaciones lc
INNER JOIN 
    usuarios u ON lc.UsuarioId = u.IdUsuarios
LEFT JOIN 
    O_Desglose_Componentes d ON lc.DesgloseId = d.IdDesglose
LEFT JOIN 
    Onduladas o ON d.CortinaId = o.IdOndulada
ORDER BY 
    lc.IdCotizacion DESC;";


            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        sda.Fill(dt);
                        GvListaCotizaciones.DataSource = dt;
                        GvListaCotizaciones.DataBind();
                    }
                }
            }
        }

    }
}
