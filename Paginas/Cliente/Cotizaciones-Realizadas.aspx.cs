using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Threading.Tasks;
using PUCotizador.BLL;
using PUCotizador.DAL;

namespace PUCotizador.Paginas.Cliente
{
    public partial class Cotizaciones_Realizadas : System.Web.UI.Page
    {
        private int _usuarioId;
        private string connectionString = WebConfigurationManager.ConnectionStrings["ConectaOn"].ConnectionString;
        private DesgloseBLL desgloseBLL;
        private DesgloseDAL desgloseDAL;
        private FCotizacionBLL FCotizacionBLL;
        private FCotizacionDAL FCotizacionDAL;
        protected async void Page_Load(object sender, EventArgs e)
        {
            VerificarSesion();

            // Inicializa 
            var desgloseDAL = new DesgloseDAL();
            var FCotizacionDAL = new FCotizacionDAL();
            desgloseBLL = new DesgloseBLL(desgloseDAL);
            FCotizacionBLL = new FCotizacionBLL(FCotizacionDAL);

            // Eliminar cotizaciones del mes pasado
            await EliminarCotizacionesNoMesActualAsync();
            await EliminarCotizacionesDelMesFrancesasAsync();
            ListaCotizacionesGW();
            CotizacionesFrancesasGW();
        }

        private void VerificarSesion()
        {
            if (Session["UsuarioId"] != null && Session["RolUsuario"] != null && Session["LastLoginTime"] != null)
            {
                _usuarioId = (int)Session["UsuarioId"];
                string rolUsuario = (string)Session["RolUsuario"];
                DateTime lastLoginTime = (DateTime)Session["LastLoginTime"];

                if (DateTime.Now.Subtract(lastLoginTime).TotalMinutes < Session.Timeout)
                {
                    // Formatear la fecha y hora de inicio de sesión
                    string formattedLastLoginTime = lastLoginTime.ToString("dd/MM/yyyy HH:mm:ss");
                    lblusuario.Text = $"Bienvenido, {rolUsuario}.";
                    lblfecha.Text= $"Fecha: {formattedLastLoginTime}";
                }
                else
                {
                    lblusuario.Text = "La sesión ha expirado. Por favor, inicie sesión nuevamente.";
                    Session.Abandon(); // Limpiar la sesión
                    Response.Redirect("Login.aspx"); // Redirigir a la página de inicio de sesión
                }
            }
            else
            {
                lblusuario.Text = "Usuario no autenticado.";
                // Redirigir a la página de inicio de sesión si no hay sesión activa usando JavaScript
                string script = "<script type='text/javascript'>window.location.href='Login.aspx';</script>";
                ClientScript.RegisterStartupScript(this.GetType(), "redirect", script);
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
          lc.FechaRegistro,
          o.NombreCliente,
          o.Modelo
        FROM 
        listaCotizaciones lc
    INNER JOIN 
        usuarios u ON lc.UsuarioId = u.IdUsuarios
    INNER JOIN 
        O_Desglose_Componentes d ON lc.DesgloseId = d.IdDesglose
    INNER JOIN 
        Onduladas o ON d.CortinaId = o.IdOndulada
    WHERE 
        lc.UsuarioId = @UsuarioId
    ORDER BY 
        lc.IdCotizacion DESC";

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@UsuarioId", _usuarioId);

                    using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        sda.Fill(dt);

                        if (dt.Rows.Count == 0)
                        {
                            lblNoCotizaciones.Text = "No hay cotizaciones disponibles."; 
                            gvCotizaciones.Visible = false;
                        }
                        else
                        {
                            lblNoCotizaciones.Text = string.Empty;
                            gvCotizaciones.Visible = true;
                            gvCotizaciones.DataSource = dt;
                            gvCotizaciones.DataBind();
                        }
                    }
                }
            }
        }

        private void CotizacionesFrancesasGW()
        {
            string connectionString = WebConfigurationManager.ConnectionStrings["ConectaOn"].ConnectionString;
            string query = @"
              SELECT 
    cf.idCostos,
    cf.DesgloseId,
    cf.FCortinero,
    cf.FCortina,
    cf.FTotal,
    cf.FechaRegistro,
    u.nombre AS nombre_usuario,
    f.NombreClientef,
    f.Modelo
FROM 
    Cotizacion_F cf
INNER JOIN 
    Componentes_f cmp ON cf.DesgloseId = cmp.IdDesglose
INNER JOIN 
    Frances f ON cmp.francesaId = f.IdFrancesa
LEFT JOIN 
    usuarios u ON cf.UsuarioId = u.IdUsuarios
WHERE 
    cf.UsuarioId = @UsuarioId
ORDER BY 
    cf.idCostos DESC;";

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@UsuarioId", _usuarioId);

                    using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        sda.Fill(dt);

                        if (dt.Rows.Count == 0)
                        {
                            lblNoCotizaciones1.Text = "No hay cotizaciones disponibles.";
                            gvFrancesas.Visible = false;
                        }
                        else
                        {
                            lblNoCotizaciones1.Text = string.Empty;
                            gvFrancesas.Visible = true;
                            gvFrancesas.DataSource = dt;
                            gvFrancesas.DataBind();
                        }
                    }
                }
            }
        }

        private async Task EliminarCotizacionesNoMesActualAsync()
        {
            await desgloseBLL.EliminarCotizacionesDelMesAsync();
        }

        private async Task EliminarCotizacionesDelMesFrancesasAsync()
        {
            await FCotizacionBLL.EliminarCotizacionesDelMesFrancesasAsync();
        }
    }
}
