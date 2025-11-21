<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="InsertOnduladas.aspx.cs" Inherits="PUCotizador.Paginas.Cliente.InsertOnduladas" Async="true" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Cortinas Onduladas</title>
    <link href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        body {
            background-color: #ffffff;
        }


        .uppercase {
            text-transform: uppercase;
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
        h3{
            color: #940B12  !important;
            text-align:center;

        }
        input[type="submit"] {
            width: 50%; /* Ancho del 50% */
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
                color:#fff
            }

        .message-container {
            position: fixed;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            background-color: #9B9B9B;
            color: white;
            padding: 20px;
            border-radius: 5px;
            z-index: 9999;
            display: none;
        }

        /* Verifica que no haya ninguna regla CSS que oculte el control */
        #lblMessage {
            display: block !important;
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
        .form-group {
            padding-top:30px;
            padding-left:200px;
            padding-right:200px;
            padding-bottom:100px;
        }

                 /* Responsive Styles */
         @media (max-width: 768px) {
             form-container {
                 padding: 0 15px;
             }

             .form-group {
                 margin: 10px;
                 padding: 10px;
             }

             .nav-link::before {
                 height: 1px;
             }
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
                       <a class="nav-link" href="../../Login.aspx"> <i class="bi bi-box-arrow-left"></i>   Salir</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <form id="form1" runat="server">

        <%--comienzo del formulario--%>

        <div class="form-container">
            <div class="form-box">
                <ul class="nav justify-content-left" style="padding-left: 120px">
                    <li class="regr nav-item">
                        <a class="nav-link active" href="Selector.aspx">↲ REGRESAR</a>
                    </li>
                </ul>
                <div class="message-container">
                <asp:Label ID="lblMessage" runat="server" Text="" Visible="true"></asp:Label>
                 </div>
                <br /><br /> 
                <h3>CORTINAS ONDULADAS</h3>
                <div class="form-group" >
                    <asp:Label ID="ldlNombrecliente" runat="server" Text="NOMBRE CLIENTE :"></asp:Label>
                    <br />
                    <asp:TextBox ID="txtNombrecliente" runat="server" CssClass="uppercase form-control"></asp:TextBox>
                    <br /><br />
                    <label for="marca">MARCA :</label>
                    <asp:DropDownList ID="ddlMarca" runat="server" CssClass="form-control custom-dropdown" AutoPostBack="true"  OnSelectedIndexChanged="ddlMarca_SelectedIndexChanged">
                    </asp:DropDownList>
                    <br /><br />
                    <asp:Label ID="lblAreaPrueba" runat="server" Text="ÁREA PRUEBA :"></asp:Label>
                    <br />
                    <asp:TextBox ID="txtAreaPrueba" runat="server" CssClass="uppercase form-control"></asp:TextBox>
                    <br /><br />
                    <label for="porcentaje">PORCENTAJE DE ONDA :</label>
                    <asp:DropDownList ID="ddlPorcentaje" runat="server" CssClass="form-control custom-dropdown">
                        <asp:ListItem Value="60">60%</asp:ListItem>
                        <asp:ListItem Value="80">80%</asp:ListItem>
                        <asp:ListItem Value="120">120%</asp:ListItem>
                    </asp:DropDownList>
                    <br /><br />
                    <asp:Label ID="lblTipoTelaId" runat="server" Text="TIPO DE TELA :"></asp:Label> <br /><br />
                   <asp:Label ID="lblTelaGuardar" runat="server" Text=" "></asp:Label>
                    <br /><br />
                    <asp:Label ID="lblModelo" runat="server" Text="MODELO :"></asp:Label>
                    <asp:DropDownList ID="ddModelo" runat="server" CssClass="form-control custom-dropdown" AutoPostBack="true" OnSelectedIndexChanged="ddModelo_SelectedIndexChanged">
                    </asp:DropDownList>
                    <br /><br />
                    <asp:Label ID="lblColor" runat="server" Text="COLOR :"></asp:Label>
                    <asp:DropDownList ID="ddlColor" runat="server" CssClass="form-control custom-dropdown">
                    </asp:DropDownList>
                    <br /><br />
                    <asp:Label ID="lblAncho" runat="server" Text="ANCHO :" ></asp:Label>
                    <asp:TextBox ID="txtAncho" runat="server" CssClass="form-control" oninput="validarDecimal(this)" required=""></asp:TextBox>
                    <br /><br />
                    <asp:Label ID="lblAlto" runat="server" Text="ALTO :"></asp:Label>
                    <asp:TextBox ID="txtAlto" runat="server" CssClass="form-control" oninput="validarDecimal(this)" required=""></asp:TextBox>
                    <br /><br />
                    <asp:Label ID="lblAcoplamiento" runat="server" Text="ACOPLAMIENTO :"></asp:Label>
                    <asp:TextBox ID="txtAcoplamiento" runat="server" CssClass="uppercase form-control"></asp:TextBox>
                    <br /><br />
                    <asp:Label ID="lblInstalacion" runat="server" Text="INSTALACIÓN :"></asp:Label>
                    <asp:DropDownList ID="ddInstalacion" runat="server" CssClass="form-control custom-dropdown">
                        <asp:ListItem Value="1">Techo</asp:ListItem>
                        <asp:ListItem Value="2">Muro</asp:ListItem>
                    </asp:DropDownList>
                    <br /><br />
                    <asp:Label ID="lblApertura" runat="server" Text="APERTURA :"></asp:Label>
                    <asp:DropDownList ID="ddApertura" runat="server" CssClass="form-control custom-dropdown">
                        <asp:ListItem Value="1">Una hoja</asp:ListItem>
                        <asp:ListItem Value="2">Dos Hojas</asp:ListItem>
                    </asp:DropDownList>
                    <br /><br />
                    <div style="text-align: center;">
                    <asp:Button ID="btnSubmit" runat="server" Text="COTIZAR" OnClick="btnSubmit_Click" CssClass="btn" />
                    </div>
                </div>
            </div>
        </div>
    </form>
     <!-- Scripts de Bootstrap -->
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.5.4/dist/umd/popper.min.js"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
   <script>
       function validarDecimal(input) {
           const regex = /^\d+(\.\d+)?$/;
           if (!regex.test(input.value)) {
               input.setCustomValidity('Por favor, introduce un número decimal válido.');
           } else {
               input.setCustomValidity('');
           }
       }
   </script>
    <script>
        $(document).ready(function () {
            // Función para mostrar el mensaje
            function showMessage(message) {
                var messageContainer = $(".message-container");
                messageContainer.text(message);
                messageContainer.fadeIn();

                // Ocultar el mensaje después de 15 segundos
                setTimeout(function () {
                    messageContainer.fadeOut();
                }, 15000);
            }

            // Llama a la función showMessage con el texto del mensaje
            showMessage(" ");
        });
    </script>
   
     <footer>
    <p> &copy;Todos los derechos reservados</p>
     <p> R A M A V E </p>
</footer>


</body>
</html>
