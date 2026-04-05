/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package factory;
import model.*;
public class FiguraFactory {
    public static Figura crearFigura(String tipo, double valor) {

        if (tipo.equalsIgnoreCase("circulo")) {
            return new Circulo(valor);
        } else if (tipo.equalsIgnoreCase("cuadrado")) {
            return new Cuadrado(valor);
        }
        return null;
    }
}
