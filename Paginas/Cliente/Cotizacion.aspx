<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Cotizacion.aspx.cs" Inherits="PUCotizador.Paginas.Cliente.Cotizacion" Async="true"%>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>COTIZACIÓN CORTINAS ONDULADAS</title>
    <link href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet" />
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
            margin-top: 0px; /* Ajusta el margen superior según tus necesidades */
        }
       .navbar-brand {
          color: #940B12 !important;
      }

      .navbar-custom {
           margin-top: 0;
            padding-top: 0;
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
     color: #940B12 !important;
 }
      /* Ajuste para mover el botón "Salir" al lado derecho */
      .navbar-nav.ml-auto {
          margin-left: auto !important;
          color: #940B12 !important;
      }
      /* Ajuste para mover el enlace "Salir" al lado derecho */
      .navbar-nav li.nav-item {
          float: right;
          margin-left: 10px;
         color: #940B12 !important;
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

     /* Estilo para la tabla */
      .full-width-table {
          width: 100%;
          padding: 50px;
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
      footer {
            background-color: #3b3b3b;
            color: white;
            text-align: center;
            padding: 1mm;
            font-size: 12px;
            font-weight: bold;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin-top: 20px; /* Ajusta el margen superior según tu diseño */
        }

     /*COTIZAR OTRO*/
        input[type="submit"] {
            width: 20%; /* Ancho del 50% */
            padding: 10px; /* Relleno */
            border: none; /* Sin borde */
            border-radius: 5px; /* Bordes redondeados */
            background-color: #940B12; /* Color de fondo rojo */
            color: #fff; /* Color del texto blanco */
            font-weight: bold; /* Texto en negrita */
            cursor: pointer; /* Cambiar cursor al pasar */
            transition: background-color 0.3s ease; /* Transición suave del color de fondo */
        }

            input[type="submit"]:hover {
                background-color: #f51441; /* Color de fondo al pasar el cursor */
                color: #fff
            }

        #lblMessage {
            font-size: 12px;
            color: red;
        }
        #lblusuario {
            font-size: 25px;
            color: #7e0000;
            text-align: center;
        }
        #lblDesgloseId lblCortina{
            font-size:23px;
            color: #666666;
            padding-right: 20px;
            margin: 0px;
            text-decoration:underline;
           
        }
        .left-label {
            float: left;
             text-decoration:underline;
        }

        .right-label {
            float: right;
             text-decoration:underline;
        }
        h5{
            text-align:center;
            color: #585052;
            align-content:center;
            align-items:center;
              margin-top: 0;
             padding-top: 0;
        }
    </style>
</head>
    <body>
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
                        <a class="nav-link" href="../../Login.aspx">Salir</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>
    <form id="form1" runat="server">
      <div class="container-wrapper">
        <div class=" full-width-table container mt-5"> <!-- Utiliza la clase 'container' para alinear el contenido -->
            <asp:Label ID="lblMessage" runat="server" Text="" CssClass="mb-3 mt-0"></asp:Label> <!-- Utiliza clases de Bootstrap para agregar margen inferior -->
             <asp:Label ID="lblusuario" runat="server" Text="" CssClass="mb-3"></asp:Label> <br /> <br />
            <asp:Label ID="lblCortina" runat="server" Text="" CssClass="mb-3 left-label"></asp:Label> 
             <asp:Label ID="lblDesgloseId" runat="server" Text="" CssClass="mb-3 right-label"></asp:Label> <br />
            <br />
            <br />
            <h5>El total de su cotización sería :</h5>
            <br />
           <div class=" table-responsive, table-striped table-hover"> <!-- Utiliza la clase 'table-responsive' para hacer la tabla responsiva -->
                <asp:GridView ID="gvCotizacion" runat="server" AutoGenerateColumns="false" CssClass="table table-bordered text-center"> 
                     <Columns>
                        <asp:BoundField DataField="Costo_Cortineros" HeaderText="Cortinero" DataFormatString="{0:C}" ItemStyle-CssClass="text-center cell-padding" HeaderStyle-CssClass="text-center cell-padding header-style" />
                        <asp:BoundField DataField="Costo_Cortinas" HeaderText="Cortinas" DataFormatString="{0:C}" ItemStyle-CssClass="text-center cell-padding" HeaderStyle-CssClass="text-center cell-padding header-style"/>
                        <asp:BoundField DataField="Costo_Total" HeaderText="Total" DataFormatString="{0:C}" ItemStyle-CssClass="text-center cell-padding" HeaderStyle-CssClass="text-center cell-padding  header-style"/>
                    </Columns>
                    </asp:GridView><!-- Utiliza clases de Bootstrap para estilizar la tabla -->
            </div>
        </div>
          <div style="text-align: end; padding-right:140px;  margin-top: 40px;" >
              <asp:Button ID="btnOtro" runat="server" Text="COTIZAR OTRO" OnClick="btnOtro_Click" CssClass="btn" />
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