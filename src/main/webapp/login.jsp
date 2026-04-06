<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Customer Login</title>
    <link rel="stylesheet" type="text/css" href="stylesheet/style.css">
    <style>
        .content-wrapper {
            width: 60%;
            min-width: 320px;
            max-width: 700px;
            margin: 30px auto;
            background: #fff;
            padding: 22px 26px;
            border-radius: 12px;
            box-shadow: 0 6px 18px rgba(0,0,0,0.12);
        }

        .page-title {
            text-align: center;
            font-size: 26px;
            font-weight: bold;
            color: #3a3a3a;
            margin: 10px 0 18px 0;
            padding-bottom: 10px;
            border-bottom: 1px solid #e6e6e6;
        }

        .warning-message {
            background: #fff3cd;
            color: #856404;
            border: 1px solid #ffe69c;
            border-radius: 8px;
            padding: 12px 14px;
            margin-bottom: 16px;
            text-align: center;
            font-weight: bold;
        }

        .login-box {
            width: 70%;
            min-width: 280px;
            max-width: 420px;
            margin: 0 auto;
            background: #ffffff;
            padding: 18px 18px 20px 18px;
            border: 1px solid #d9dee3;
            border-radius: 10px;
        }

        .login-box label {
            display: block;
            font-weight: 600;
            margin: 12px 0 6px 0;
            line-height: 1.4;
        }

        .login-box input[type="email"],
        .login-box input[type="password"] {
            width: 100%;
            box-sizing: border-box;
            padding: 10px 12px;
            margin-top: 6px;
            border: 1px solid #cfd6dd;
            border-radius: 8px;
            font-size: 14px;
            background: #ffffff;
        }

        .btn-row {
            text-align: center;
            margin-top: 18px;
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
            margin-left: 10px;
        }

        .btn-new:hover {
            background: #495057;
        }
    </style>
</head>
<body>
    <div class="content-wrapper">
        <div class="page-title">Customer Login</div>

        <%
            String errorMessage = (String) request.getAttribute("errorMessage");
            String returnTo = (String) request.getAttribute("returnTo");
            if (returnTo == null || returnTo.trim().isEmpty()) {
                returnTo = request.getParameter("returnTo");
            }

            if (errorMessage != null) {
        %>
            <div class="warning-message"><%= errorMessage %></div>
        <%
            }
        %>

        <form action="Login" method="post">
            <input type="hidden" name="returnTo" value="<%= returnTo != null ? returnTo : "" %>">

            <div class="login-box">
                <fieldset>
                    <legend>Login Details</legend>

                    <label for="user_email">Email Address:</label>
                    <input type="email" id="user_email" name="user_email" placeholder="name@domain.com" required>

                    <label for="user_password">Password:</label>
                    <input type="password" id="user_password" name="user_password" placeholder="Enter password" required>
                </fieldset>

                <div class="btn-row">
                    <input type="submit" value="Login">
                    <a class="btn-new" href="productlist.html">Back to Start Page</a>
                </div>
            </div>
        </form>
    </div>
</body>
</html>