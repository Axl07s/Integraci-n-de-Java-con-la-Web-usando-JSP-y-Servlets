<%-- 
    Document   : listar
    Created on : 8 ene 2026, 5:42:59 p. m.
    Author     : AXEL
--%>

<%@page import="java.util.List"%>
<%@page import="modelo.Estudiante"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Lista de Inscritos</title>
        <link rel="stylesheet" type="text/css" href="estilos.css">
    </head>
    <body>
        <div class="container" style="width: 500px;">
            <h2>Estudiantes Inscritos</h2>
            
            <table>
                <thead>
                    <tr>
                        <th>Nombre</th>
                        <th>Correo</th>
                        <th>Curso</th>
                    </tr>
                </thead>
                <tbody>
                    <% 
                        // Recuperamos la lista enviada por el Servlet
                        List<Estudiante> lista = (List<Estudiante>) request.getAttribute("listaEstudiantes");
                        
                        if (lista != null && !lista.isEmpty()) {
                            for (Estudiante e : lista) {
                    %>
                    <tr>
                        <td><%= e.getNombre() %></td>
                        <td><%= e.getCorreo() %></td>
                        <td><%= e.getCurso() %></td>
                    </tr>
                    <% 
                            }
                        } else {
                    %>
                    <tr>
                        <td colspan="3" style="text-align: center;">No hay registros</td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
            
            <br>
            <a href="index.jsp">Volver al Registro</a>
        </div>
    </body>
</html>
