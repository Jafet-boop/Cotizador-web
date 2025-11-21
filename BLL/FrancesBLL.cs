using PUCotizador.DAL;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace PUCotizador.BLL
{
    public class FrancesBLL
    {
        private FrancesDAL francesDAL;

        public FrancesBLL()
        {
            francesDAL = new FrancesDAL();
        }

        public void InsertFrances(int marcaId, string areaPrueba, int tipoTelaId, string modelo, string color, decimal ancho, decimal alto, string acoplamiento, int instalacionId, int aperturaId, string NombreClientef)
        {
            francesDAL.LlenadoFrances(marcaId, areaPrueba, tipoTelaId, modelo, color, ancho, alto, acoplamiento, instalacionId, aperturaId, NombreClientef);
        }
    }
}