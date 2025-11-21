using PUCotizador.DAL;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace PUCotizador.BLL
{
    public class COnduladasBLL
    {
        private COnduladasDAL conduladasDAL;

        public COnduladasBLL()
        {
            conduladasDAL = new COnduladasDAL();
        }

        public void InsertOnduladas(int marcaId, string areaPrueba, int porcentajeOnda, int tipoTelaId, string modelo, string color, decimal ancho, decimal alto, string acoplamiento, int instalacionId, int aperturaId, string NombreCliente)
        {
            conduladasDAL.InsertOnduladas(marcaId, areaPrueba, porcentajeOnda, tipoTelaId, modelo, color, ancho, alto, acoplamiento, instalacionId, aperturaId, NombreCliente);
        }
    }
}

// BLL/OnduladasBLL.cs
