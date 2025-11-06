package foodplanner.servlet;

import foodplanner.dao.PlanDAO;
import foodplanner.dao.ProductDAO;
import foodplanner.model.PlanItem;
import foodplanner.model.Product;
import foodplanner.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.*;

@WebServlet("/view-plan")
public class ViewPlanServlet extends HttpServlet {
    private PlanDAO planDAO;
    private ProductDAO productDAO;

    @Override
    public void init() {
        planDAO = new PlanDAO();
        productDAO = new ProductDAO();
    }

    /**
     * Show the current weekly plan
     */
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        User user = (User) session.getAttribute("user");

        // Fetch all plan items for this user
        List<PlanItem> items = planDAO.getPlanItemsByUser(user.getId());

        // Map productId → Product
        Map<Integer, Product> productsMap = new HashMap<>();
        for (PlanItem item : items) {
            if (!productsMap.containsKey(item.getProductId())) {
                Product p = productDAO.findById(item.getProductId());
                if (p != null) {
                    productsMap.put(item.getProductId(), p);
                }
            }
        }

        // Pass data to JSP
        req.setAttribute("items", items);
        req.setAttribute("productsMap", productsMap);

        // If success message exists in session, show it once
        String successMsg = (String) session.getAttribute("successMsg");
        if (successMsg != null) {
            req.setAttribute("successMsg", successMsg);
            session.removeAttribute("successMsg");
        }

        req.getRequestDispatcher("/WEB-INF/jsp/viewplan.jsp").forward(req, resp);
    }

    /**
     * Handle checkout (Pay Amount button)
     */
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        User user = (User) session.getAttribute("user");

        // ✅ Example: here you can clear the plan or mark as paid in DB
        // planDAO.checkoutUserPlans(user.getId()); // implement if needed

        // Store success message in session
        session.setAttribute("successMsg", "Products ordered successfully!");

        // Redirect to GET /view-plan to display updated list
        resp.sendRedirect(req.getContextPath() + "/view-plan");
    }
}
