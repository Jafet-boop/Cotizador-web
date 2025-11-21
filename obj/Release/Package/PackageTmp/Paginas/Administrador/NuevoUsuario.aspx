<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="NuevoUsuario.aspx.cs" Inherits="PUCotizador.Paginas.Administrador.NuevoUsuario" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>ALTA USUARIO</title>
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
        }
        .container form{
            padding-right:80px;
            padding-left:80px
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
            background-color: #ffffff;
            background-image: url('../../Imagenes/logotipo.png');
            background-size: auto 80%;
            background-position: left center;
            background-repeat: no-repeat;
            padding-left: 80px;
            padding-right: 20px;
            margin-left: 40px;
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

        .navbar-nav.ml-auto {
            margin-left: auto !important;
        }
        .navbar-nav li.nav-item {
            float: right;
            margin-left: 10px;
        }
        .navbar-nav li.nav-item a.nav-link:hover {
            background-color: #940B12 !important;
            color: #ffffff !important;
            border-radius: 8px;
        }
        .navbar-toggler-icon {
            background-color: #940B12 !important;
            color: #ffffff !important;
            border-radius: 8px;
        }
        h5 {
            align-items: center;
            color: #3c3c3c;
            text-align: center;
            padding: 40px;
        }
        .form {
            padding-left: 80px;
            padding-right: 80px;
            padding-bottom: 20px;
        }
        .password-container {
            position: relative;
            width: 100%;
        }
        .password-container input {
            width: 100%;
            padding-right: 50px;
        }
        .password-container .toggle-password {
            position: absolute;
            top: 50%;
            right: 10px;
            transform: translateY(-50%);
            cursor: pointer;
        }
        .regr {
            padding-top: 40px;
            padding-left:80px;
        }
        .button-container {
            display: flex;
            justify-content: center;
            align-items:center;
            text-align:center;
            width:100%;
            padding-left:200px;
            padding-right:200px;
            padding-bottom:35px
        }
        input[type="submit"] {
            width: 100%;
            padding: 10px;
            border: 1px solid #940b12;
            border-radius: 5px;
            background-color: #940B12;
            color: #fff;
            font-weight: bold;
            cursor: pointer;
            transition: background-color 0.3s ease;
            display: flex;
            justify-content: center;
            align-items: center;
        }
        input[type="submit"]:hover {
            background-color: #ffff;
            color: #940b12;
            border: 2px solid #940b12;
        }


                 /* Responsive Styles */
         @media (max-width: 768px) {
             .container-wrapper {
                 padding: 0 15px;
             }

             .form-group {
                 margin: 10px;
                 padding: 10px;
             }
            .button-container {
                display: flex;
                justify-content: center;
                align-items: center;
                text-align: center;
                width: 100%;
                padding-left: 20px;
                padding-right: 20px;
                padding-bottom: 35px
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
                    <li class="nav-item">
                         <a class="nav-link" href="../../Login.aspx"> <i class="bi bi-box-arrow-left"></i>   Salir</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>
    <form id="form1" runat="server">
        <div class="container-wrapper">
            <ul class="nav justify-content-left pl-4">
                <li class="regr nav-item">
                    <a class="nav-link active" href="Index.aspx"> ↲ REGRESAR</a>
                </li>
            </ul>
            <h5>ALTA USUARIO</h5>
            <div class="container form">
                <div class="form-group">
                    <asp:Label ID="lblNombre" runat="server" Text="Nombre :" required="required"></asp:Label>
                    <asp:TextBox ID="txtNombre" runat="server" CssClass="form-control" required="required"></asp:TextBox>
                </div>
                <div class="form-group">
                    <asp:Label ID="lblCorreo" runat="server" Text="Correo :" required="required"></asp:Label>
                    <asp:TextBox ID="txtCorreo" runat="server" CssClass="form-control" required="required"></asp:TextBox>
                </div>
                <div class="form-group">
                    <asp:Label ID="lblContrasena" runat="server" Text="Contraseña :" required="required"></asp:Label>
                    <div class="password-container">
                        <asp:TextBox ID="txtContrasena" runat="server" CssClass="form-control" TextMode="Password" required="required"></asp:TextBox>
                        <span class="toggle-password" onclick="togglePasswordVisibility()">🔐</span>
                    </div>
                </div>
                <div class="form-group">
                    <asp:Label ID="lblRol" runat="server" Text="ROL :" required="required"></asp:Label>
                    <asp:DropDownList ID="ddRol" runat="server" CssClass="form-control custom-dropdown">
                        <asp:ListItem Value="Arquitecto">Arquitecto</asp:ListItem>
                        <asp:ListItem Value="Distribuidor">Distribuidor</asp:ListItem>
                        <asp:ListItem Value="Tienda">Tienda</asp:ListItem>
                        <asp:ListItem Value="Admin">Administrador</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <br />
                 <br />
              
                <div class="button-container">
                    <asp:Button ID="btnNuevoUsuario" runat="server" Text="Agregar" OnClick="btnNuevoUsuario_Click" CssClass="btn"/>
                </div>
            </div>
        </div>
    </form>
    <!-- Scripts de Bootstrap -->
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.5.4/dist/umd/popper.min.js"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
    <footer>
        <p>&copy; Todos los derechos reservados</p>
        <p>R A M A V E</p>
    </footer>
    <script>
        function togglePasswordVisibility() {
            var passwordInput = document.getElementById('<%= txtContrasena.ClientID %>');
            var icon = document.querySelector('.toggle-password');
            if (passwordInput.type === 'password') {
                passwordInput.type = 'text';
                icon.textContent = '🔓';
            } else {
                passwordInput.type = 'password';
                icon.textContent = '🔐';
            }
        }
    </script>
</body>
</html>
