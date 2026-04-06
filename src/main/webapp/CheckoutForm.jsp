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

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="mypack.ShoppingCartBean" %>
<%@ page import="mypack.CartItemBean" %>
<%@ page import="mypack.CartDatabaseObject" %>
<%@ page import="java.util.List" %>

<%
    CartDatabaseObject setupDB = new CartDatabaseObject();
    boolean dbstatus = setupDB.setupDatabase();

    ShoppingCartBean cart = (ShoppingCartBean) session.getAttribute("shoppingCart");

    Boolean loggedInFlag = (Boolean) session.getAttribute("isLoggedIn");
    boolean isLoggedIn = loggedInFlag != null && loggedInFlag;
    String loggedInUserEmail = (String) session.getAttribute("loggedInUserEmail");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Order Checkout Form</title>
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
            width: 80%;
            min-width: 320px;
            max-width: 1000px;
            margin: 30px auto;
            background: #fff;
            padding: 22px 26px;
            border-radius: 12px;
            box-shadow: 0 6px 18px rgba(0,0,0,0.12);
            box-sizing: border-box;
        }

        .cart-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 16px;
        }

        .cart-table th,
        .cart-table td {
            padding: 10px 12px;
            text-align: center;
            vertical-align: middle;
        }

        .cart-table th {
            color: #2e6b3f;
            font-weight: bold;
        }

        .btn-container {
            text-align: center;
            margin-top: 24px;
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
            margin: 6px;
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
            margin: 6px;
        }

        .btn-new:hover {
            background: #495057;
        }

        .login-status {
            margin-top: 14px;
            font-weight: bold;
            color: #2e6b3f;
            text-align: center;
        }

        .warning-box {
            background: #fff3cd;
            color: #856404;
            border: 1px solid #ffe69c;
            border-radius: 8px;
            padding: 12px 14px;
            margin: 12px 0 16px 0;
            text-align: center;
            font-weight: bold;
        }
    </style>
</head>

<body>
    <div class="content-wrapper">
        <div class="page-title">Order Checkout Form</div>

        <form action="CheckoutServlet" method="POST">
            <fieldset>
                <legend>Order Data Entry</legend>

                <label>Please Enter Customer Name:
                    <input type="text"
                           name="fullname"
                           pattern="[A-Za-z\s]+"
                           required>
                </label>
                <br>

                <label>Please Enter Your Email Address:
                    <input type="email"
                           name="email"
                           value="<%= loggedInUserEmail != null ? loggedInUserEmail : "" %>"
                           required>
                </label>
                <br>

                <label>Please Enter Your Shipping Address:
                    <input type="text"
                           name="address"
                           required>
                </label>
                <br>

                <fieldset>
                    <legend>Current Cart Contents</legend>

                    <%
                        if (cart == null || cart.getItems() == null || cart.getItems().isEmpty()) {
                    %>
                        <div class="warning-box">Your cart is empty.</div>
                    <%
                        } else {
                    %>
                        <table class="cart-table">
                            <thead>
                                <tr>
                                    <th>Product Id</th>
                                    <th>Product Name</th>
                                    <th>Price</th>
                                    <th>Quantity</th>
                                </tr>
                            </thead>
                            <tbody>
                                <%
                                    for (CartItemBean item : cart.getItems()) {
                                %>
                                <tr>
                                    <td><%= item.getProductId() %></td>
                                    <td><%= item.getProductName() %></td>
                                    <td><%= item.getProductPrice() %></td>
                                    <td><%= item.getProductQuantity() %></td>
                                </tr>
                                <%
                                    }
                                %>
                            </tbody>
                        </table>
                    <%
                        }
                    %>

                    <div class="btn-container">
                        <a class="btn-new" href="productList.jsp">Add More Items</a>
                        <input type="submit" value="Place Order">

                        <% if (isLoggedIn) { %>
                            <div class="login-status">
                                Logged in as: <%= loggedInUserEmail %>
                            </div>
                        <% } else { %>
                            <div style="margin-top: 10px;">
                                <a class="btn-edit" href="Login?returnTo=CheckoutForm.jsp">Login</a>
                            </div>
                        <% } %>

                        <div style="margin-top: 10px;">
                            <a class="btn-new" href="Logout">Clear Session / Logout</a>
                        </div>
                    </div>
                </fieldset>
            </fieldset>
        </form>
    </div>
</body>
</html>