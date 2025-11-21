<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Nueva-Marca.aspx.cs" Inherits="PUCotizador.Paginas.Administrador.Nueva_Marca" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>NUEVA MARCA</title>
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

     h5{
         padding: 30px;
         text-align:center;
         align-items: center;
         font-family:'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
         color: #3c3c3c

     }

     .txtb{
         padding-right:340px;
         padding-left: 340px;
     }

         .regr {
             padding-top: 60px;
         }
         .custom-button {
             margin:20px;
             font-size: 20px;
             color: white;
             background-color: #4CAF50; /* Color de fondo verde */
             border: none;
             border-radius: 5px; /* Borde redondeado */
             padding: 10px 20px; /* Espaciado interno */
             cursor: pointer; /* Cursor de puntero al pasar el mouse */
             box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1); /* Sombra */
             transition: all 0.3s ease;
             font-weight: bold;
         }

             .custom-button:hover {
                 transform: translateY(-2px); /* Efecto de elevación al pasar el mouse */
                 box-shadow: 0 6px 12px rgba(0, 0, 0, 0.2); /* Sombra más pronunciada */
                 background-color: #88DC65; /* Cambia el color de fondo al pasar el mouse */
                 color: #1c542d;
                 font-weight: bold;
             }

        .nmarca {
            text-align: center;
            width: 100%;
            max-width: 600px;
            margin: 0 auto;
        }

        .nmarca label,
        .nmarca input {
            display: block;
            margin: 0 auto;
        }
        #lblmarca{
            font-size:15px;
        }

        #txbMarca{
             text-transform: uppercase;
        }
        .nmarca input[type="text"] {
            width: 100%;
            max-width: 300px;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 4px;
            transition: border-color 0.3s ease;
        }

        .nmarca input[type="text"]:focus {
            border-color: #500000;
            outline: none;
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
                    <li class="exit nav-item">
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
                    <a class="nav-link active" href="Index.aspx">↲ REGRESAR</a>
                </li>
            </ul>
            <h5>AGREGAR MARCA</h5>
            <div class="nmarca">
                <asp:Label ID="lblMarca" runat="server" Text="Inserte la nueva marca:"></asp:Label>
                <br /><br />
                <asp:TextBox ID="txbMarca" runat="server" TextMode="SingleLine"></asp:TextBox>
            </div>
            <div class="justify-content-center">
                <div class="text-center">
                    <asp:Button ID="btnGuardarMarca" runat="server" Text="Guardar" CssClass="btn custom-button" OnClientClick="validateAndShowModal(); return false;" />
                </div>
            </div>
            <!-- Modal -->
            <div class="modal fade" id="exampleModal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
                <div class="modal-dialog">
                    <div class="modal-content">
                        <div class="modal-header">
                            <h5 class="modal-title" id="exampleModalLabel">Confirmar cambios</h5>
                            <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                                <span aria-hidden="true">&times;</span>
                            </button>
                        </div>

                        <div class="modal-body">
                            ¿Está seguro de que desea agregar la marca?
                        </div>
                        <div class="modal-footer">
                            <button type="button" class="btn btn-secondary" data-dismiss="modal">Cerrar</button>
                            <asp:Button ID="btnAgregarMarca" runat="server" Text="Agregar Marca" CssClass="btn btn-success custom-button" OnClick="btnAgregarMarca_Click" />
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </form>
    <!-- Scripts de Bootstrap -->
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.5.4/dist/umd/popper.min.js"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
    <script>
        function showModal() {
            $('#exampleModal').modal('show');
        }

        function validateAndShowModal() {
            var marca = document.getElementById('<%= txbMarca.ClientID %>').value.trim();
            if (marca === '') {
                // Si el campo está vacío, muestra una alerta o mensaje
                alert('Por favor ingrese una marca antes de continuar.');
            } else {
                // Si el campo no está vacío, muestra el modal de confirmación
                showModal();
            }
        }
    </script>
    <footer>
        <p>&copy;Todos los derechos reservados</p>
        <p>R A M A V E</p>
    </footer>
</body>
</html>
