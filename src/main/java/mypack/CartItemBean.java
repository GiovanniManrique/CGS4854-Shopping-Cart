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

import java.io.Serializable;
import java.math.BigDecimal;
import jakarta.validation.constraints.Digits;

public class CartItemBean implements Serializable {

    int product_id;
    private String product_name;
    private String product_description;

    @Digits(integer = 10, fraction = 2)
    BigDecimal product_price;

    int product_quantity;
    private String product_image;

    String order_name;
    String order_email;
    String order_address;

    String order_id;
    String order_status;
    String order_tracking;
    private double order_total;

    private String cartitems;
    private int quantity;
    private String base64Image;

    private int userId;

    // fixed database name if referenced later
    private static final String SERVER_URL = "jdbc:mysql://localhost:3306/";
    private static final String DB_NAME = "project_shopping";
    private static final String DB_USER = "root";
    private static final String DB_PASS = "mysql";

    public CartItemBean() {}

    public int getProductId() { return product_id; }
    public String getProductName() { return product_name; }
    public String getProductDescription() { return product_description; }
    public BigDecimal getProductPrice() { return product_price; }
    public int getProductQuantity() { return product_quantity; }
    public String getProductImage() { return product_image; }

    public String getOrderName() { return order_name; }
    public String getOrderEmail() { return order_email; }
    public String getOrderAddress() { return order_address; }

    public String getOrderId() { return order_id; }
    public String getOrderStatus() { return order_status; }
    public String getOrderTracking() { return order_tracking; }
    public double getOrderTotal() { return order_total; }

    public String getCartItems() { return cartitems; }
    public int getQuantity() { return quantity; }
    public String getBase64Image() { return base64Image; }

    public int getUserId() { return userId; }

    public void setProductId(int product_id) { this.product_id = product_id; }
    public void setProductName(String product_name) { this.product_name = product_name; }
    public void setProductDescription(String product_description) { this.product_description = product_description; }
    public void setProductPrice(BigDecimal product_price) { this.product_price = product_price; }
    public void setProductQuantity(int product_quantity) { this.product_quantity = product_quantity; }
    public void setProductImage(String product_image) { this.product_image = product_image; }

    public void setOrderName(String order_name) { this.order_name = order_name; }
    public void setOrderEmail(String order_email) { this.order_email = order_email; }
    public void setOrderAddress(String order_address) { this.order_address = order_address; }

    public void setOrderId(String order_id) { this.order_id = order_id; }
    public void setOrderStatus(String order_status) { this.order_status = order_status; }
    public void setOrderTracking(String order_tracking) { this.order_tracking = order_tracking; }

    public void setCartItems(String cartitems) { this.cartitems = cartitems; }
    public void setQuantity(int quantity) { this.quantity = quantity; }
    public void setBase64Image(String base64Image) { this.base64Image = base64Image; }
    public void setUserId(int userId) { this.userId = userId; }
    public void setOrderTotal(double order_total) { this.order_total = order_total; }
}