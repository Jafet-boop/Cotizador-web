using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PUCotizador.Paginas.Administrador
{
    public partial class MostrarCostos : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                MaterialesCostos();
            }

        }

        private void MaterialesCostos()
        {
            string connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["ConectaOn"].ConnectionString;
            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                string query = "SELECT * FROM Materiales_Costos";
                SqlDataAdapter da = new SqlDataAdapter(query, connection);
                DataTable dt = new DataTable();
                da.Fill(dt);

                GvCostos.DataSource = dt;
                GvCostos.DataBind();
            }
        }

        protected void GvCostos_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "ActualizarPrecio")
            {
                int idMaterial = Convert.ToInt32(e.CommandArgument);
                Response.Redirect($"EditarCostos.aspx?IdMaterial={idMaterial}");
            }
        }
    }
}


