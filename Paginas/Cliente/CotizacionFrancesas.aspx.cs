using PUCotizador.BLL;
using System;
using System.Data;
using System.Threading.Tasks;
using System.Web.UI;

namespace PUCotizador.Paginas.Cliente
{
    public partial class CotizacionFrancesas : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            VerificarSesion();
        }

        private void VerificarSesion()
        {
            if (Session["UsuarioId"] != null && Session["RolUsuario"] != null && Session["LastLoginTime"] != null)
            {
                int usuarioId = (int)Session["UsuarioId"];
                string rolUsuario = (string)Session["RolUsuario"];
                DateTime lastLoginTime = (DateTime)Session["LastLoginTime"];

                if (DateTime.Now.Subtract(lastLoginTime).TotalMinutes < Session.Timeout)
                {
                    // Formatear la fecha y hora de inicio de sesión
                    string formattedLastLoginTime = lastLoginTime.ToString("dd/MM/yyyy HH:mm:ss");
                    lblusuario.Text = $"Bienvenido {rolUsuario} <br/>" + $"Fecha: {formattedLastLoginTime}";

                    // Llamar método asincrónico para cargar la cotización
                    Task.Run(async () => await LoadCotizacionAsync(usuarioId)).Wait();  // Espera sincrónicamente

                }
                else
                {
                    lblMessage.Text = "La sesión ha expirado. Por favor, inicie sesión nuevamente.";
                    Session.Abandon();
                    Response.Redirect("Login.aspx");
                }
            }
            else
            {
                lblMessage.Text = "Usuario no autenticado.";
                string script = "<script type='text/javascript'>window.location.href='../Login.aspx';</script>";
                ClientScript.RegisterStartupScript(this.GetType(), "redirect", script);
            }
        }

        private async Task LoadCotizacionAsync(int usuarioId)
        {
            try
            {
                FCotizacionBLL cotizarBLL = new FCotizacionBLL();
                int desgloseId = await cotizarBLL.ObtenerUltimoDesgloseAsync();
                int francesaId = cotizarBLL.ObtenerUltimoFrancesa();

                // Mostrar los valores en los labels
                lblDesgloseId.Text = $"FOLIO DE DESGLOSE: {desgloseId}";
                lblCortina.Text = $"FOLIO DE CORTINA: {francesaId}";

                DataTable cotizacionTable = await cotizarBLL.CotizarAsync(desgloseId, usuarioId);

                // Asignar los datos al GridView
                gvCotizacion.DataSource = cotizacionTable;
                gvCotizacion.DataBind();
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error cargando datos de cotización: " + ex.Message;
            }
        }

        protected void btnOtroFrances_Click(object sender, EventArgs e)
        {
            Response.Redirect("../Cliente/InsertFrancesas.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
        }
    }
}
