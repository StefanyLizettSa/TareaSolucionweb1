<%-- 
    Document   : login
    Created on : 4 abr. 2026, 8:24:57 p. m.
    Author     : 75190
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // 🔐 PROTECCIÓN (AQUÍ VA)
    if (session.getAttribute("nombre") == null) {
        response.sendRedirect("InicioSesion.jsp");
        return;
    }
    // Obtener nombre de sesión
    String nombre = (String) session.getAttribute("nombre");
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="icon" type="image/png" href="imagenes/icon2.png">
        <title>Login</title>
        <!-- Bootstrap CSS -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
        <!-- Bootstrap JS -->
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
     <style>
        body {
            background: linear-gradient(to right, #1f4037, #99f2c8);
            height: 100vh;
        }
        .card {
            border-radius: 15px;
        }
    </style>
</head>
<body class="d-flex justify-content-center align-items-center">
<div class="container">
    <div class="row justify-content-center">      
        <!-- TARJETA PRINCIPAL -->
        <div class="col-md-6">
            <div class="card shadow-lg p-4">                
                <!-- TÍTULO -->
                <h3 class="text-center mb-3">Bienvenido</h3>
                <!-- INFO USUARIO -->
                <div class="alert alert-success text-center">
                    <strong>Nombre:</strong> <%= nombre %>
                </div>
                <!-- SECCIÓN DE EJERCICIOS -->
                <h5 class="text-center mb-3">Selecciona un ejercicio</h5>
                <div class="d-grid gap-3">                 
                    <!-- BOTÓN FACTORY -->
                    <a href="factory.jsp" class="btn btn-primary btn-lg">
                        Ejercicio Factory
                    </a>
                    <!-- BOTÓN DECORATOR -->
                    <a href="decorator.jsp" class="btn btn-warning btn-lg">
                        Ejercicio Decorator
                    </a>
                </div>
            </div>
                <div class="mt-3 text-center">
                <a href="logout" class="btn btn-danger">
                🚪 Cerrar sesión
                </a>
            </div>
        </div>
    </div>
</div>
</body>
</html>
