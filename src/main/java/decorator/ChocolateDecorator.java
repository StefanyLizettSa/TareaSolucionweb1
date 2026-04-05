/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package decorator;
public class ChocolateDecorator extends CafeDecorator {

    public ChocolateDecorator(Cafe cafe) {
        super(cafe);
    }
    @Override
    public String descripcion() {
        return cafe.descripcion() + " + Chocolate";
    }
    @Override
    public double costo() {
        return cafe.costo() + 3.0;
    }
}
