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
import java.math.BigDecimal;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet(name = "AddToCartServlet0", urlPatterns = {"/AddToCartServlet0"})
public class AddToCartServlet0 extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int productId = Integer.parseInt(request.getParameter("id"));
        String productName = request.getParameter("name");
        BigDecimal productPrice = new BigDecimal(request.getParameter("price"));

        int quantityToAdd = 1;
        try {
            quantityToAdd = Integer.parseInt(request.getParameter("quantity"));
            if (quantityToAdd < 1) {
                quantityToAdd = 1;
            }
        } catch (Exception e) {
            quantityToAdd = 1;
        }

        CartItemBean item = new CartItemBean();
        item.setProductId(productId);
        item.setProductName(productName);
        item.setProductPrice(productPrice);
        item.setProductQuantity(quantityToAdd);

        HttpSession session = request.getSession(true);
        ShoppingCartBean cart = (ShoppingCartBean) session.getAttribute("shoppingCart");

        if (cart == null) {
            cart = new ShoppingCartBean();
            session.setAttribute("shoppingCart", cart);
        }

        cart.addItem(item);

        String cartMessage = "Added " + quantityToAdd + " of " + productName + " to cart.";
        session.setAttribute("cartMessage", cartMessage);

        response.sendRedirect("productList.jsp");
    }
}