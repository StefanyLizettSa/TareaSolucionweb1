<%-- 
    Document   : decorator
    Created on : 3 abr. 2026, 7:03:16 p. m.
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
        <title>Decorator Café</title>
        <link rel="icon" type="image/png" href="imagenes/icon2.png">
        <!-- Bootstrap CSS -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
        <!-- Bootstrap JS -->
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
    </head>
    <body class="bg-light">

<div class="container mt-5">

    <div class="card p-4 shadow">
        <h2 class="text-center">Decorator - Café</h2>

        <form action="decorator" method="post">

            <div class="form-check">
                <input type="checkbox" name="leche" class="form-check-input">
                <label class="form-check-label">Leche</label>
            </div>

            <div class="form-check">
                <input type="checkbox" name="chocolate" class="form-check-input">
                <label class="form-check-label">Chocolate</label>
            </div>

            <button class="btn btn-success mt-3 w-100">Preparar</button>
        </form>
        <c:if test="${not empty costo}">
            <div class="alert alert-info mt-3 text-center">
                ${descripcion} <br>
                Total: $${costo}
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
