/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package service;
import decorator.*;
public class CafeService {
    public Cafe prepararCafe(boolean leche, boolean chocolate) {
        
        Cafe cafe = new CafeBase();

        if (leche) {
            cafe = new LecheDecorator(cafe);
        }

        if (chocolate) {
            cafe = new ChocolateDecorator(cafe);
        }

        return cafe;
    }
}
