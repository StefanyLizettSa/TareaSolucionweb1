/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package service;
import factory.FiguraFactory;
import model.Figura;
public class FiguraService {
    public double calcularArea(String tipo, double valor) {
        Figura figura = FiguraFactory.crearFigura(tipo, valor);
        return figura.calcularArea();
    }
}
