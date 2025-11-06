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
import java.util.*;

/**
 * Day Planner Servlet
 */
@WebServlet("/day-planner")
public class DayPlannerServlet extends HttpServlet {
    private PlanDAO planDAO;
    private ProductDAO productDAO;

    @Override
    public void init() {
        planDAO = new PlanDAO();
        productDAO = new ProductDAO();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        User user = (User) session.getAttribute("user");

        Map<String, List<PlanItem>> dayItemsMap = (Map<String, List<PlanItem>>) session.getAttribute("dayItemsMap");
        Map<Integer, Product> productMap = (Map<Integer, Product>) session.getAttribute("productMap");

        String[] days = {"Sunday", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday"};

        // Load from DB if session does not have data
        if (dayItemsMap == null || productMap == null) {
            dayItemsMap = new HashMap<>();
            productMap = new HashMap<>();

            for (String day : days) {
                Plan plan = planDAO.findByUserAndDay(user.getId(), day);
                if (plan != null) {
                    List<PlanItem> items = planDAO.getPlanItems(plan.getId());
                    dayItemsMap.put(day, items);
                    for (PlanItem item : items) {
                        productMap.putIfAbsent(item.getProductId(), productDAO.findById(item.getProductId()));
                    }
                }
            }
            session.setAttribute("dayItemsMap", dayItemsMap);
            session.setAttribute("productMap", productMap);
        }

        String successMsg = req.getParameter("success");
        if ("ProductAdded".equals(successMsg)) {
            req.setAttribute("successMsg", "✅ Product added to your plan successfully!");
        }

        req.setAttribute("dayItemsMap", dayItemsMap);
        req.setAttribute("productMap", productMap);
        req.getRequestDispatcher("/WEB-INF/jsp/dayplanner.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        User user = (User) session.getAttribute("user");
        String action = req.getParameter("action");

        if ("newPlanner".equals(action)) {
            // Clear old planner from session
            session.removeAttribute("dayItemsMap");
            session.removeAttribute("productMap");

            // Delete old plans from DB
            String[] days = {"Sunday","Monday","Tuesday","Wednesday","Thursday","Friday","Saturday"};
            for (String day : days) {
                Plan plan = planDAO.findByUserAndDay(user.getId(), day);
                if (plan != null) {
                    planDAO.deletePlan(plan.getId());
                }
            }

            resp.sendRedirect(req.getContextPath() + "/day-planner");
        }
    }
}
