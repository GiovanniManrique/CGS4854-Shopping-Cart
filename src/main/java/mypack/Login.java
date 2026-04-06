package mypack;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet(name = "Login", urlPatterns = {"/Login"})
public class Login extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String returnTo = request.getParameter("returnTo");
        if (returnTo != null && !returnTo.trim().isEmpty()) {
            request.setAttribute("returnTo", returnTo);
        }

        request.getRequestDispatcher("login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String userEmail = request.getParameter("user_email");
        String userPassword = request.getParameter("user_password");
        String returnTo = request.getParameter("returnTo");

        if (userEmail == null || userEmail.trim().isEmpty()
                || userPassword == null || userPassword.trim().isEmpty()) {
            request.setAttribute("errorMessage", "Email and password are required.");
            request.setAttribute("returnTo", returnTo);
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        CartDatabaseObject db = new CartDatabaseObject();
        int userId = db.validateUser(userEmail, userPassword);

        if (userId > 0) {
            HttpSession session = request.getSession(true);
            session.setAttribute("loggedInUserId", userId);
            session.setAttribute("loggedInUserEmail", userEmail);
            session.setAttribute("isLoggedIn", true);

            if (returnTo != null && !returnTo.trim().isEmpty()) {
                response.sendRedirect(returnTo);
            } else {
                response.sendRedirect("productlist.html");
            }
        } else {
            request.setAttribute("errorMessage", "Invalid email or password.");
            request.setAttribute("returnTo", returnTo);
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }

    @Override
    public String getServletInfo() {
        return "Login servlet validates a user against the users table";
    }
}