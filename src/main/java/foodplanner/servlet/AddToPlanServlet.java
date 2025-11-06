package foodplanner.servlet;

import foodplanner.dao.PlanDAO;
import foodplanner.dao.ProductDAO;
import foodplanner.model.Plan;
import foodplanner.model.PlanItem;
import foodplanner.model.Product;
import foodplanner.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/add-to-plan")
public class AddToPlanServlet extends HttpServlet {
    private PlanDAO planDAO;
    private ProductDAO productDAO;

    @Override
    public void init() throws ServletException {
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

        User user = (User) session.getAttribute("user");

        try {
            int productId = Integer.parseInt(req.getParameter("productId"));
            String day = req.getParameter("day");
            int quantity = Integer.parseInt(req.getParameter("quantity"));
            if (quantity < 1) quantity = 1;

            if (day == null || day.isEmpty()) {
                resp.sendRedirect(req.getContextPath() + "/products?error=SelectDay");
                return;
            }

            // Initialize session-based stock map
            Map<Integer, Integer> productStockMap = (Map<Integer, Integer>) session.getAttribute("productStockMap");
            if (productStockMap == null) productStockMap = new HashMap<>();

            Product product = productDAO.findById(productId);
            if (product == null) {
                resp.sendRedirect(req.getContextPath() + "/products?error=ProductNotFound");
                return;
            }

            // Initialize stock if first time
            productStockMap.putIfAbsent(productId, product.getStock());

            int availableStock = productStockMap.get(productId);
            if (quantity > availableStock) {
                resp.sendRedirect(req.getContextPath() + "/products?error=StockUnavailable");
                return;
            }

            // Get or create plan
            Plan plan = planDAO.findByUserAndDay(user.getId(), day);
            if (plan == null) {
                plan = planDAO.createPlan(user.getId(), day);
                if (plan == null) {
                    resp.sendRedirect(req.getContextPath() + "/products?error=PlanCreationFailed");
                    return;
                }
            }

            // Add item to plan
            PlanItem item = new PlanItem();
            item.setPlanId(plan.getId());
            item.setProductId(productId);
            item.setQuantity(quantity);
            item.setPrice(product.getPrice());
            item.setDay(day);

            if (!planDAO.addItem(item)) {
                resp.sendRedirect(req.getContextPath() + "/products?error=AddItemFailed");
                return;
            }

            // Deduct stock in session
            productStockMap.put(productId, availableStock - quantity);
            session.setAttribute("productStockMap", productStockMap);

            // Update dayItemsMap for UI display
            Map<String, List<PlanItem>> dayItemsMap = (Map<String, List<PlanItem>>) session.getAttribute("dayItemsMap");
            Map<Integer, Product> productMap = (Map<Integer, Product>) session.getAttribute("productMap");
            if (dayItemsMap == null) dayItemsMap = new HashMap<>();
            if (productMap == null) productMap = new HashMap<>();

            List<PlanItem> items = planDAO.getPlanItems(plan.getId());
            dayItemsMap.put(day, items);
            productMap.putIfAbsent(productId, product);

            session.setAttribute("dayItemsMap", dayItemsMap);
            session.setAttribute("productMap", productMap);

            // Redirect with success
            resp.sendRedirect(req.getContextPath() + "/day-planner?success=ProductAdded");

        } catch (NumberFormatException e) {
            resp.sendRedirect(req.getContextPath() + "/products?error=InvalidInput");
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/products?error=ServerError");
        }
    }
}
