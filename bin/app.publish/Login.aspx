<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="PUCotizador.Login" Async="true" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>RAMAVE</title>
    <style>
        body {
            background-image: url('Imagenes/ramavebki.png');
            background-size: cover;
            background-position: center;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 0;
        }

        .container {
            width: 400px; /* Ancho del contenedor */
            margin: 100px auto;
            background-color: #f8f9fa;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0px 4px 8px rgba(0, 0, 0, 0.1);
        }
        
        h1 {
            text-align: center;
            color: #df2c14;
        }

        .form-group {
            margin-bottom: 10px;
        }

        label {
            display: block;
            padding-block-start: 5px;
            margin-bottom: 5px;
            color: #df2c14;
            font-weight: bold;
        }

        input[type="text"],
        input[type="password"],
        input[type="submit"] {
            width: calc(100% - 42px); /* Ajusta el ancho para compensar el padding */
            padding: 10px;
            border: 1px solid transparent; /* Borde inicial sin color */
            border-radius: 5px;
            box-sizing: border-box; /* Incluye el padding y el borde en el ancho total */
            margin-left: 0;
            margin-right: 0;
            display: block;
            margin: 0 auto; /* Centra los elementos */
        }

            input[type="text"]:focus,
            input[type="password"]:focus {
                border-color: #6a0606; /* Color del borde cuando está en foco */
                border-width: 1px; /* Ancho del borde */
                outline: none; /* Eliminar el contorno por defecto del navegador */
            }

        input[type="password"] {
            margin-bottom: 35px; /* Añadir margen inferior de 35px */
        }

        input[type="submit"] {
            width: calc(100% - 42px); /* Ajusta el ancho para compensar el padding */
            background-color: #df2c14;
            color: #fff;
            font-weight: bold;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

            input[type="submit"]:hover {
                background-color: #f51441;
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

        .password-container {
            position: relative;
        }

            .password-container input {
                padding-right: 200px; /* Espacio para el icono */
            }

            .password-container .toggle-password {
                position: absolute;
                top: 50px;
                right: 30px;
                transform: translateY(-50%);
                cursor: pointer;
            }

     #lblMensaje{
         font-size:30px;
         color:#ff7b00 !important;
     }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">       
            <h1>Iniciar Sesión</h1>
            <%--<div style="text-align:center">
                <img src="Imagenes/logotipo.png" alt="Imagen" style="width: 20%; margin-bottom: 20px; display: inline-block"/>
            </div>--%>
            <div class="form-group">
                <label for="txtCorreo">Correo:</label>
                <asp:TextBox ID="txtCorreo" runat="server" placeholder="Ingrese su correo" required="required" CssClass="input-text" />
            </div>
            <div class="form-group">
                <div class="password-container">
                <label for="txtPassword">Contraseña:</label>
                <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" placeholder="Ingrese su contraseña" required="required" CssClass="input-password" />
                 <span class="toggle-password" onclick="togglePasswordVisibility()">🔐</span>
            </div>
            </div>
            <asp:Button ID="btnIniciarSesion" runat="server" Text="Iniciar Sesión" OnClick="btnIniciarSesion_Click"/> <br />
            <asp:Label ID="lblMensaje" runat="server" ForeColor="#3c3c3c" Visible="true"></asp:Label>  
        </div>
    </form>
     <footer>
        <p> &copy; Todos los derechos reservados</p>
         <p> R A M A V E </p>
    </footer>

     <script>
         function togglePasswordVisibility() {
             var passwordInput = document.getElementById('<%= txtPassword.ClientID %>');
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
