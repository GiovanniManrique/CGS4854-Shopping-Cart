# CGS 4854 Shopping Cart

A Java web store built for FIU's CGS 4854 course. Shoppers browse products, add them to a cart, update quantities, sign in, check out, and see an order confirmation. Orders and order items are saved to MySQL.

| Part | Files |
| --- | --- |
| Servlets | `ProductServlet`, `AddToCartServlet0`, `UpdateCartServlet`, `CheckoutServlet`, `Login`, `Logout` |
| Pages (JSP) | `login.jsp`, `ViewCart.jsp`, `CheckoutForm.jsp`, `CheckOut.jsp`, `OrderConfirmation.jsp`, `error.jsp` |
| Data | `CartDatabaseObject` creates the `project_shopping` database and its products, orders, order_items and users tables on first run, then reads and writes them with prepared statements |
| Session beans | `ShoppingCartBean`, `CartItemBean` |

## Stack

Java, Jakarta EE servlets and JSP, Maven (WAR packaging), MySQL through `mysql-connector-j`.

## Run it

1. Start a local MySQL server on port 3306. Set the `DB_USER` and `DB_PASS` environment variables to its login (the user defaults to `root`).
2. Open the folder in NetBeans (or any IDE with Maven support) and run it on a Jakarta EE server such as GlassFish or Payara.
3. Open the deployed app's product page in a browser.
