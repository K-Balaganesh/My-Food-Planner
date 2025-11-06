package foodplanner.servlet;

import foodplanner.dao.PlanDAO;
import foodplanner.dao.ProductDAO;
import foodplanner.model.Plan;
import foodplanner.model.PlanItem;
import foodplanner.model.Product;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

/**
 * Checkout Servlet
 */
@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {
    private PlanDAO planDAO;
    private ProductDAO productDAO;

    @Override
    public void init() {
        planDAO = new PlanDAO();
        productDAO = new ProductDAO();
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        String[] days = {"Sunday","Monday","Tuesday","Wednesday","Thursday","Friday","Saturday"};

        for (String day : days) {
            Object planObj = session.getAttribute(day + "_plan");
            if (planObj != null) {
                int planId = ((Plan) planObj).getId();
                List<PlanItem> items = planDAO.getPlanItems(planId);

                for (PlanItem item : items) {
                    Product product = productDAO.findById(item.getProductId());
                    if (product != null) {
                        int newStock = product.getStock() - item.getQuantity();
                        if (newStock < 0) newStock = 0;
                        productDAO.updateStock(product.getId(), newStock);
                    }
                }
            }
        }

        // ✅ Clear all plans from session
        for (String day : days) {
            session.removeAttribute(day + "_plan");
        }

        resp.sendRedirect(req.getContextPath() + "/index.jsp");
    }
}
