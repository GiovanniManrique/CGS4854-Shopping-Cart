<%-- 
    Document   : error
    Created on : Mar 4, 2026, 11:15:51 PM
    
   Group:     Group 6 CGS4854
    Date:       3-15-26
    Assignment 2

    Authors:              FIU ID    
    Edward Shaffer        6451221
    Courtney Lake         5161306
    Giovanni Manrique     6527444  
    Kayla Rojas           6336638





Project 1
    


    Displays error messages for invalid input or database connection failures.
    Receives an errorMessage attribute from the request scope.




--%>


<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Error</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" type="text/css" href="stylesheet/style.css">
    <style>
        .error-banner {
            background: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
            border-radius: 8px;
            padding: 14px 20px;
            margin: 18px 0;
            font-weight: bold;
            font-size: 15px;
            text-align: center;
        }
        .error-detail {
            background: #fff3f3;
            border: 1px solid #f5c6cb;
            border-radius: 8px;
            padding: 14px 20px;
            margin: 14px 0;
            font-size: 14px;
            color: #555;
        }
        .btn-container {
            text-align: center;
            margin-top: 24px;
        }
        .btn-back {
            background: #2e6b3f;
            color: #fff;
            font-weight: bold;
            border-radius: 10px;
            padding: 12px 28px;
            font-size: 15px;
            text-decoration: none;
            display: inline-block;
        }
        .btn-back:hover { background: #1e5c35; }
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
            width: 60%;
            min-width: 320px;
            max-width: 900px;
            margin: 30px auto;
            background: #fff;
            padding: 22px 26px;
            border-radius: 12px;
            box-shadow: 0 6px 18px rgba(0,0,0,0.12);
        }
    </style>
</head>
<body>
<div class="content-wrapper">
    <div class="page-title">An Error Occurred</div>

    <div class="error-banner">
        &#9888; Something went wrong. Please review the details below.
    </div>

    <%
        String errorMsg = (String) request.getAttribute("errorMessage");
        if (errorMsg == null || errorMsg.isEmpty()) {
            errorMsg = "An unexpected error occurred. Please try again or contact support.";
        }
    %>

    <div class="error-detail">
        <strong>Details:</strong><br><br>
        <%= errorMsg %>
    </div>

    <div class="error-detail">
        <strong>Common causes:</strong><br><br>
        &bull; Database server is not running (check MySQL is started)<br>
        &bull; Incorrect database credentials in SurveyBean.java<br>
        &bull; Database or table <code>survey_data</code> does not exist<br>
        &bull; Duplicate email address already exists in the database<br>
        &bull; MySQL JDBC connector JAR not in project libraries
    </div>

    <div class="btn-container">
        <a class="btn-back" href="productlist.html">&#8592; Back to ProductList</a>
    </div>
</div>
</body>
</html>
