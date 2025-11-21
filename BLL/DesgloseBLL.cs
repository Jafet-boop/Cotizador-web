using PUCotizador.DAL;
using System;
using System.Data;
using System.Threading.Tasks;

namespace PUCotizador.BLL
{
    public class DesgloseBLL
    {
        private readonly DesgloseDAL desgloseDAL;

        // Constructor que permite la inyección de dependencias
        public DesgloseBLL(DesgloseDAL desgloseDAL)
        {
            this.desgloseDAL = desgloseDAL;
        }

        // Método para obtener el último ID de desglose de manera síncrona
        public Task<int> ObtenerUltimoIdDesglose()
        {
            try
            {
                return desgloseDAL.ObtenerUltimoIdDesgloseAsync();
            }
            catch (Exception ex)
            {
                // Manejar la excepción o registrarla según sea necesario
                Console.WriteLine("Error al obtener el último ID de desglose: " + ex.Message);
                throw;
            }
        }

        // Método asincrónico para obtener la cotización
        public async Task<DataTable> ObtenerCotizacionAsync(int desgloseId, int usuarioId)
        {
            try
            {
                return await desgloseDAL.GetCotizacionAsync(desgloseId, usuarioId);
            }
            catch (Exception ex)
            {
                // Manejar la excepción o registrarla según sea necesario
                Console.WriteLine("Error al obtener la cotización: " + ex.Message);
                throw;
            }
        }

        // Método para obtener el último ID de ondulados
        public Task <int> ObtenerUltimoIdOndulados()
        {
            try
            {
                return desgloseDAL.obtenerultimoidOnduladasAsync();
            }
            catch (Exception ex)
            {
                // Manejar la excepción o registrarla según sea necesario
                Console.WriteLine("Error al obtener el último ID de ondulados: " + ex.Message);
                throw;
            }
        }

        public async Task EliminarCotizacionesDelMesAsync()
        {
            await desgloseDAL.EliminarCotizacionesDelMesAsync();
        }
    }
}
