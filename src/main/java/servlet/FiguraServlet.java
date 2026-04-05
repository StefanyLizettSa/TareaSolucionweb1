/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package servlet;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import service.FiguraService;
@WebServlet(name = "FiguraServlet", urlPatterns = {"/factory"})
public class FiguraServlet extends HttpServlet {

    private FiguraService service;

    @Override
    public void init() throws ServletException {
        service = new FiguraService();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String tipo = request.getParameter("tipo");
        double valor = Double.parseDouble(request.getParameter("valor"));

        double area = service.calcularArea(tipo, valor);

        request.setAttribute("area", area);
        request.getRequestDispatcher("factory.jsp").forward(request, response);
    }
}
