<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Selector.aspx.cs" Inherits="PUCotizador.Paginas.Cliente.Selector" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title> SELECTOR</title>
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <link href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"/>
     <style>
     .cortina {
         margin-bottom: 30px; /* Espacio debajo de cada cuadro */
         padding: 50px; /* Espacio interno del cuadro aumentado */
         border: 2px solid #ccc; /* Borde gris de 2 píxeles de ancho */
         border-radius: 15px; /* Bordes redondeados */
         box-shadow: 0 0 10px rgba(0, 0, 0, 0.2); /* Sombra alrededor del cuadro */
     }

         .cortina img {
             max-width: 100%; /* Ancho al 100% del contenedor */
             height: auto; /* Altura automática para mantener proporción */
             max-height: 400px; /* Establece la altura máxima aumentada */
             transition: transform 0.3s ease; /* Transición suave */
         }

             .cortina img:hover {
                 transform: scale(1.1); /* Efecto de zoom */
             }

         .cortina-info {
             margin-top: 20px; /* Aumentado el espacio superior */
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

         .nav-link {
             color: #940B12 !important;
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
            background-color: #3b3b3b;
            color: white;
            text-align: center;
            padding: 1mm;
            font-size: 12px;
            font-weight: bold;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
             .nav-coti-custom {
        position: relative;
        color: #940B12 !important;
        transition: color 0.3s ease, transform 0.3s ease;
    }
    
    .nav-coti-custom:hover {
        color: #fff !important; /* Color blanco al pasar el cursor */
        background-color: #28a745 !important; /* Color de fondo verde */
        border-radius: 8px; /* Redondeo de las esquinas */
    }

    .nav-coti-custom::before {
        content: '';
        position: absolute;
        width: 100%;
        height: 2px;
        bottom: 0;
        left: 0;
        background-color: #28a745; /* Color verde de la línea inferior */
        visibility: hidden;
        transform: scaleX(0);
        transition: all 0.3s ease;
    }

    .nav-coti-custom:hover::before {
        visibility: hidden; /* No mostrar la línea inferior al pasar el cursor */
        transform: scaleX(0); /* No animar la línea inferior */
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
                        <li class="nav-coti nav-item">
                            <a class="nav-coti nav-link" href="Cotizaciones-Realizadas.aspx"><i class="bi bi-cart-check"></i>   Cotizaciones realizadas</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="../../Login.aspx"> <i class="bi bi-box-arrow-left"></i>   Salir</a>
                        </li>
                    </ul>
                </div>
            </div>
        </nav>
               
                <div class="container2">
                    <asp:Label ID="WelcomeLabel" runat="server" CssClass="welcome-label" />
                </div>
                <h2 style="color: #3c3c3c; text-align: center; margin-bottom: 20px;">¿Qué desea cotizar?</h2>
                <div class="container">
                    <div class="row justify-content-center">
                        <div class="col-md-6">
                            <!-- Cambiado de col-md-4 a col-md-6 para hacer más anchas las columnas -->
                            <div class="cortina text-center">
                               <img src="../../Imagenes/ONDULADA1.jpg" alt="Cortina Ondulada" />
                                <div class="cortina-info">
                                    <p>CORTINA ONDULADA</p>
                                    <a href="InsertOnduladas.aspx" class="btn">COTIZAR</a>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <!-- Cambiado de col-md-4 a col-md-6 para hacer<img src="../../Imagenes/CortinaOndulada.jpg" /> más anchas las columnas -->
                            <div class="cortina text-center">
                                <img src="../../Imagenes/FRANCES1.jpg" alt="Cortina Francesa" />
                                <div class="cortina-info">
                                    <p>CORTINA FRANCESA</p>
                                    <a href="InsertFrancesas.aspx" class="btn ">COTIZAR</a>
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
