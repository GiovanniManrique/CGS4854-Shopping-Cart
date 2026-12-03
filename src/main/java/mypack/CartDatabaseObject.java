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
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import jakarta.servlet.ServletException;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

public class CartDatabaseObject {

    private List<CartItemBean> products = new ArrayList<>();

    private static final String SERVER_URL = "jdbc:mysql://localhost:3306/";
    private static final String DB_NAME = "project_shopping";

    private static final String DB_TABLE_PRODUCTS = "products";
    private static final String DB_TABLE_ORDERS = "orders";
    private static final String DB_TABLE_ORDER_ITEMS = "order_items";
    private static final String DB_TABLE_USERS = "users";

    private static final String DB_USER = System.getenv().getOrDefault("DB_USER", "root");
    private static final String DB_PASS = System.getenv().getOrDefault("DB_PASS", "");

    public CartDatabaseObject() {}

    public Connection getConnection() throws SQLException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new SQLException("MySQL JDBC Driver not found.", e);
        }
        return DriverManager.getConnection(SERVER_URL, DB_USER, DB_PASS);
    }

    public boolean setupDatabase() throws ServletException, IOException {

        PrintWriter out = new PrintWriter(System.out, true);

        try (Connection conn = getConnection();
             Statement stmt = conn.createStatement()) {

            stmt.executeUpdate("CREATE DATABASE IF NOT EXISTS " + DB_NAME);
            out.println("setupDatabase: database created/verified.");

        } catch (Exception e) {
            System.err.println("setupDatabase - DB create error: " + e.getMessage());
            e.printStackTrace();
            return false;
        }

        String createTable1 = "CREATE TABLE IF NOT EXISTS " + DB_TABLE_PRODUCTS + " ("
                + "product_id INT UNIQUE, "
                + "product_name VARCHAR(100), "
                + "product_description VARCHAR(100), "
                + "product_price DECIMAL(10, 2), "
                + "product_image MEDIUMBLOB, "
                + "PRIMARY KEY (product_id));";

        try (Connection conn1 = DriverManager.getConnection(SERVER_URL + DB_NAME, DB_USER, DB_PASS);
             Statement stmt = conn1.createStatement()) {

            stmt.executeUpdate(createTable1);
            out.println("setupDatabase: table products created/verified.");

        } catch (Exception e) {
            System.err.println("setupDatabase - table products create error: " + e.getMessage());
            e.printStackTrace();
            return false;
        }

        String createTable2 = "CREATE TABLE IF NOT EXISTS " + DB_TABLE_ORDERS + " ("
                + "order_table_id INT NOT NULL AUTO_INCREMENT, "
                + "order_id VARCHAR(100) UNIQUE, "
                + "order_name VARCHAR(100), "
                + "order_email VARCHAR(100), "
                + "order_address VARCHAR(100), "
                + "order_tracking VARCHAR(100), "
                + "order_status VARCHAR(100), "
                + "PRIMARY KEY (order_table_id));";

        try (Connection conn1 = DriverManager.getConnection(SERVER_URL + DB_NAME, DB_USER, DB_PASS);
             Statement stmt = conn1.createStatement()) {

            stmt.executeUpdate(createTable2);
            out.println("setupDatabase: table orders created/verified.");

        } catch (Exception e) {
            System.err.println("setupDatabase - table orders create error: " + e.getMessage());
            e.printStackTrace();
            return false;
        }

        String createTable3 = "CREATE TABLE IF NOT EXISTS " + DB_TABLE_ORDER_ITEMS + " ("
                + "order_item_id INT NOT NULL AUTO_INCREMENT, "
                + "order_id VARCHAR(100), "
                + "product_id INT, "
                + "product_quantity INT, "
                + "product_price DECIMAL(10, 2), "
                + "FOREIGN KEY (order_id) REFERENCES orders(order_id), "
                + "FOREIGN KEY (product_id) REFERENCES products(product_id), "
                + "PRIMARY KEY (order_item_id));";

        try (Connection conn1 = DriverManager.getConnection(SERVER_URL + DB_NAME, DB_USER, DB_PASS);
             Statement stmt = conn1.createStatement()) {

            stmt.executeUpdate(createTable3);
            out.println("setupDatabase: table order_items created/verified.");

        } catch (Exception e) {
            System.err.println("setupDatabase - table order_items create error: " + e.getMessage());
            e.printStackTrace();
            return false;
        }

        String createTable4 = "CREATE TABLE IF NOT EXISTS " + DB_TABLE_USERS + " ("
                + "user_id INT NOT NULL AUTO_INCREMENT, "
                + "user_email VARCHAR(100) UNIQUE, "
                + "user_password VARCHAR(100), "
                + "PRIMARY KEY (user_id));";

        try (Connection conn1 = DriverManager.getConnection(SERVER_URL + DB_NAME, DB_USER, DB_PASS);
             Statement stmt = conn1.createStatement()) {

            stmt.executeUpdate(createTable4);
            out.println("setupDatabase: table users created/verified.");

        } catch (Exception e) {
            System.err.println("setupDatabase - table users create error: " + e.getMessage());
            e.printStackTrace();
            return false;
        }

        return true;
    }

    public int validateUser(String email, String password) {
        String sql = "SELECT user_id FROM " + DB_TABLE_USERS + " WHERE user_email = ? AND user_password = ?";

        try (Connection conn = DriverManager.getConnection(SERVER_URL + DB_NAME, DB_USER, DB_PASS);
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, email);
            ps.setString(2, password);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt("user_id");
                }
            }

        } catch (SQLException e) {
            System.err.println("validateUser - SQL error: " + e.getMessage());
            e.printStackTrace();
        }

        return -1;
    }

    public boolean saveOrder(CartItemBean order) throws ServletException, IOException {

        PrintWriter out = new PrintWriter(System.out, true);
        String order_status = "placed";

        String insertSQL1 = "INSERT INTO " + DB_TABLE_ORDERS
                + " (order_id, order_name, order_email, order_address, order_tracking, order_status) "
                + " VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection conn = DriverManager.getConnection(SERVER_URL + DB_NAME, DB_USER, DB_PASS);
             PreparedStatement ps = conn.prepareStatement(insertSQL1)) {

            ps.setString(1, order.order_id);
            ps.setString(2, order.order_name);
            ps.setString(3, order.order_email);
            ps.setString(4, order.order_address);
            ps.setString(5, order.order_tracking);
            ps.setString(6, order_status);

            int rows = ps.executeUpdate();
            out.println("saveOrder: rows inserted = " + rows);
            return rows > 0;

        } catch (Exception e) {
            System.err.println("saveOrder - insert error: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    public boolean saveItems(ShoppingCartBean cart, String order_id) throws ServletException, IOException {

        PrintWriter out = new PrintWriter(System.out, true);

        String insertSQL2 = "INSERT INTO " + DB_TABLE_ORDER_ITEMS
                + " (order_id, product_id, product_quantity, product_price) "
                + " VALUES (?, ?, ?, ?)";

        try (Connection conn = DriverManager.getConnection(SERVER_URL + DB_NAME, DB_USER, DB_PASS);
             PreparedStatement ps1 = conn.prepareStatement(insertSQL2)) {

            for (CartItemBean items : cart.getItems()) {
                ps1.setString(1, order_id);
                ps1.setInt(2, items.getProductId());
                ps1.setInt(3, items.getProductQuantity());
                ps1.setBigDecimal(4, items.getProductPrice());
                ps1.addBatch();
            }

            ps1.executeBatch();
            out.println("saveOrderItems: batch inserted");
            return true;

        } catch (Exception e) {
            System.err.println("saveOrderItems - insert error: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    public boolean retrieveOrder(String order_id) {

        PrintWriter out = new PrintWriter(System.out, true);
        String selectSQL = "SELECT * FROM " + DB_TABLE_ORDERS + " WHERE order_id = ?";

        CartItemBean pullOrder = null;

        try (Connection conn = DriverManager.getConnection(SERVER_URL + DB_NAME, DB_USER, DB_PASS);
             PreparedStatement ps = conn.prepareStatement(selectSQL)) {

            ps.setString(1, order_id);

            try (ResultSet rsorder = ps.executeQuery()) {
                if (rsorder.next()) {

                    pullOrder = new CartItemBean();
                    pullOrder.setOrderId(rsorder.getString("order_id"));
                    pullOrder.setOrderName(rsorder.getString("order_name"));
                    pullOrder.setOrderEmail(rsorder.getString("order_email"));
                    pullOrder.setOrderAddress(rsorder.getString("order_address"));
                    pullOrder.setOrderStatus(rsorder.getString("order_status"));
                    pullOrder.setOrderTracking(rsorder.getString("order_tracking"));

                    out.println("retrieveOrder: record found for " + order_id);
                    return true;
                } else {
                    out.println("retrieveOrder: no record found for " + order_id);
                    return false;
                }
            }
        } catch (SQLException e) {
            System.err.println("retrieveOrder - SQL error: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    public boolean retrieveOrderItems(String order_id) {

        PrintWriter out = new PrintWriter(System.out, true);
        String selectSQLitems = "SELECT * FROM " + DB_TABLE_ORDER_ITEMS + " WHERE order_id = ?";

        try (Connection conn = DriverManager.getConnection(SERVER_URL + DB_NAME, DB_USER, DB_PASS);
             PreparedStatement psitems = conn.prepareStatement(selectSQLitems)) {

            psitems.setString(1, order_id);

            try (ResultSet rsitems = psitems.executeQuery()) {
                if (rsitems.next()) {
                    int finalproduct_id = rsitems.getInt("product_id");
                    int finalproduct_quantity = rsitems.getInt("product_quantity");
                    BigDecimal finalproduct_price = rsitems.getBigDecimal("product_price");

                    out.println("retrieveOrderItems: record found for " + order_id);
                    return true;
                } else {
                    out.println("retrieveOrderItems: no record found for " + order_id);
                    return false;
                }
            }
        } catch (SQLException e) {
            System.err.println("retrieveOrderItems - SQL error: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
}