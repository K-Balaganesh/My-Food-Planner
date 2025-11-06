<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard - Stock Status</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
    <style>
        body { background: #f8f9fa; font-family: 'Poppins', sans-serif; }
        h2 { font-weight: 700; color: #333; margin-bottom: 20px; }
        table { border-radius: 10px; overflow: hidden; }
        .table thead { background-color: #0d6efd; color: white; }
        /* Full red cell for low stock */
        .low-stock { 
            background-color: #dc3545 !important;  /* Bootstrap red */
            color: white !important; 
            font-weight: 600;
            text-align: center;
        }
    </style>
</head>
<body>
<div class="container mt-5">
    <h2 class="text-center">📦 Current Stock Status</h2>
    <div class="card shadow-lg p-4">
        <table class="table table-bordered table-hover">
            <thead>
                <tr>
                    <th>Product ID</th>
                    <th>Name</th>
                    <th>Category</th>
                    <th>Price (₹)</th>
                    <th>Stock</th>
                </tr>
            </thead>
            <tbody>
            <%
                Connection conn = null;
                Statement stmt = null;
                ResultSet rs = null;
                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/custom_food_planner", "root", "bala2616"); 
                    stmt = conn.createStatement();
                    String query = "SELECT id, name, category, price, stock FROM products ORDER BY name";
                    rs = stmt.executeQuery(query);

                    while (rs.next()) {
                        int id = rs.getInt("id");
                        String name = rs.getString("name");
                        String category = rs.getString("category");
                        double price = rs.getDouble("price");
                        int stock = rs.getInt("stock");
            %>
                        <tr>
                            <td><%= id %></td>
                            <td><%= name %></td>
                            <td><%= category %></td>
                            <td><%= price %></td>
                            <td class="<%= (stock <= 15) ? "low-stock" : "" %>"><%= stock %></td>
                        </tr>
            <%
                    }
                } catch (Exception e) {
                    out.println("<tr><td colspan='5' class='text-danger text-center'>Error: " + e.getMessage() + "</td></tr>");
                } finally {
                    if (rs != null) try { rs.close(); } catch (SQLException ignore) {}
                    if (stmt != null) try { stmt.close(); } catch (SQLException ignore) {}
                    if (conn != null) try { conn.close(); } catch (SQLException ignore) {}
                }
            %>
            </tbody>
        </table>
    </div>
</div>
</body>
</html>
