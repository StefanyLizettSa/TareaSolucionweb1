<%-- 
    Document   : factory
    Created on : 3 abr. 2026, 6:29:37 p. m.
    Author     : 75190
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("nombre") == null) {
        response.sendRedirect("Inicio Sesion.jsp");
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Factory Figuras</title>
        <link rel="icon" type="image/png" href="imagenes/icon2.png">
        <!-- Bootstrap CSS -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
        <!-- Bootstrap JS -->
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
    </head>
    <body class="bg-light">

<div class="container mt-5">
    <div class="card p-4 shadow">
        <h2 class="text-center">Factory - Figuras</h2>
        <form action="factory" method="post">
            <div class="mb-3">
                <label>Tipo de figura</label>
                <select name="tipo" class="form-control">
                    <option value="circulo">Círculo</option>
                    <option value="cuadrado">Cuadrado</option>
                </select>
            </div>
            <div class="mb-3">
                <label>Valor (radio o lado)</label>
                <input type="number" step="any" name="valor" class="form-control" required>
            </div>
            <button class="btn btn-primary w-100">Calcular</button>
        </form>
        <c:if test="${not empty area}">
            <div class="alert alert-success mt-3 text-center">
                Área: ${area}
            </div>
        </c:if>
    </div>
    <div class="mt-3 text-center">
    <a href="login.jsp" class="btn btn-secondary">
        ⬅ Regresar al Login
    </a>
    </div>
    <div class="mt-3 text-center">
    <a href="logout" class="btn btn-danger">
        🚪 Cerrar sesión
    </a>
</div>
</div>
</body>
</html>
