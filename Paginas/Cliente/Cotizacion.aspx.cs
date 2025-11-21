using PUCotizador.BLL;
using PUCotizador.DAL;
using System;
using System.Data;
using System.Threading.Tasks;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PUCotizador.Paginas.Cliente
{
    public partial class Cotizacion : Page
    {
        // Variables de clase para almacenar desgloseid y usuarioId
        private int _desgloseid;
        private int _usuarioId;
        private DesgloseBLL desgloseBLL;
        private OnduladasBLL onduladasBLL;

        //---al cargar la página se verifica la sesión
        protected async void Page_Load(object sender, EventArgs e)
        {
            VerificarSesion();
            onduladasBLL = new OnduladasBLL(); // Inicialización de onduladasBLL

            if (!IsPostBack)
            {

                // Llamada al método para obtener el último ID de ondulados de la base de datos
                int onduladosId = await ObtenerUltimoIdOndulados();
                lblCortina.Text = $"FOLIO DE CORTINA : {onduladosId}";
                MostrarComponentesDesglose(onduladosId);

                // Llamada al método para obtener el último ID desglose de la base de datos
                _desgloseid = await ObtenerUltimoIdDesglose();
                lblDesgloseId.Text = $"FOLIO DESGLOSE: {_desgloseid}";

                // Cargar datos de cotización usando _desgloseid y _usuarioId si ya está establecido
                if (_usuarioId != 0 && _desgloseid != 0)
                {
                    await LoadCotizacionDataAsync(_desgloseid, _usuarioId);
                }
                else
                {
                    lblMessage.Text = "No se pudo cargar los datos de cotización: faltan parámetros.";
                }
            }
        }

        // Método para mostrar los componentes del desglose para el ID de ondulados especificado
        private void MostrarComponentesDesglose(int onduladosId)
        {
            try
            {
                onduladasBLL.EjecutarDesgloseComponentes(onduladosId);
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error: " + ex.Message;
            }
        }

        //---obtiene ultimo id de cortinas onduladas
        private async Task<int> ObtenerUltimoIdOndulados()
        {
            // Crear una instancia de DesgloseDAL
            DesgloseDAL desgloseDAL = new DesgloseDAL();

            // Crear una instancia de DesgloseBLL y pasar la instancia de DesgloseDAL
            DesgloseBLL desgloseBLL = new DesgloseBLL(desgloseDAL);

            // Llamada al método para obtener el último ID de ondulados
            return await desgloseBLL.ObtenerUltimoIdOndulados();
        }

        //---obtiene ultimo id de desglose onduladas
        private async Task<int> ObtenerUltimoIdDesglose()
        {
            // Crear una instancia de DesgloseDAL
            DesgloseDAL desgloseDAL = new DesgloseDAL();

            // Crear una instancia de DesgloseBLL y pasar la instancia de DesgloseDAL
            DesgloseBLL desgloseBLL = new DesgloseBLL(desgloseDAL);

            // Llamada al método para obtener el último ID desglose
            return await desgloseBLL.ObtenerUltimoIdDesglose();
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
                    lblusuario.Text = $"Bienvenido {rolUsuario} <br/>" + $"Fecha: {formattedLastLoginTime}";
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

        private async Task LoadCotizacionDataAsync(int desgloseid, int usuarioId)
        {
            try
            {
                desgloseBLL = new DesgloseBLL(new DesgloseDAL());
                DataTable cotizacionTable = await desgloseBLL.ObtenerCotizacionAsync(desgloseid, usuarioId);

                if (cotizacionTable != null && cotizacionTable.Rows.Count > 0)
                {
                    gvCotizacion.DataSource = cotizacionTable;
                    gvCotizacion.DataBind();
                }
                else
                {
                    lblMessage.Text = "No se encontraron datos de cotización.";
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error cargando datos de cotización: " + ex.Message;
            }
        }

        protected void btnOtro_Click(object sender, EventArgs e)
        {
            Response.Redirect("../Cliente/InsertOnduladas.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
        }
    }
}
