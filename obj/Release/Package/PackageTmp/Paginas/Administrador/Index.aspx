<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>INICIO</title>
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
        justify-content: center;
        align-items: center;
        padding-top: 0px; /* Ajusta este valor según sea necesario */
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
        margin-bottom: 0px;
    }

    .nav-link {
        position: relative;
        color: #940B12 !important;
        transition: color 0.3s ease, transform 0.3s ease;
        width: 100%;
        text-align: center;
    }

    .nav-link:hover {
        color: #940B12 !important; /* Color rojo al pasar el cursor */
        text-decoration: none;
    }

    .nav-link::before {
        content: '';
        position: absolute;
        width: 100vw;
        height: 2px;
        bottom: 0;
        left: -50vw; /* Coloca el subrayado en el centro de la pantalla */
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

    h5 {
        margin: 10px 0; /* Ajusta este valor según sea necesario */
        text-align: center;
        align-items: center;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        color: #3c3c3c;
        font-size:30px;
    }

/*    ---------------------------------------*/
    /* Estilo específico para nav-link dentro de nav-item que no tiene la clase "exit" */
    .nav-item:not(.exit) .nav-link {
        /* Estilos generales que se aplican a los nav-link, excluyendo el caso de "Salir" */
        position: relative;
        color: #940B12 !important;
        transition: color 0.3s ease, transform 0.3s ease;
        width: 100%;
        text-align: center;
    }

        /* Estilo para nav-link al hacer hover, excluyendo el caso de "Salir" */
        .nav-item:not(.exit) .nav-link:hover {
            color: #940B12 !important; /* Color rojo al pasar el cursor */
            text-decoration: none;
            transform: scale(1.2); /* Aumenta el tamaño del texto al pasar el cursor */
        }

    /* Asegura que "Salir" no tenga el efecto de transformación al pasar el cursor */
    exit .nav-item .nav-link:hover {
        transform: none; /* Elimina cualquier transformación para "Salir" al pasar el cursor */
    }

    /* Elimina el subrayado al pasar el cursor sobre el enlace "Salir" */
    .exit .nav-link::before {
        display: none;
    }

    /* Centrar los nav-items en una columna */
    .nav-column {
        display: flex;
        flex-direction: column;
        align-items: center;
    }

        .nav-column .nav-item {
            margin-bottom: 10px;
        }

 @media (max-width: 768px) {
     .container-wrapper {
         padding: 0px;
         margin: 0px;
     }

      .nav-link::before {
     content: '';
     position: absolute;
     width: 100vw;
     height: 2px;
     bottom: 0;
     left: -30vw; /* Coloca el subrayado en el centro de la pantalla */
     background-color: #940B12;
     visibility: hidden;
     transform: scaleX(0);
     transition: all 0.3s ease;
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
                <li class=" exit nav-item">
                     <a class="nav-link" href="../../Login.aspx"> <i class="bi bi-box-arrow-left"></i>   Salir</a>
                </li>
            </ul>
        </div>
    </div>
</nav>
<form id="form1" runat="server">
    <div class="container-wrapper">
        <h5>¿Qué desea hacer?</h5>
        <br />
        <ul class="nav nav-column">
            <li class="nav-item">
                <a class="nav-link active" href="MostrarUsuarios.aspx">VER USUARIOS</a>
            </li>
            <li class="nav-item">
                <a class="nav-link active" href="NuevoUsuario.aspx">ALTA USUARIO</a>
            </li>
            <li class="nav-item">
                <a class="nav-link active" href="MostarInventario.aspx">VER INVENTARIO DE TELAS</a>
            </li>
            <li class="nav-item">
                <a class="nav-link active" href="MostrarCostos.aspx">VER COSTOS DE MATERIALES</a>
            </li>
         
            <li class="nav-item">
                <a class="nav-link active" href="ElegirCortina.aspx">VER LISTA DE COTIZACIONES</a>
            </li>
            <li class="nav-item">
                <a class="nav-link active" href="Nueva-Marca.aspx">AGREGAR NUEVA MARCA</a>
            </li>
            <li class="nav-item">
                <a class="nav-link active" href="Nuevo-Modelo.aspx">AGREGAR NUEVO MODELO</a>
            </li>
        </ul>
    </div>
</form>
<!-- Scripts de Bootstrap -->
<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.5.4/dist/umd/popper.min.js"></script>
<script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>

<footer>
    <p>&copy;Todos los derechos reservados</p>
    <p>R A M A V E</p>
</footer>
</body>
</html>
