<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MostarInventario.aspx.cs" Inherits="PUCotizador.Paginas.Administrador.MostarInventario" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>VER INVENTARIO</title>
    <link href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body>
      <style>
  
    html, body {
      height: 100%;
      margin: 0;
      padding: 0;
      box-sizing: border-box;
      
  }

  .container-wrapper {
      display: flex;
      flex-direction: column;
      min-height: 100vh;
  }
footer {
      background-color: #3b3b3b;
      color: white;
      text-align: center;
      padding: 1mm;
      font-size: 12px;
      font-weight: bold;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
  }

  .navbar-brand {
      color: #940B12 !important;
  }

  .navbar-custom {
      background-color: #ffffff; /* Cambia el color de fondo */
      background-image: url('../../Imagenes/logotipo.png'); /* Ruta de la imagen de fondo */
      background-size: auto 80%; /* Ajusta el tamañoa de la imagen */
      background-position: left center; /* Posiciona la imagen a la izquierda */
      background-repeat: no-repeat; /* Evita que la imagen se repita */
      padding-left: 80px;
      padding-right: 20px; /* Agrega espacio a la izquierda de la imagen */
      margin-left: 40px; /* Ajusta el margen izquierdo */
  }

       .nav-link {
         position: relative;
         color: #940B12 !important;
         transition: color 0.3s ease, transform 0.3s ease;
     }

         .nav-link:hover {
             color: #940B12 !important; /* Color rojo al pasar el cursor */
             text-decoration: none;
         }

         .nav-link::before {
             content: '';
             position: absolute;
             width: 100%;
             height: 2px;
             bottom: 0;
             left: 0;
             background-color: #940B12;
             visibility: hidden;
             transform: scaleX(0);
             transition: all 0.3s ease;
         }

         .nav-link:hover::before {
             visibility: visible;
             transform: scaleX(1);
         }

  /* Ajuste para mover el botón "Salir" al lado derecho */
  .navbar-nav.ml-auto {
      margin-left: auto !important;
  }
  /* Ajuste para mover el enlace "Salir" al lado derecho */
  .navbar-nav li.nav-item {
      float: right;
      margin-left: 10px;
  }

      .navbar-nav li.nav-item a.nav-link:hover,
      .navbar-nav li.nav-item a.nav-link:hover {
          background-color: #940B12 !important;
          color: #ffffff !important;
          border-radius: 8px; /* Redondeo de las esquinas */
      }

  /*menu hamburguesa*/
  .navbar-toggler-icon {
      background-color: #940B12 !important;
      color: #ffffff !important; /* Cambia el color del icono del menú hamburguesa */
      border-radius: 8px; /* Redondeo de las esquinas */
  }

  /*menu hamburguesa*/
  .navbar-toggler-icon {
      background-color: #940B12 !important;
      color: #ffffff !important; /* Cambia el color del icono del menú hamburguesa */
      border-radius: 8px; /* Redondeo de las esquinas */
  }

          h5 {
              padding: 30px;
              text-align: center;
              align-items: center;
              font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
              color: #3c3c3c
          }

          .regr {
              padding-top: 60px;
          }

          /* Estilo para la tabla */
          .full-width-table {
              width: 100%;
              padding: 50px;
              padding-top:10px;
          }

              .full-width-table table {
                  width: 100%;
              }

          /* Estilo para centrar contenido de las celdas */
          .text-center {
              text-align: center;
          }

          .cell-padding {
              padding: 15px; /* Ajusta el padding según lo necesites */
          }
          /* Estilo personalizado para el encabezado de la tabla */
          .table thead th {
              background-color: #940B12;
              color: #ffffff;
          }

          /* Estilo personalizado para el encabezado de la tabla */
          .header-style {
              background-color: #940B12 !important;
              color: #ffffff !important;
              font-weight: bold !important;
          }

          /* Estilos para el campo de búsqueda */
          .search-container {
              display: flex;
              justify-content: center; /* Centra el buscador */
              width: 100%;
              margin-bottom: 1.5rem;
          }

          .form-outline {
              position: relative;
              width: 100%;
              max-width: 500px; /* Tamaño máximo del buscador */
          }

          .form-control {
              width: 100%;
              padding: 0.5rem;
              border: 3px solid #0b4462; /* Borde */
              outline: none;
              font-size: 1rem;
              border-radius: 20px;
          }

          .form-label {
              padding-left: 10px;
              position: absolute;
              top: 50%;
              left: 0.5rem;
              transform: translateY(-50%);
              color: #001f36; /* Color del placeholder */
              transition: all 0.3s ease;
              pointer-events: none;
          }

          .form-control:focus + .form-label,
          .form-control:not(:placeholder-shown) + .form-label {
              top: -0.5rem;
              font-size: 0.8rem;
              color: #001f36; /* Color del texto animado */
          }

          .form-control:focus {
              border-color: #2d938e; /* Borde  cuando está enfocado */
          }

          @media (max-width: 768px) {
              .form-control {
                  max-width: 100%; /* Se adapta al tamaño del contenedor en pantallas pequeñas */
              }

              .full-width-table {
                  padding: 20px; /* Reduce el padding para pantallas pequeñas */
              }
          }
  </style>

     <nav class="navbar navbar-expand-lg navbar-dark navbar-custom">
     <div class="container">
         <a class="navbar-brand" href="Index.aspx">CORTINAS RAMAVE</a>
         <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
             <span class="navbar-toggler-icon" style="color: #940B12;"></span>

         </button>

         <div class="collapse navbar-collapse" id="navbarSupportedContent">
             <ul class="navbar-nav ml-auto">
                 <!-- Movimos el enlace "Salir" al lado derecho usando el estilo personalizado -->
                 <li class="nav-item">
                      <a class="nav-link" href="../../Login.aspx"> <i class="bi bi-box-arrow-left"></i>   Salir</a>
                 </li>
             </ul>
         </div>
     </div>
 </nav>
    <form id="form1" runat="server">
          <div class="container-wrapper">

        <ul class="nav justify-content-left" style="padding-left: 120px">
            <li class="regr nav-item">
                <a class="nav-link active" href="Index.aspx"> ↲   REGRESAR</a>
            </li>
        </ul>
        <h5>VER INVENTARIO</h5>
        <br />
              <div class="search-container">
                  <div class="form-outline" data-mdb-input-init=" ">
                      <input type="search" class="form-control" id="datatable-search-input" placeholder="" onkeyup="buscarModelo()" />
                      <label class="form-label" for="datatable-search-input">BUSCAR POR MODELO</label>
                  </div>
              </div>
              <div id="datatable">
                  <div class="full-width-table container mt-5">
                      <asp:GridView ID="GvInventario" runat="server" CssClass="table table-bordered text-center table-responsive" AutoGenerateColumns="false">
                          <Columns>
                              <asp:BoundField DataField="IdTela" HeaderText="ID" ItemStyle-CssClass="text-center cell-padding" HeaderStyle-CssClass="text-center cell-padding header-style" />
                              <asp:BoundField DataField="Estatus" HeaderText="Estatus" ItemStyle-CssClass="text-center cell-padding" HeaderStyle-CssClass="text-center cell-padding header-style" />
                              <asp:BoundField DataField="TipoTela" HeaderText="Tipo Tela" ItemStyle-CssClass="text-center cell-padding" HeaderStyle-CssClass="text-center cell-padding header-style" />
                              <asp:BoundField DataField="Modelo" HeaderText="Modelo" ItemStyle-CssClass="text-center cell-padding" HeaderStyle-CssClass="text-center cell-padding header-style" />
                              <asp:BoundField DataField="Marca" HeaderText="Marca" ItemStyle-CssClass="text-center cell-padding" HeaderStyle-CssClass="text-center cell-padding header-style" />
                              <asp:BoundField DataField="Color" HeaderText="Color" ItemStyle-CssClass="text-center cell-padding" HeaderStyle-CssClass="text-center cell-padding header-style" />
                              <asp:BoundField DataField="Ancho_Rollo" HeaderText="Ancho Rollo" ItemStyle-CssClass="text-center cell-padding" HeaderStyle-CssClass="text-center cell-padding header-style" />
                              <asp:BoundField DataField="PRECIOMLXCORTE" HeaderText="Precio ML Corte" DataFormatString="{0:C}"  ItemStyle-CssClass="text-center cell-padding" HeaderStyle-CssClass="text-center cell-padding header-style" />
                              <asp:BoundField DataField="PRECIOMLXROLLO" HeaderText="Precio ML Rollo"  DataFormatString="{0:C}" ItemStyle-CssClass="text-center cell-padding" HeaderStyle-CssClass="text-center cell-padding header-style" />
                              <asp:BoundField DataField="PRECIOMLCORTEIVA" HeaderText="Precio ML Corte IVA" DataFormatString="{0:C}"  ItemStyle-CssClass="text-center cell-padding" HeaderStyle-CssClass="text-center cell-padding header-style" />
                              <asp:BoundField DataField="PRECIOMLROLLOIVA" HeaderText="Precio ML Rollo IVA"  DataFormatString="{0:C}" ItemStyle-CssClass="text-center cell-padding" HeaderStyle-CssClass="text-center cell-padding header-style" />
                              <asp:BoundField DataField="COSTOXM2" HeaderText="Costo x M2" DataFormatString="{0:C}"  ItemStyle-CssClass="text-center cell-padding" HeaderStyle-CssClass="text-center cell-padding header-style" />
                              <asp:TemplateField HeaderText="Editar" ItemStyle-CssClass="text-center cell-padding" HeaderStyle-CssClass="text-center cell-padding header-style">
                                  <ItemTemplate>
                                      <a href='<%# Eval("IdTela", "EditarInventario.aspx?id={0}") %>' class="btn btn-warning">Editar</a>
                                  </ItemTemplate>
                              </asp:TemplateField>
                              <asp:TemplateField HeaderText="Agregar/Eliminar Color" ItemStyle-CssClass="text-center cell-padding" HeaderStyle-CssClass="text-center cell-padding header-style">
                                  <ItemTemplate>
                                      <a href='<%# Eval("IdTela", "Nuevo-Color.aspx?id={0}") %>' class="btn btn-primary">Modificar</a>
                                  </ItemTemplate>
                              </asp:TemplateField>
                          </Columns>
                      </asp:GridView>
                  </div>
              </div>

          </div>
</form>
<!-- Scripts de Bootstrap -->
<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.5.4/dist/umd/popper.min.js"></script>
<script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>

<footer>
    <p>&copy;Todos los derechos reservados</p>
    <p>R A M A V E </p>
</footer>
        <script>
        function buscarModelo() {
            var input = document.getElementById("datatable-search-input");
            var filter = input.value.toUpperCase();
            var table = document.getElementById("GvInventario");
            var tr = table.getElementsByTagName("tr");

            for (var i = 0; i < tr.length; i++) {
                var td = tr[i].getElementsByTagName("td")[3]; // Filtrar por tercera columna (Modelo en este caso)
                if (td) {
                    var textValue = td.textContent || td.innerText;
                    if (textValue.toUpperCase().indexOf(filter) > -1) {
                        tr[i].style.display = "";
                    } else {
                        tr[i].style.display = "none";
                    }
                }
            }
        }
        </script>
    
</body>
</html>
