/*
 *   Author     : Group 6 CGS4854
 *   
 *   Authors:              FIU ID    
 *   Edward Shaffer        6451221
 *   Courtney Lake         5161306   
 *   Giovanni Manrique     6527444
 *   Kayla Rojas           6336638
 *
 *   Project 1
 * ------------------------------------------------------------
*/


package mypack;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet(name = "UpdateCartServlet", urlPatterns = {"/UpdateCartServlet"})
public class UpdateCartServlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int productId = Integer.parseInt(request.getParameter("productId"));
        int newQuantity = Integer.parseInt(request.getParameter("quantity"));

        HttpSession session = request.getSession();
        ShoppingCartBean cart = (ShoppingCartBean) session.getAttribute("shoppingCart");

        String action = request.getParameter("action");
        if ("remove".equals(action)) {
            newQuantity = 0;
        }

        if (cart != null) {
            for (CartItemBean item : cart.getItems()) {
                if (item.getProductId() == productId) {
                    if (newQuantity <= 0) {
                        cart.removeItem(productId);
                    } else {
                        item.setProductQuantity(newQuantity);
                    }
                    break;
                }
            }
        }

        session.setAttribute("shoppingCart", cart);

        try (Connection conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/project_shopping", "root", "mysql")) {

            String sql = "UPDATE order_items SET product_quantity = ? WHERE product_id = ?";
            PreparedStatement pstmt = conn.prepareStatement(sql);

            pstmt.setInt(1, newQuantity);
            pstmt.setInt(2, productId);
            pstmt.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        response.sendRedirect("ViewCart.jsp");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Update cart servlet updates session cart and order_items quantity";
    }
}