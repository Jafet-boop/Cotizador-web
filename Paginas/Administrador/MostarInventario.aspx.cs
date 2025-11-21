using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.Configuration;

namespace PUCotizador.Paginas.Administrador
{
    public partial class MostarInventario : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindGridView();
            }
        }

        private void BindGridView()
        {
            string connectionString = WebConfigurationManager.ConnectionStrings["ConectaOn"].ConnectionString;
            string query = @"
        SELECT 
            LT.IdTela,
            LT.Estatus,
            TT.TipoTela,
            LT.Modelo,
            M.Marca,
            LT.Color,
            LT.Ancho_Rollo,
            LT.PRECIOMLXCORTE,
            LT.PRECIOMLXROLLO,
            LT.PRECIOMLCORTEIVA,
            LT.PRECIOMLROLLOIVA,
            LT.COSTOXM2
        FROM 
            ListaTelas LT
        INNER JOIN 
            TipoTela TT ON LT.TipoTelaId = TT.idTipoTela
        INNER JOIN 
            Marca M ON LT.MarcaId = M.IdMarca";

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        sda.Fill(dt);
                        GvInventario.DataSource = dt;
                        GvInventario.DataBind();
                    }
                }
            }
        }
    }
}
