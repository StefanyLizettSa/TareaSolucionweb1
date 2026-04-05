/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package decorator;
public class LecheDecorator extends CafeDecorator {
    public LecheDecorator(Cafe cafe) {
        super(cafe);
    }
    @Override
    public String descripcion() {
        return cafe.descripcion() + " + Leche";
    }
    @Override
    public double costo() {
        return cafe.costo() + 2.0;
    }
}
