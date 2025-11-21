<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Cotizaciones-Realizadas.aspx.cs" Inherits="PUCotizador.Paginas.Cliente.Cotizaciones_Realizadas" Async="true" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>COTIZACIONES REALIZADAS</title>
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
             padding-top: 10px;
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
         .left-label {
             float: left;
         }

         .right-label {
             float: right;
         }
         #lblusuario, #lblfecha{
             font-size:25px;
             color:#4d4846;
             margin-left:40px;
             margin-right:40px;
             margin-bottom:40px;
             padding-bottom:40px;
         }

         #lblNoCotizaciones, #lblNoCotizaciones1 {
             font-size: 25px;
              text-align: center;
         }
     </style>

     <nav class="navbar navbar-expand-lg navbar-dark navbar-custom">
     <div class="container">
         <a class="navbar-brand" href="#">CORTINAS RAMAVE</a>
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
                    <a class="nav-link active" href="Selector.aspx">↲   REGRESAR</a>
                </li>
            </ul>
            <h5> COTIZACIONES REALIZADAS  <br /> CORTINAS ONDULADAS </h5>
            <div class="container mt-5 full-width-table">
                <asp:Label ID="lblusuario" runat="server" Text="" CssClass="mb-3 left-label"></asp:Label>
                <asp:Label ID="lblfecha" runat="server" Text="" CssClass="mb-3 right-label"></asp:Label> <br /> <br />
               
                <div class="table-responsive">
                    <asp:GridView ID="gvCotizaciones" runat="server" CssClass="table table-bordered text-center" AutoGenerateColumns="false">
                        <Columns>
                            <asp:BoundField DataField="IdCotizacion" HeaderText="ID" ItemStyle-CssClass="text-center cell-padding" HeaderStyle-CssClass="text-center cell-padding header-style" />
                            <asp:BoundField DataField="NombreCliente" HeaderText="Nombre del Cliente" ItemStyle-CssClass="text-center cell-padding" HeaderStyle-CssClass="text-center cell-padding header-style" />
                            <asp:BoundField DataField="Modelo" HeaderText="Modelo" ItemStyle-CssClass="text-center cell-padding" HeaderStyle-CssClass="text-center cell-padding header-style" />                            
                            <asp:BoundField DataField="DesgloseId" HeaderText="Folio Desglose" ItemStyle-CssClass="text-center cell-padding" HeaderStyle-CssClass="text-center cell-padding header-style" />
                            <asp:BoundField DataField="Cortinero" HeaderText="Precio por cortinero" DataFormatString="{0:C}" ItemStyle-CssClass="text-center cell-padding" HeaderStyle-CssClass="text-center cell-padding header-style" />
                            <asp:BoundField DataField="Cortina" HeaderText="Precio por cortina" DataFormatString="{0:C}" ItemStyle-CssClass="text-center cell-padding" HeaderStyle-CssClass="text-center cell-padding header-style" />
                            <asp:BoundField DataField="Total" HeaderText="Precio Total" DataFormatString="{0:C}" ItemStyle-CssClass="text-center cell-padding" HeaderStyle-CssClass="text-center cell-padding header-style" />
                             <asp:BoundField DataField="FechaRegistro" HeaderText="Fecha"  DataFormatString="{0:yyyy/MM/dd}" ItemStyle-CssClass="text-center cell-padding" HeaderStyle-CssClass="text-center cell-padding header-style" />
                            <asp:TemplateField HeaderText="Detalles de la Cortina" ItemStyle-CssClass="text-center cell-padding" HeaderStyle-CssClass="text-center cell-padding header-style">
                                <ItemTemplate>
                                    <a href='<%# Eval("DesgloseId", "Detalles-Cortina-Ondulada.aspx?id={0}") %>' class="btn btn-outline-success">Ver</a>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                    <asp:Label ID="lblNoCotizaciones" runat="server" ForeColor="Red" style="display: block; margin: 0 auto; text-align: center;"></asp:Label>
                </div>
            </div>
            
            <h5>COTIZACIONES REALIZADAS  <br />   CORTINAS FRANCESAS </h5>
            <div class="container mt-5 full-width-table">
                <div class="table-responsive">
                    <asp:GridView ID="gvFrancesas" runat="server" CssClass="table table-bordered text-center" AutoGenerateColumns="false">
                        <Columns>
                            <asp:BoundField DataField="idcostos" HeaderText="ID" ItemStyle-CssClass="text-center cell-padding" HeaderStyle-CssClass="text-center cell-padding header-style" />
                            <asp:BoundField DataField="NombreClientef" HeaderText="Nombre del Cliente" ItemStyle-CssClass="text-center cell-padding" HeaderStyle-CssClass="text-center cell-padding header-style" />
                            <asp:BoundField DataField="Modelo" HeaderText="Modelo" ItemStyle-CssClass="text-center cell-padding" HeaderStyle-CssClass="text-center cell-padding header-style" />
                            <asp:BoundField DataField="DesgloseId" HeaderText="Folio Desglose" ItemStyle-CssClass="text-center cell-padding" HeaderStyle-CssClass="text-center cell-padding header-style" />
                            <asp:BoundField DataField="FCortinero" HeaderText="Precio por cortinero" DataFormatString="{0:C}" ItemStyle-CssClass="text-center cell-padding" HeaderStyle-CssClass="text-center cell-padding header-style" />
                            <asp:BoundField DataField="FCortina" HeaderText="Precio por cortina" DataFormatString="{0:C}" ItemStyle-CssClass="text-center cell-padding" HeaderStyle-CssClass="text-center cell-padding header-style" />
                            <asp:BoundField DataField="FTotal" HeaderText="Precio Total" DataFormatString="{0:C}" ItemStyle-CssClass="text-center cell-padding" HeaderStyle-CssClass="text-center cell-padding header-style" />
                            <asp:BoundField DataField="FechaRegistro" HeaderText="Fecha"  DataFormatString="{0:yyyy/MM/dd}" ItemStyle-CssClass="text-center cell-padding" HeaderStyle-CssClass="text-center cell-padding header-style" />
                            <asp:TemplateField HeaderText="Detalles de la Cortina" ItemStyle-CssClass="text-center cell-padding" HeaderStyle-CssClass="text-center cell-padding header-style">
                                <ItemTemplate>
                                    <a href='<%# Eval("DesgloseId", "Detalles-Cortina-Francesa.aspx?id={0}") %>' class="btn btn-outline-success">Ver</a>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                    <asp:Label ID="lblNoCotizaciones1" runat="server" ForeColor="Red" style="display: block; margin: 0 auto; text-align: center;"></asp:Label>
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
</body>
</html>