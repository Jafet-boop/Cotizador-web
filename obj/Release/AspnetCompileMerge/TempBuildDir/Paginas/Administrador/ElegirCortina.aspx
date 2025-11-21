<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ElegirCortina.aspx.cs" Inherits="PUCotizador.Paginas.Administrador.ElegirCortina" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
     <title> ELEGIR CORTINA</title>
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <link href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet" />
     <style>

         html, body {
             height: 100%;
             margin: 0;
             padding: 0;
             box-sizing: border-box;
              min-height: 100vh; /* Establece la altura mínima del cuerpo al 100% del viewport */
         }

     .cortina {
         margin-bottom: 30px; /* Espacio debajo de cada cuadro */
         padding: 50px; /* Espacio interno del cuadro aumentado */
         border: 2px solid #ccc; /* Borde gris de 2 píxeles de ancho */
         border-radius: 15px; /* Bordes redondeados */
         box-shadow: 0 0 10px rgba(0, 0, 0, 0.2); /* Sombra alrededor del cuadro */
     }
         .cortina-info {
             margin-top: 35px; /* Aumentado el espacio superior */
         }
         .cortina-info h4 {
            margin-bottom: 20px; /* Espacio debajo del h4 */
            color: #500004; /* Cambia el color del texto */
        }
         .container2 {
             text-align: center;
             margin-bottom: 20px; /* Aumentado el margen inferior */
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
         .regr {
             padding-top: 30px;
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
             .btn {
            width: 25%; /* Ancho del 50% */
            padding: 10px; /* Relleno */
            border: none; /* Sin borde */
            border-radius: 5px; /* Bordes redondeados */
            background-color: #940B12; /* Color de fondo rojo */
            color: #fff; /* Color del texto blanco */
            font-weight: bold; /* Texto en negrita */
            cursor: pointer; /* Cambiar cursor al pasar */
            transition: background-color 0.3s ease; /* Transición suave del color de fondo */
        }

           .btn:hover {
                background-color: #f51441; /* Color de fondo al pasar el cursor */
                color:#fff
            }

            footer {
            margin-top: auto; /* Coloca el pie de página al final del contenedor flex */
            background-color: #3b3b3b;
            color: white;
            text-align: center;
            padding: 1mm;
            font-size: 12px;
            font-weight: bold;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
                       /* Responsive Styles */
   @media (max-width: 768px) {
       .container {
           padding: 0 15px;
       }

       .form-group {
           margin: 10px;
           padding: 10px;
       }

       h2{
           font-size:25px;
       }

         .nav-link::before {
             height: 1px;
         }

         .cortina {
             margin-bottom: 30px; /* Espacio debajo de cada cuadro */
             padding: 15px; /* Espacio interno del cuadro aumentado */
             border: 2px solid #ccc; /* Borde gris de 2 píxeles de ancho */
             border-radius: 15px; /* Bordes redondeados */
         }
   }
 </style>
</head>
<body>
    <form id="form1" runat="server">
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
               
                <div class="container2">
                    <ul class="nav justify-content-left" style="padding-left: 120px">
                        <li class="regr nav-item">
                            <a class="nav-link active" href="Index.aspx">↲   REGRESAR</a>
                        </li>
                    </ul>
                    <asp:Label ID="WelcomeLabel" runat="server" CssClass="welcome-label" />
                </div>
                <h2  style="color: #3c3c3c; text-align: center; margin: 70px 0;">Seleccione una opción para ver la lista de cotizaciones</h2>

                <div class="container">
                    <div class="row justify-content-center">
                        <div class="col-md-6">
                            <!-- Cambiado de col-md-4 a col-md-6 para hacer más anchas las columnas -->
                            <div class="cortina text-center">
                                <div class="cortina-info">
                                    <h4> CORTINAS ONDULADAS</h4>
                                    <a href="Mostrar-ListaCotizaciones.aspx" class="btn">VER</a>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <!-- Cambiado de col-md-4 a col-md-6 para hacer<img src="../../Imagenes/CortinaOndulada.jpg" /> más anchas las columnas -->
                            <div class="cortina text-center">
                                
                                <div class="cortina-info">
                                    <h4> CORTINAS FRANCESAS</h4>
                                    <a href="Mostrar-ListaCotizacionesFrancesas.aspx" class="btn ">VER</a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <script src="https://code.jquery.com/jquery-3.2.1.slim.min.js"></script>
                <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.11.0/umd/popper.min.js"></script>
                <script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/js/bootstrap.min.js"></script>
    </form>
    <br />
    <br />
         <footer>
    <p> &copy;Todos los derechos reservados</p>
     <p> R A M A V E </p>
</footer>
</body>
</html>
