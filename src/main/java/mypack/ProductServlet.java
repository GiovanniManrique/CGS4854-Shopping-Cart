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

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.Base64;
import java.util.List;

@WebServlet(name = "ProductServlet", urlPatterns = {"/ProductServlet"})
public class ProductServlet extends HttpServlet {

    private static final String DB_URL = "jdbc:mysql://localhost:3306/project_shopping";
    private static final String DB_USER = "root";
    private static final String DB_PASS = "mysql";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        loadProducts(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        loadProducts(request, response);
    }

    private void loadProducts(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<CartItemBean> productList = new ArrayList<>();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection con = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
                 Statement stmt = con.createStatement();
                 ResultSet rs = stmt.executeQuery("SELECT * FROM products")) {

                while (rs.next()) {
                    CartItemBean p = new CartItemBean();
                    p.setProductId(rs.getInt("product_id"));
                    p.setProductName(rs.getString("product_name"));
                    p.setProductDescription(rs.getString("product_description"));
                    p.setProductPrice(rs.getBigDecimal("product_price"));

                    byte[] imageBytes = rs.getBytes("product_image");
                    if (imageBytes != null && imageBytes.length > 0) {
                        String base64Image = Base64.getEncoder().encodeToString(imageBytes);
                        p.setBase64Image(base64Image);
                    } else {
                        p.setBase64Image("");
                    }

                    productList.add(p);
                }
            }

            HttpSession session = request.getSession();
            session.setAttribute("productList", productList);

            response.sendRedirect("productList.jsp");

        } catch (ClassNotFoundException e) {
            request.setAttribute("errorMessage", "MySQL JDBC Driver not found.");
            request.getRequestDispatcher("error.jsp").forward(request, response);
        } catch (SQLException e) {
            request.setAttribute("errorMessage", "Database error while loading products: " + e.getMessage());
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }
}