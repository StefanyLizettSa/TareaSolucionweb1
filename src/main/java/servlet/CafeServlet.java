/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package servlet;

import decorator.Cafe;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import service.CafeService;

@WebServlet(name = "CafeServlet", urlPatterns = {"/decorator"})
public class CafeServlet extends HttpServlet {
    private CafeService service;

    @Override
    public void init() throws ServletException {
        service = new CafeService();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        boolean leche = request.getParameter("leche") != null;
        boolean chocolate = request.getParameter("chocolate") != null;
        Cafe cafe = service.prepararCafe(leche, chocolate);
        request.setAttribute("descripcion", cafe.descripcion());
        request.setAttribute("costo", cafe.costo());
        request.getRequestDispatcher("decorator.jsp").forward(request, response);
    }

}
