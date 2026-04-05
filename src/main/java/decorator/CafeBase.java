/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package decorator;
public class CafeBase implements Cafe{
    @Override
    public String descripcion() {
        return "Café";
    }

    @Override
    public double costo() {
        return 5.0;
    }
}
