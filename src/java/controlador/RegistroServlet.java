/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */

        
package controlador;        
import datos.BaseDatosSimulada;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.util.List;
import modelo.Estudiante;

@WebServlet(name = "RegistroServlet", urlPatterns = {"/RegistroServlet"})
public class RegistroServlet extends HttpServlet {

    @Override
protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        
        // Capturar qué botón se presionó
        String accion = request.getParameter("accion");

        if ("Guardar".equals(accion)) {
            // 1. Recoger datos del formulario
            String nombre = request.getParameter("nombre");
            String correo = request.getParameter("correo");
            String curso = request.getParameter("curso");

            // 2. Crear objeto y guardar en "Base de Datos"
            Estudiante nuevo = new Estudiante(nombre, correo, curso);
            BaseDatosSimulada.agregar(nuevo);

            // 3. Redirigir al usuario (feedback)
            request.setAttribute("mensaje", "¡Estudiante registrado con éxito!");
            request.getRequestDispatcher("index.jsp").forward(request, response);

        } else if ("Mostrar registros".equals(accion)) {
            // 1. Obtener la lista
            List<Estudiante> lista = BaseDatosSimulada.obtenerTodos();
            
            // 2. Pasar la lista al JSP
            request.setAttribute("listaEstudiantes", lista);
            
            // 3. Ir a la página de listado
            request.getRequestDispatcher("listar.jsp").forward(request, response);
        }
    }
}