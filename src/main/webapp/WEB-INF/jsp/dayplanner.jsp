<%@ page import="java.util.*" %>
<%@ page import="foodplanner.model.PlanItem, foodplanner.model.Product" %>

<%
    Map<String, List<PlanItem>> dayItemsMap = (Map<String, List<PlanItem>>) request.getAttribute("dayItemsMap");
    Map<Integer, Product> productMap = (Map<Integer, Product>) request.getAttribute("productMap");
    String[] days = {"Sunday","Monday","Tuesday","Wednesday","Thursday","Friday","Saturday"};
    double weeklyTotal = 0.0;
    String successMsg = (String) request.getAttribute("successMsg");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Weekly Planner - Food Planner</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
    <style>
        body { background: #f0f2f5; font-family: 'Poppins', sans-serif; }
        h2 { font-weight: 700; color: #333; }
        .card { border-radius: 15px; transition: transform 0.3s ease, box-shadow 0.3s ease; }
        .card:hover { transform: translateY(-5px); box-shadow: 0 10px 20px rgba(0,0,0,0.15); }
        .card-header { font-size: 1.2rem; font-weight: 600; }
        .list-group-item { font-size: 0.95rem; }
        .total-card { font-weight: 700; font-size: 1.3rem; }
        .btn-lg { border-radius: 12px; padding: 0.7rem 1.5rem; font-weight: 600; }
    </style>
</head>
<body>
<jsp:include page="header.jsp" />

<div class="container mt-5">
    <% if (successMsg != null) { %>
        <div class="alert alert-success text-center mb-4 rounded-3 shadow-sm"><%= successMsg %></div>
    <% } %>

    <h2 class="text-center mb-5">My Weekly Planner</h2>
    <div class="row row-cols-1 row-cols-md-2 row-cols-lg-3 g-4">
        <% for(String day : days){ 
            List<PlanItem> items = dayItemsMap != null ? dayItemsMap.get(day) : null;
            double dayTotal = 0.0;
        %>
        <div class="col">
            <div class="card shadow-sm">
                <div class="card-header bg-gradient text-white d-flex justify-content-between align-items-center">
                    <span><%=day%></span>
                    <span class="badge bg-warning text-dark"><%= (items!=null ? items.size() : 0) %> item(s)</span>
                </div>
                <ul class="list-group list-group-flush">
                    <% if(items != null && !items.isEmpty()){
                        for(PlanItem item : items){
                            Product p = productMap.get(item.getProductId());
                            double itemTotal = item.getPrice() * item.getQuantity();
                            dayTotal += itemTotal;
                    %>
                    <li class="list-group-item d-flex justify-content-between align-items-center">
                        <%= p.getName() %> (x<%= item.getQuantity() %>)
                        <span>&#x20B9;<%= itemTotal %></span>
                    </li>
                    <% } %>
                    <li class="list-group-item list-group-item-success text-center fw-bold">
                        Total for <%=day%>: &#x20B9;<%= dayTotal %>
                    </li>
                    <% } else { %>
                    <li class="list-group-item text-center text-muted fst-italic">No items selected</li>
                    <% } %>
                </ul>
            </div>
        </div>
        <% weeklyTotal += dayTotal; } %>
    </div>

    <div class="card mt-5 shadow-sm text-center total-card py-3 bg-gradient text-white">
        Total Amount for the Week: &#x20B9;<%= weeklyTotal %>
    </div>

    <div class="text-center mt-4 d-flex flex-wrap justify-content-center gap-3">
        <a href="<%=request.getContextPath()%>/products" class="btn btn-success btn-lg">Select Products</a>
        <form action="<%=request.getContextPath()%>/view-plan" method="post">
            <button type="submit" class="btn btn-primary btn-lg">Pay Amount</button>
        </form>
        <form action="<%=request.getContextPath()%>/day-planner" method="post">
            <input type="hidden" name="action" value="newPlanner">
            <button type="submit" class="btn btn-danger btn-lg">Create New Planner</button>
        </form>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
