/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package datos;

import java.util.ArrayList;
import java.util.List;
import modelo.Estudiante;

public class BaseDatosSimulada {
    // La lista es estática para simular persistencia en memoria
    private static List<Estudiante> listaEstudiantes = new ArrayList<>();

    public static void agregar(Estudiante est) {
        listaEstudiantes.add(est);
    }

    public static List<Estudiante> obtenerTodos() {
        return listaEstudiantes;
    }
}
