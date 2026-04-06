<%-- 
    Document   : Order Confirmation
    Created on : Mar 18, 2026, 7:16:31 PM

    Author     : Group 6 CGS4854

    Authors:              FIU ID
    Edward Shaffer        6451221
    Courtney Lake         5161306
    Giovanni RuizManrique 6527444
    Kayla Rojas           6336638

    Project 1


Displays an editable form pre-filled with user data from SurveyBean.
    Submits updated data via POST to EditSurveyServlet for modification.

  
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <h1>Hello World!</h1>
    </body>
</html>





<%@ page import="java.sql.*, java.util.*" %>
<%
    HashMap<String, Integer> cart = (HashMap<String, Integer>) session.getAttribute("cart");
    if (cart != null && !cart.isEmpty()) {
        Connection conn = null;
        PreparedStatement orderStmt = null;
        PreparedStatement itemStmt = null;
        ResultSet rs = null;

        try {
            // 1. Connect to DB (Load driver, etc.)
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/shopping_cart", "root", "password");
            conn.setAutoCommit(false); // Transaction start

            // 2. Insert main order and get generated Order ID [9]
            String orderSql = "INSERT INTO orders (customer_name, total_amount) VALUES (?, ?)";
            orderStmt = conn.prepareStatement(orderSql, Statement.RETURN_GENERATED_KEYS);
            orderStmt.setString(1, "Guest User");
            orderStmt.setDouble(2, 100.00); // Calculate actual total
            orderStmt.executeUpdate();

            rs = orderStmt.getGeneratedKeys();
            int orderId = 0;
            if (rs.next()) {
                orderId = rs.getInt(1);
            }

            // 3. Insert Items [6]
            String itemSql = "INSERT INTO order_items (order_id, product_id, quantity, price) VALUES (?, ?, ?, ?)";
            itemStmt = conn.prepareStatement(itemSql);

            for (Map.Entry<String, Integer> entry : cart.entrySet()) {
                itemStmt.setInt(1, orderId);
                itemStmt.setString(2, entry.getKey());
                itemStmt.setInt(3, entry.getValue());
                itemStmt.setDouble(4, 50.00); // Fetch actual price
                itemStmt.addBatch();
            }
            itemStmt.executeBatch();

            conn.commit(); // Commit transaction
            session.removeAttribute("cart"); // Clear cart
            out.println("Order placed successfully! Order ID: " + orderId);

        } catch (Exception e) {
            if (conn != null) conn.rollback();
            e.printStackTrace();
        } finally {
            if (rs != null) rs.close();
            if (orderStmt != null) orderStmt.close();
            if (itemStmt != null) itemStmt.close();
            if (conn != null) conn.close();
        }
    }
%>