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

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.math.BigDecimal" %>
<%@ page import="mypack.ShoppingCartBean" %>
<%@ page import="mypack.CartItemBean" %>
<%@ page import="mypack.CartDatabaseObject" %>

<%
    CartDatabaseObject setupDB = new CartDatabaseObject();
    boolean dbstatus = setupDB.setupDatabase();

    ShoppingCartBean cart = (ShoppingCartBean) session.getAttribute("shoppingCart");

    Boolean loggedInFlag = (Boolean) session.getAttribute("isLoggedIn");
    boolean isLoggedIn = loggedInFlag != null && loggedInFlag;
    String loggedInUserEmail = (String) session.getAttribute("loggedInUserEmail");

    BigDecimal cartTotal = BigDecimal.ZERO;
    if (cart != null && cart.getItems() != null) {
        for (CartItemBean item : cart.getItems()) {
            if (item.getProductPrice() != null) {
                BigDecimal lineTotal = item.getProductPrice().multiply(new BigDecimal(item.getProductQuantity()));
                cartTotal = cartTotal.add(lineTotal);
            }
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Your Cart</title>
    <link rel="stylesheet" type="text/css" href="stylesheet/style.css">

    <style>
        .page-title {
            text-align: center;
            font-size: 26px;
            font-weight: bold;
            color: #3a3a3a;
            margin: 10px 0 18px 0;
            padding-bottom: 10px;
            border-bottom: 1px solid #e6e6e6;
        }

        .content-wrapper {
            width: 85%;
            min-width: 320px;
            max-width: 1100px;
            margin: 30px auto;
            background: #fff;
            padding: 22px 26px;
            border-radius: 12px;
            box-shadow: 0 6px 18px rgba(0,0,0,0.12);
            box-sizing: border-box;
        }

        .message {
            margin: 14px 0;
            font-size: 15px;
        }

        .login-status {
            text-align: right;
            font-size: 15px;
            font-weight: bold;
            color: #2e6b3f;
            margin-bottom: 10px;
        }

        .table-wrapper {
            width: 100%;
            overflow-x: auto;
        }

        .data-table {
            width: 100%;
            border-collapse: collapse;
            margin: 16px 0;
        }

        .data-table th,
        .data-table td {
            padding: 10px 8px;
            border: 1px solid #d1d8de;
            text-align: left;
            font-size: 14px;
            vertical-align: middle;
            box-sizing: border-box;
        }

        .data-table th {
            background: #f0f4f0;
            color: #2e6b3f;
            font-weight: bold;
        }

        .data-table tr:nth-child(even) td {
            background: #f9fafb;
        }

        .action-form {
            display: inline;
            margin: 0;
            padding: 0;
            width: auto !important;
            min-width: 0 !important;
            max-width: none !important;
            background: transparent !important;
            box-shadow: none !important;
            border-radius: 0 !important;
        }

        .action-form input,
        .action-form button {
            margin: 0;
        }

        .qty-input {
            width: 70px;
            padding: 8px 10px;
            border: 1px solid #cfd6dd;
            border-radius: 8px;
            font-size: 14px;
            box-sizing: border-box;
        }

        .small-btn {
            background: #2e6b3f;
            color: #fff;
            font-weight: bold;
            border: none;
            border-radius: 8px;
            padding: 8px 14px;
            font-size: 13px;
            cursor: pointer;
        }

        .small-btn:hover {
            background: #1e5c35;
        }

        .remove-btn {
            background: #6c757d;
        }

        .remove-btn:hover {
            background: #495057;
        }

        .total-box {
            text-align: right;
            font-size: 18px;
            font-weight: bold;
            margin-top: 16px;
            color: #2e6b3f;
        }

        .btn-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 12px;
            margin-top: 24px;
            flex-wrap: wrap;
        }

        .btn-left,
        .btn-center,
        .btn-right {
            display: flex;
            align-items: center;
            gap: 10px;
            flex-wrap: wrap;
        }

        .btn-edit {
            background: #2e6b3f;
            color: #fff;
            font-weight: bold;
            border: none;
            border-radius: 10px;
            padding: 12px 22px;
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
            padding: 12px 22px;
            font-size: 15px;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
        }

        .btn-new:hover {
            background: #495057;
        }

        .logout-form {
            display: inline;
            margin: 0;
            padding: 0;
            width: auto !important;
            min-width: 0 !important;
            max-width: none !important;
            background: transparent !important;
            box-shadow: none !important;
            border-radius: 0 !important;
        }

        @media (max-width: 768px) {
            .btn-row {
                flex-direction: column;
                align-items: stretch;
            }

            .btn-left,
            .btn-center,
            .btn-right {
                justify-content: center;
            }

            .total-box,
            .login-status {
                text-align: center;
            }
        }
    </style>
</head>

<body>
    <div class="content-wrapper">
        <div class="page-title">Your Cart</div>

        <% if (isLoggedIn && loggedInUserEmail != null) { %>
            <div class="login-status">Logged in as: <%= loggedInUserEmail %></div>
        <% } %>

        <%
            if (cart == null || cart.getItems() == null || cart.getItems().isEmpty()) {
        %>
            <p class="message">Your cart is empty.</p>
        <%
            } else {
        %>
            <div class="table-wrapper">
                <table class="data-table">
                    <thead>
                        <tr>
                            <th>Product Id</th>
                            <th>Product Name</th>
                            <th>Price</th>
                            <th>Quantity</th>
                            <th>Line Total</th>
                            <th>Update</th>
                            <th>Remove</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            for (CartItemBean item : cart.getItems()) {
                                BigDecimal lineTotal = BigDecimal.ZERO;
                                if (item.getProductPrice() != null) {
                                    lineTotal = item.getProductPrice().multiply(new BigDecimal(item.getProductQuantity()));
                                }
                        %>
                        <tr>
                            <td><%= item.getProductId() %></td>
                            <td><%= item.getProductName() %></td>
                            <td>$<%= item.getProductPrice() %></td>
                            <td>
                                <form class="action-form" action="UpdateCartServlet" method="post">
                                    <input class="qty-input" type="number" name="quantity"
                                           value="<%= item.getProductQuantity() %>" min="0">
                                    <input type="hidden" name="productId" value="<%= item.getProductId() %>">
                                    <input type="hidden" name="productName" value="<%= item.getProductName() %>">
                                    <input type="hidden" name="action" value="update">
                            </td>
                            <td>$<%= lineTotal %></td>
                            <td>
                                    <button class="small-btn" type="submit">Update</button>
                                </form>
                            </td>
                            <td>
                                <form class="action-form" action="UpdateCartServlet" method="post">
                                    <input type="hidden" name="productId" value="<%= item.getProductId() %>">
                                    <input type="hidden" name="quantity" value="<%= item.getProductQuantity() %>">
                                    <input type="hidden" name="action" value="remove">
                                    <button class="small-btn remove-btn" type="submit">Remove</button>
                                </form>
                            </td>
                        </tr>
                        <%
                            }
                        %>
                    </tbody>
                </table>
            </div>

            <div class="total-box">
                Cart Total: $<%= cartTotal %>
            </div>
        <%
            }
        %>

        <div class="btn-row">
            <div class="btn-left">
                <a class="btn-new" href="productList.jsp">Add More Items</a>
            </div>

            <div class="btn-center">
                <% if (isLoggedIn) { %>
                    <a class="btn-new" href="Logout">Logout</a>
                <% } else { %>
                    <a class="btn-new" href="Login?returnTo=ViewCart.jsp">Login</a>
                <% } %>
            </div>

            <div class="btn-right">
                <a class="btn-edit" href="CheckoutForm.jsp">Checkout Now</a>
            </div>
        </div>
    </div>
</body>
</html>