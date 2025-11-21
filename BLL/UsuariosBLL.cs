using PUCotizador.DAL;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using System.Web;

namespace PUCotizador.BLL
{
    public class UsuariosBLL
    {
        private UsuariosDAL usuariosDAL;

        public UsuariosBLL()
        {
            usuariosDAL = new UsuariosDAL();
        }


        // Modificado para devolver un objeto que contenga el ID y el correo electrónico
        public async Task<UsuarioInfo> ObtenerUsuarioPorCorreo(string correo)
        {
            int usuarioId = await usuariosDAL.ObtenerIdUsuariosPorCorreo(correo);
            if (usuarioId != -1)
            {
                return new UsuarioInfo
                {
                    Id = usuarioId,
                    Correo = correo
                };
            }
            else
            {
                // Manejar el caso en el que no se encuentre ningún usuario con el correo proporcionado
                return null;
            }
        }

        // Definición de una clase auxiliar para contener la información del usuario
        public class UsuarioInfo
        {
            public int Id { get; set; }
            public string Correo { get; set; }
        }

    public async Task<bool> ValidarInicioSesion(string correo, string contraseña)
    {
        return await usuariosDAL.ValidarInicioSesion(correo, contraseña);
    }

    public async Task<string> ObtenerRolUsuario(string correo)
    {
        return await usuariosDAL.ObtenerRolUsuario(correo);
    }

    public async Task<int> ObtenerIdUsuariosPorCorreo(string correo)
    {
        return await usuariosDAL.ObtenerIdUsuariosPorCorreo(correo);
    }

    }
}
