using PUCotizador.DAL;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Threading.Tasks;
using System.Web;

namespace PUCotizador.BLL
{
    public class FCotizacionBLL
    {
        private readonly PUCotizador.DAL.FCotizacionDAL FcotizarDAL;

        private readonly FCotizacionDAL FCotizacionDAL;
        public FCotizacionBLL()
        {
            FcotizarDAL = new FCotizacionDAL();
        }
        public FCotizacionBLL(FCotizacionDAL FcotizacionDAL)
        {
            this.FCotizacionDAL = FcotizacionDAL;
        }


        public async Task<int> ObtenerUltimoDesgloseAsync()
        {
            try
            {
                return await FcotizarDAL.ObtenerUltimoDesgloseAsync();
            }
            catch (Exception ex)
            {
                throw new Exception("Error en ObtenerUltimoDesglose: " + ex.Message, ex);
            }
        }

        public int ObtenerUltimoFrancesa()
        {
            try
            {
                return FcotizarDAL.ObtenerUltimoFrancesa();
            }
            catch (Exception ex)
            {
                throw new Exception("Error en ObtenerUltimoFrancesa: " + ex.Message, ex);
            }
        }

        public async Task<DataTable> CotizarAsync(int desgloseId, int usuarioId)
        {
            try
            {
                return await FcotizarDAL.CotizarAsync(desgloseId, usuarioId);
            }
            catch (Exception ex)
            {
                // Aquí podrías manejar la excepción o lanzarla nuevamente según el flujo de tu aplicación
                throw new Exception("Error en CotizarBLL: " + ex.Message, ex);
            }
        }


        public async Task EliminarCotizacionesDelMesFrancesasAsync()
        {
            await FCotizacionDAL.EliminarCotizacionesDelMesFrancesasAsync();
        }
    }
}