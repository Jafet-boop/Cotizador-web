<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MostrarUsuarios.aspx.cs" Inherits="PUCotizador.Paginas.Administrador.MostrarUsuarios" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>VER USUARIOS</title>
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
            padding: 20px;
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

        .navbar-nav li.nav-item a.nav-link:hover,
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
            padding: 30px;
            text-align: center;
            align-items: center;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            color: #3c3c3c;
        }

        .regr {
            padding-top: 40px;
        }

        .full-width-table {
            width: 100%;
            padding: 50px;
            padding-top: 10px;
        }

        .text-center {
            text-align: center;
        }

        .cell-padding {
            padding: 15px;
        }

        .table thead th {
            background-color: #940B12;
            color: #ffffff;
        }

        .header-style {
            background-color: #940B12 !important;
            color: #ffffff !important;
            font-weight: bold !important;
        }

        .btn-purple {
            background-color: rgb(182, 149, 192);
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
            border: 3px solid #0b4462; /* Borde  */
            outline: none;
            font-size: 1rem;
            border-radius:20px;
        }

        .form-label {
            padding-left:10px;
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
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark navbar-custom">
        <div class="container">
            <a class="navbar-brand" href="Index.aspx">CORTINAS RAMAVE</a>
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
            <ul class="nav justify-content-left" style="padding-left: 120px">
                <li class="regr nav-item">
                    <a class="nav-link active" href="Index.aspx">↲ REGRESAR</a>
                </li>
            </ul>
            <h5>VER USUARIOS</h5>
            <br />
            <div class="search-container">
                <div class="form-outline" data-mdb-input-init=" ">
                    <input type="search" class="form-control" id="datatable-search-input" placeholder="" onkeyup="buscarUsuario()" />
                    <label class="form-label" for="datatable-search-input">BUSCAR POR NOMBRE</label>
                </div>
            </div>
            <div id="datatable">
                <div class="container mt-5 full-width-table">
                    <div class="table-responsive">
                        <asp:GridView ID="GridViewUsuarios" runat="server" CssClass="table table-bordered text-center" AutoGenerateColumns="false" AllowPaging="true" PageSize="10" OnPageIndexChanging="GridViewUsuarios_PageIndexChanging">
                            <Columns>
                                <asp:BoundField DataField="IdUsuarios" HeaderText="ID" ItemStyle-CssClass="text-center cell-padding" HeaderStyle-CssClass="text-center cell-padding header-style" />
                                <asp:BoundField DataField="Nombre" HeaderText="Nombre" ItemStyle-CssClass="text-center cell-padding" HeaderStyle-CssClass="text-center cell-padding header-style" />
                                <asp:BoundField DataField="correo" HeaderText="Correo Electrónico" ItemStyle-CssClass="text-center cell-padding" HeaderStyle-CssClass="text-center cell-padding header-style" />
                                <asp:TemplateField HeaderText="Contraseña" ItemStyle-CssClass="text-center cell-padding" HeaderStyle-CssClass="text-center cell-padding header-style">
                                    <ItemTemplate>
                                        <span id="passwd_<%# Container.DataItemIndex %>" data-text='<%# Eval("passwd") %>' data-type="password" style="display: inline-block; width: auto;">
                                            <%# new String('*', Eval("passwd").ToString().Length) %>
                                         </span>
                                        <span class="toggle-password" style="cursor: pointer;" onclick="togglePasswordVisibility('passwd_<%# Container.DataItemIndex %>')">🔐</span>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:BoundField DataField="rol" HeaderText="Rol" ItemStyle-CssClass="text-center cell-padding" HeaderStyle-CssClass="text-center cell-padding header-style" />
                                <asp:TemplateField HeaderText="Editar" ItemStyle-CssClass="text-center cell-padding" HeaderStyle-CssClass="text-center cell-padding header-style">
                                    <ItemTemplate>
                                        <a href='<%# Eval("IdUsuarios", "EditarUsuario.aspx?id={0}") %>' class="btn btn-warning">Editar</a>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Eliminar" ItemStyle-CssClass="text-center cell-padding" HeaderStyle-CssClass="text-center cell-padding header-style">
                                    <ItemTemplate>
                                        <a href='<%# Eval("IdUsuarios", "EliminarUsuario.aspx?id={0}") %>' class="btn-danger btn btn-danger">Eliminar</a>
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                        </asp:GridView>
                    </div>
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
        function togglePasswordVisibility(id) {
            var passwordSpan = document.getElementById(id);
            var icon = passwordSpan.nextElementSibling;
            if (passwordSpan.dataset.type === 'password') {
                passwordSpan.textContent = passwordSpan.dataset.text;
                passwordSpan.dataset.type = 'text';
                icon.textContent = '🔓';
            } else {
                passwordSpan.textContent = '*'.repeat(passwordSpan.dataset.text.length);
                passwordSpan.dataset.type = 'password';
                icon.textContent = '🔐';
            }
        }
   </script>

    <script>
        function buscarUsuario() {
            var input = document.getElementById("datatable-search-input");
            var filter = input.value.toUpperCase();
            var table = document.getElementById("GridViewUsuarios");
            var tr = table.getElementsByTagName("tr");

            for (var i = 0; i < tr.length; i++) {
                var td = tr[i].getElementsByTagName("td")[1]; // Filtrar por segunda columna (Nombre en este caso)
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
