package foodplanner.dao;

import foodplanner.config.DB;
import foodplanner.model.Plan;
import foodplanner.model.PlanItem;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PlanDAO {

    // ✅ Create a new plan for a user on a given day
    public Plan createPlan(int userId, String planDay) {
        String sql = "INSERT INTO plans (user_id, plan_day) VALUES (?, ?)";
        try (Connection conn = DB.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

            ps.setInt(1, userId);
            ps.setString(2, planDay);

            int rows = ps.executeUpdate();
            if (rows > 0) {
                ResultSet rs = ps.getGeneratedKeys();
                if (rs.next()) {
                    Plan plan = new Plan();
                    plan.setId(rs.getInt(1));
                    plan.setUserId(userId);
                    plan.setPlanDay(planDay);
                    return plan;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null; // Failed
    }

    // ✅ Find plan by user and day
    public Plan findByUserAndDay(int userId, String planDay) {
        String sql = "SELECT * FROM plans WHERE user_id = ? AND plan_day = ?";
        try (Connection conn = DB.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, userId);
            ps.setString(2, planDay);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Plan plan = new Plan();
                plan.setId(rs.getInt("id"));
                plan.setUserId(rs.getInt("user_id"));
                plan.setPlanDay(rs.getString("plan_day"));
                return plan;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null; // No plan found
    }

    // ✅ Add item to plan
    public boolean addItem(PlanItem item) {
        String sql = "INSERT INTO plan_items (plan_id, product_id, quantity, price) VALUES (?, ?, ?, ?)";
        try (Connection conn = DB.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, item.getPlanId());
            ps.setInt(2, item.getProductId());
            ps.setInt(3, item.getQuantity());
            ps.setDouble(4, item.getPrice());

            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // ✅ Get all items for a specific plan (with day info)
    public List<PlanItem> getPlanItems(int planId) {
        List<PlanItem> items = new ArrayList<>();
        String sql = "SELECT pi.*, p.plan_day FROM plan_items pi " +
                     "JOIN plans p ON pi.plan_id = p.id WHERE pi.plan_id = ?";
        try (Connection conn = DB.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, planId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                PlanItem item = new PlanItem();
                item.setId(rs.getInt("id"));
                item.setPlanId(rs.getInt("plan_id"));
                item.setProductId(rs.getInt("product_id"));
                item.setQuantity(rs.getInt("quantity"));
                item.setPrice(rs.getDouble("price"));
                item.setDay(rs.getString("plan_day")); // ✅ Add day
                items.add(item);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return items;
    }

    // ✅ Get all plan items by user (used in ViewPlanServlet)
    public List<PlanItem> getPlanItemsByUser(int userId) {
        List<PlanItem> items = new ArrayList<>();
        String sql = "SELECT pi.*, p.plan_day FROM plan_items pi " +
                     "JOIN plans p ON pi.plan_id = p.id " +
                     "WHERE p.user_id = ?";
        try (Connection conn = DB.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                PlanItem item = new PlanItem();
                item.setId(rs.getInt("id"));
                item.setPlanId(rs.getInt("plan_id"));
                item.setProductId(rs.getInt("product_id"));
                item.setQuantity(rs.getInt("quantity"));
                item.setPrice(rs.getDouble("price"));
                item.setDay(rs.getString("plan_day")); // ✅ include day
                items.add(item);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return items;
    }

    // ✅ Delete a plan and its items
    public boolean deletePlan(int planId) {
        try (Connection conn = DB.getConnection()) {
            // Delete items first
            String sqlItems = "DELETE FROM plan_items WHERE plan_id=?";
            try (PreparedStatement ps1 = conn.prepareStatement(sqlItems)) {
                ps1.setInt(1, planId);
                ps1.executeUpdate();
            }

            // Delete plan
            String sqlPlan = "DELETE FROM plans WHERE id=?";
            try (PreparedStatement ps2 = conn.prepareStatement(sqlPlan)) {
                ps2.setInt(1, planId);
                ps2.executeUpdate();
            }

            return true;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}
