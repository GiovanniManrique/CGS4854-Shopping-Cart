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
<%@ page import="java.util.List" %>
<%@ page import="mypack.CartItemBean" %>
<%@ page import="mypack.CartDatabaseObject" %>

<%
    CartDatabaseObject setupDB = new CartDatabaseObject();
    boolean dbstatus = setupDB.setupDatabase();

    List<CartItemBean> productList = (List<CartItemBean>) session.getAttribute("productList");

    String cartMessage = (String) session.getAttribute("cartMessage");
    if (cartMessage != null) {
        session.removeAttribute("cartMessage");
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Product List</title>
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
            max-width: 1200px;
            margin: 30px auto;
            background: #ffffff;
            padding: 22px 26px;
            border-radius: 12px;
            box-shadow: 0 6px 18px rgba(0,0,0,0.12);
            box-sizing: border-box;
        }

        .message {
            text-align: center;
            margin: 18px 0;
            font-size: 15px;
        }

        .success-message {
            background: #d1e7dd;
            color: #0f5132;
            border: 1px solid #badbcc;
            border-radius: 8px;
            padding: 12px 14px;
            margin-bottom: 18px;
            text-align: center;
            font-weight: bold;
        }

        .products-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 22px;
            margin-top: 20px;
        }

        .product-card {
            background: #ffffff;
            border: 1px solid #d9dee3;
            border-radius: 12px;
            padding: 18px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.08);
            text-align: center;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .product-id {
            font-size: 13px;
            color: #6c757d;
            margin-bottom: 8px;
        }

        .product-image-box {
            height: 90px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 14px;
        }

        .product-image {
            width: 72px;
            height: 72px;
            object-fit: contain;
        }

        .product-name {
            font-size: 20px;
            font-weight: bold;
            color: #2e6b3f;
            margin-bottom: 8px;
        }

        .product-description {
            font-size: 14px;
            color: #555;
            margin-bottom: 12px;
            min-height: 38px;
        }

        .product-price {
            font-size: 18px;
            font-weight: bold;
            color: #3a3a3a;
            margin-bottom: 16px;
        }

        .quantity-label {
            display: block;
            font-size: 13px;
            font-weight: 600;
            color: #555;
            margin-bottom: 6px;
        }

        .quantity-input {
            width: 80px;
            padding: 8px 10px;
            border: 1px solid #cfd6dd;
            border-radius: 8px;
            font-size: 14px;
            text-align: center;
            margin-bottom: 12px;
        }

        .product-form {
            margin: 0;
            padding: 0;
            width: auto !important;
            min-width: 0 !important;
            max-width: none !important;
            background: transparent !important;
            box-shadow: none !important;
            border-radius: 0 !important;
        }

        .btn-container {
            text-align: center;
            margin-top: 28px;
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

        .logout-form {
            display: inline-block;
            margin: 6px;
            width: auto !important;
            min-width: 0 !important;
            max-width: none !important;
            background: transparent !important;
            box-shadow: none !important;
            border-radius: 0 !important;
            padding: 0 !important;
        }

        .no-image {
            font-size: 13px;
            color: #888;
        }
    </style>
</head>

<body>
    <div class="content-wrapper">
        <div class="page-title">Product List</div>

        <%
            if (cartMessage != null) {
        %>
            <div class="success-message"><%= cartMessage %></div>
        <%
            }
        %>

        <%
            if (productList == null || productList.isEmpty()) {
        %>
            <p class="message">Your product list is empty.</p>
        <%
            } else {
        %>
            <div class="products-grid">
                <%
                    for (CartItemBean product : productList) {
                %>
                <div class="product-card">
                    <div>
                        <div class="product-id">Product ID: <%= product.getProductId() %></div>

                        <div class="product-image-box">
                            <%
                                String base64Image = product.getBase64Image();
                                if (base64Image != null && !base64Image.trim().isEmpty()) {
                            %>
                                <img class="product-image"
                                     src="data:image/png;base64,<%= base64Image %>"
                                     alt="Product Image">
                            <%
                                } else {
                            %>
                                <div class="no-image">No image</div>
                            <%
                                }
                            %>
                        </div>

                        <div class="product-name"><%= product.getProductName() %></div>
                        <div class="product-description"><%= product.getProductDescription() %></div>
                        <div class="product-price">$<%= product.getProductPrice() %></div>
                    </div>

                    <div>
                        <form class="product-form" action="AddToCartServlet0" method="get">
                            <input type="hidden" name="id" value="<%= product.getProductId() %>">
                            <input type="hidden" name="name" value="<%= product.getProductName() %>">
                            <input type="hidden" name="price" value="<%= product.getProductPrice() %>">

                            <label class="quantity-label" for="qty_<%= product.getProductId() %>">Quantity</label>
                            <input class="quantity-input"
                                   type="number"
                                   id="qty_<%= product.getProductId() %>"
                                   name="quantity"
                                   value="1"
                                   min="1">

                            <button class="btn-edit" type="submit">Add to Cart</button>
                        </form>
                    </div>
                </div>
                <%
                    }
                %>
            </div>
        <%
            }
        %>

        <div class="btn-container">
            <a class="btn-new" href="ViewCart.jsp">View Cart</a>

            <form class="logout-form" action="Logout" method="post">
                <button class="btn-new" type="submit">Clear Session / Logout</button>
            </form>
        </div>
    </div>
</body>
</html>