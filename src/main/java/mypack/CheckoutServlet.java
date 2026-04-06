/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 *
 *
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
 * Description:
 *
 * CheckoutServlet.java - Controller Servlet for Project 1
 *
 * URL Mapping: /CheckoutServlet
 *
 * Workflow:
 *
 *
 * SAves items and writes to database.
 *
 *
 *
 *
 *
 *
 *
 */

package mypack;

import jakarta.persistence.criteria.Order;
import jakarta.servlet.RequestDispatcher;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

import mypack.CartDatabaseObject;
import mypack.CartItemBean;

@WebServlet(name = "CheckoutServlet", urlPatterns = {"/CheckoutServlet"})
public class CheckoutServlet extends HttpServlet {

    private CartDatabaseObject orderSave;

    public void init () {
        orderSave = new CartDatabaseObject();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null) {
            response.sendRedirect("productlist.html");
            return;
        }

        String fullName = request.getParameter("fullname");
        String email = request.getParameter("email");
        String address = request.getParameter("address");

        String orderId = UUID.randomUUID().toString();
        String shortorderId = orderId.substring(0, 13).toUpperCase();

        String trackingNumber = UUID.randomUUID().toString();

        session.setAttribute("fullname", fullName);
        session.setAttribute("email", email);
        session.setAttribute("address", address);

        session.setAttribute("order_id", shortorderId);
        session.setAttribute("order_tracking", trackingNumber);

        CartItemBean order = new CartItemBean();
        order.setOrderName(fullName);
        order.setOrderEmail(email);
        order.setOrderAddress(address);
        order.setOrderId(shortorderId);
        order.setOrderTracking(trackingNumber);

        ShoppingCartBean cart = (ShoppingCartBean) session.getAttribute("shoppingCart");

        if (cart == null || cart.getItems() == null || cart.getItems().isEmpty()) {
            response.sendRedirect("ViewCart.jsp");
            return;
        }

        CartDatabaseObject orderItems = new CartDatabaseObject();

        boolean statusorder = orderSave.saveOrder(order);
        boolean statusorderitems = orderItems.saveItems(cart, shortorderId);

        if ((statusorder) && (statusorderitems)) {

            // Save a snapshot of completed order items for the confirmation page
            ShoppingCartBean completedOrderItems = new ShoppingCartBean();
            for (CartItemBean item : cart.getItems()) {
                CartItemBean copiedItem = new CartItemBean();
                copiedItem.setProductId(item.getProductId());
                copiedItem.setProductName(item.getProductName());
                copiedItem.setProductPrice(item.getProductPrice());
                copiedItem.setProductQuantity(item.getProductQuantity());
                completedOrderItems.addItem(copiedItem);
            }

            session.setAttribute("completedOrderItems", completedOrderItems);

            // Set successful status for display on confirmation page
            session.setAttribute("order_status", "successful");

            // Clear the live shopping cart after successful order placement
            session.removeAttribute("shoppingCart");
            session.removeAttribute("cartItem");

            response.sendRedirect("OrderConfirmation.jsp?orderId=" + shortorderId);
        } else {
            response.sendRedirect("error.jsp");
        }
    }

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

        try (PrintWriter out = response.getWriter()) {

            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet CheckoutServlet Process Request Section</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet CheckoutServlet at " + request.getContextPath() + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        processRequest(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}