using System;
using System.Web.UI;
using PUCotizador.BLL;

namespace PUCotizador
{
    public partial class Login : Page
    {
        protected async void btnIniciarSesion_Click(object sender, EventArgs e)
        {
            string correo = txtCorreo.Text;
            string contraseña = txtPassword.Text;

            UsuariosBLL usuariosBLL = new UsuariosBLL();

            bool inicioExitoso = await usuariosBLL.ValidarInicioSesion(correo, contraseña);
            if (inicioExitoso)
            {
                string rol = await usuariosBLL.ObtenerRolUsuario(correo);
                int userID = await usuariosBLL.ObtenerIdUsuariosPorCorreo(correo);

                // Guardar en sesión
                Session["UsuarioId"] = userID;
                Session["RolUsuario"] = rol;
                Session["LastLoginTime"] = DateTime.Now;

                // Redirigir según el rol usando JavaScript
                string redirectUrl = "Paginas/Cliente/Selector.aspx";
                if (rol == "Admin")
                {
                    redirectUrl = "Paginas/Administrador/Index.aspx";
                }

                // Register the startup script to redirect
                string script = $"<script type='text/javascript'>window.location.href='{redirectUrl}';</script>";
                ClientScript.RegisterStartupScript(this.GetType(), "redirect", script);
            }
            else
            {
                lblMensaje.Text = "Error de inicio de sesión.";
            }
        }
    }
}
