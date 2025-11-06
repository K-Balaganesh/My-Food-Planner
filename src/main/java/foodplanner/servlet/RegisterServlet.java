package foodplanner.servlet;

import foodplanner.dao.UserDAO;
import foodplanner.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        // ---------- AJAX Validation ----------
        if ("check".equals(action)) {
            String field = request.getParameter("field");
            String value = request.getParameter("value");
            boolean exists = false;

            try {
                if ("email".equals(field)) {
                    exists = UserDAO.isEmailExists(value);
                } else if ("mobile".equals(field)) {
                    exists = UserDAO.isMobileExists(value);
                }

                response.setContentType("text/plain");
                response.getWriter().write(exists ? "exists" : "available");

            } catch (Exception e) {
                e.printStackTrace();
                response.setContentType("text/plain");
                response.getWriter().write("error");
            }
            return; // stop normal flow for AJAX
        }

        // ---------- Final Registration ----------
        try {
            String name = request.getParameter("name");
            int age = Integer.parseInt(request.getParameter("age"));
            String gender = request.getParameter("gender");
            String address = request.getParameter("address");
            String email = request.getParameter("email");
            String mobile = request.getParameter("mobile");
            String password = request.getParameter("password");

            // Check if email or mobile already exists
            if (UserDAO.isEmailExists(email)) {
                request.setAttribute("error", "Email already registered!");
                request.getRequestDispatcher("/WEB-INF/jsp/register.jsp").forward(request, response);
                return;
            }
            if (UserDAO.isMobileExists(mobile)) {
                request.setAttribute("error", "Mobile number already registered!");
                request.getRequestDispatcher("/WEB-INF/jsp/register.jsp").forward(request, response);
                return;
            }

            // Create user object
            User user = new User(name, age, gender, address, mobile, email, password);

            // Insert into database using UserDAO
            boolean success = UserDAO.registerUser(user);

            if (success) {
                request.setAttribute("success", "Registration successful!");
            } else {
                request.setAttribute("error", "Something went wrong! Please try again.");
            }

            request.getRequestDispatcher("/WEB-INF/jsp/register.jsp").forward(request, response);

        } catch (NumberFormatException nfe) {
            request.setAttribute("error", "Invalid age entered!");
            request.getRequestDispatcher("/WEB-INF/jsp/register.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Unexpected error occurred!");
            request.getRequestDispatcher("/WEB-INF/jsp/register.jsp").forward(request, response);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Simply forward to registration page
        request.getRequestDispatcher("/WEB-INF/jsp/register.jsp").forward(request, response);
    }
}
