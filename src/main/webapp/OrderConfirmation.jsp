<%-- 
    Document   : Order Confirmation
    Created on : Mar 18, 2026, 7:16:31 PM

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

<%@page import="java.util.List"%>
<%@page import="mypack.CartItemBean"%>
<%@page import="mypack.ShoppingCartBean"%>
<%@page language="java" contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="mypack.CheckoutServlet"%>
<%@page import="mypack.CartDatabaseObject"%>

<jsp:useBean id="checkout" class="mypack.CheckoutServlet" scope="session" />

<!DOCTYPE html>
<html>
    <head>
        <title>Completed Order</title>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link rel="stylesheet" type="text/css" href="stylesheet/style.css">
        <style>
            .btn-edit {
                background: #2e6b3f;
                color: #fff;
                font-weight: bold;
                border: none;
                border-radius: 10px;
                padding: 12px 28px;
                font-size: 15px;
                cursor: pointer;
                text-decoration: none;
                display: inline-block;
            }

            .btn-edit:hover { 
                background: #1e5c35; 
            }

            .btn-new {
                background: #6c757d;
                color: #fff;
                font-weight: bold;
                border: none;
                border-radius: 10px;
                padding: 12px 28px;
                font-size: 15px;
                cursor: pointer;
                text-decoration: none;
                display: inline-block;
                margin-left: 14px;
            }

            .btn-new:hover { 
                background: #495057; 
            }

            .cart-table {
                width: 100%;
                border-collapse: collapse;
                margin-top: 16px;
            }

            .cart-table th,
            .cart-table td {
                padding: 10px 14px;
                text-align: left;
                vertical-align: middle;
            }

            .cart-table th {
                color: #2e6b3f;
                font-weight: bold;
            }

            .btn-row {
                text-align: center;
                margin-top: 20px;
            }

            .logout-form {
                display: inline-block;
                margin: 0;
                padding: 0;
                width: auto !important;
                min-width: 0 !important;
                max-width: none !important;
                background: transparent !important;
                box-shadow: none !important;
                border-radius: 0 !important;
            }
        </style>
    </head>

    <body>

<%
        session = request.getSession(false);

        String fullname       = (String) session.getAttribute("fullname");
        String email          = (String) session.getAttribute("email");
        String address        = (String) session.getAttribute("address");

        String order_id       = (String) session.getAttribute("order_id");
        String order_tracking = (String) session.getAttribute("order_tracking");
        String order_status   = (String) session.getAttribute("order_status");

        if (order_status != null && !order_status.isEmpty()) {
            order_status = order_status.substring(0,1).toUpperCase() + order_status.substring(1).toLowerCase();
        }
%>

        <form action="productlist.html" method="POST">

            <input type="hidden" name="actionType" value="update">

            <header>Completed Order Results</header>

            <fieldset>
                <legend>Customer Information</legend>

                <label>Customer Name:
                    <input type="text" 
                           name="fullname"
                           value="<%= fullname %>">
                </label>
                <br>

                <label>Email Address:
                    <input type="email" 
                           name="email"
                           value="<%= email %>">
                </label>
                <br>

                <label>Shipping Address:
                    <input type="text"
                           name="address"
                           value="<%= address %>">
                </label>
                <br>
            </fieldset>

            <fieldset>
                <legend>Order Specific Details</legend>

                <label>Order Number:
                    <input type="text"
                           name="order_id"
                           value="<%= order_id %>">
                </label>
                <br>

                <label>Order Status:
                    <input type="text"
                           name="order_status"
                           value="<%= order_status %>">
                </label>
                <br>

                <label>Order Tracking Number:
                    <input type="text"
                           name="order_tracking_number"
                           value="<%= order_tracking %>">
                </label>
                <br>

                <fieldset>
                    <legend>Completed Order Product List</legend>

                    <table class="cart-table">
                        <tr>
                            <th>Product Id</th>
                            <th>Product Name</th>
                            <th>Price</th>
                            <th>Quantity</th>
                        </tr>

                        <%
                            ShoppingCartBean completedOrderItems = (ShoppingCartBean) session.getAttribute("completedOrderItems");
                            if (completedOrderItems == null || completedOrderItems.getItems().isEmpty()) {
                        %>
                            <tr>
                                <td colspan="4">Your completed order items are not available.</td>
                            </tr>
                        <%
                            } else {
                                for (CartItemBean item : completedOrderItems.getItems()) {
                        %>
                            <tr>
                                <td><%= item.getProductId() %></td>
                                <td><%= item.getProductName() %></td>
                                <td><%= item.getProductPrice() %></td>
                                <td><%= item.getProductQuantity() %></td>
                            </tr>
                        <%
                                }
                            }
                        %>
                    </table>
                </fieldset>

                <footer>
                    <div class="btn-row">
                        <input type="submit" value="Start New Order">

                        <form class="logout-form" action="Logout" method="Post">
                            <button class="btn-new" type="submit">Clear Session / Logout</button>
                        </form>
                    </div>
                </footer>

            </fieldset>
        </form>

    </body>
</html>