using PUCotizador.DAL;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace PUCotizador.BLL
{
    public class FDesgloseBLL
    {
        private FDesgloseDAL desgloseDAL;

        public FDesgloseBLL()
        {
            desgloseDAL = new FDesgloseDAL();
        }

        public void EjecutarComponentesFrances(int francesId)
        {
            desgloseDAL.EjecutarComponentesFrances(francesId);
        }
    }
}