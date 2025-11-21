using PUCotizador.DAL;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;

namespace PUCotizador.BLL
{
    public class OnduladasBLL
    {
        private OnduladasDAL onduladasDAL;

        public OnduladasBLL()
        {
            onduladasDAL = new OnduladasDAL();
        }

        public void EjecutarDesgloseComponentes(int onduladosId)
        {
            onduladasDAL.EjecutarDesgloseComponentes(onduladosId);
        }


    }
}

// BLL/OnduladasBLL.cs