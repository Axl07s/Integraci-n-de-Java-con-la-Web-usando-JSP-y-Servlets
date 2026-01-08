<%-- 
    Document   : index
    Created on : 8 ene 2026, 5:42:34 p. m.
    Author     : AXEL
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Registro Curso Virtual</title>
        <link rel="stylesheet" type="text/css" href="estilos.css">
    </head>
    <body>
        <div class="container">
            <h2>Registro de Estudiantes</h2>
            
            <% if(request.getAttribute("mensaje") != null) { %>
                <p style="color: green; text-align: center;">
                    <%= request.getAttribute("mensaje") %>
                </p>
            <% } %>

            <form action="RegistroServlet" method="POST">
                <label>Nombre:</label>
                <input type="text" name="nombre" required>
                
                <label>Correo:</label>
                <input type="email" name="correo" required>
                
                <label>Curso:</label>
                <select name="curso">
                    <option value="Java Web">Java Web</option>
                    <option value="Base de Datos">Base de Datos</option>
                    <option value="Ingeniería de SW">Ingeniería de SW</option>
                </select>

                <button type="submit" name="accion" value="Guardar" class="btn-save">
                    Guardar
                </button>
                
                <button type="submit" name="accion" value="Mostrar registros" class="btn-show">
                    Mostrar registros
                </button>
            </form>
        </div>
    </body>
</html>
