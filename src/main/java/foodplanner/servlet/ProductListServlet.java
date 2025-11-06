package foodplanner.servlet;

import foodplanner.dao.ProductDAO;
import foodplanner.model.Product;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

/**
 * Product List Servlet
 */
@WebServlet("/products")
public class ProductListServlet extends HttpServlet {
    private ProductDAO productDAO;

    @Override
    public void init() {
        productDAO = new ProductDAO();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            List<Product> products = productDAO.findAll(); // ✅ instance call
            req.setAttribute("products", products);
            req.getRequestDispatcher("/WEB-INF/jsp/products.jsp").forward(req, resp);
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/index.jsp?error=UnableToLoadProducts");
        }
    }
}
