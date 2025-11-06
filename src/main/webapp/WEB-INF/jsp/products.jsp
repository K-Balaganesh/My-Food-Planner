<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*" %>
<%@ page import="foodplanner.model.Product" %>
<jsp:include page="header.jsp" />

<%
    List<Product> products = (List<Product>) request.getAttribute("products");
    String error = request.getParameter("error");
    String success = request.getParameter("success");
    Map<Integer, Integer> productStockMap = (Map<Integer, Integer>) session.getAttribute("productStockMap");
    if (productStockMap == null) {
        productStockMap = new HashMap<>();
        if (products != null) for (Product p : products) productStockMap.put(p.getId(), p.getStock());
        session.setAttribute("productStockMap", productStockMap);
    }
    String selectedCategory = request.getParameter("category");
    String selectedPrice = request.getParameter("price");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Products - Food Planner</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
    <style>
        body { background: #f9fafb; font-family: 'Poppins', sans-serif; }
        .card { border-radius: 15px; transition: transform 0.3s ease, box-shadow 0.3s ease; }
        .card:hover { transform: translateY(-5px); box-shadow: 0 10px 25px rgba(0,0,0,0.15); }
        .product-img { height: 300px; width: 100%; object-fit: cover; border-radius: 15px 15px 0 0; }
        .btn-success { border-radius: 12px; font-weight: 600; }
        .form-select, .form-control { border-radius: 12px; }
    </style>
</head>
<body>
<div class="container mt-4">
    <% if(error != null) { %>
        <div class="alert alert-danger text-center mb-3 rounded-3"><%= error %></div>
    <% } else if(success != null) { %>
        <div class="alert alert-success text-center mb-3 rounded-3"><%= success %></div>
    <% } %>

    <h2 class="text-center mb-4 fw-bold">Available Products</h2>

    <!-- Filters -->
    <form method="get" class="row g-3 mb-4 justify-content-center">
        <div class="col-md-3">
            <select name="category" class="form-select">
                <option value="">-- All Categories --</option>
                <option value="Vegetarian" <%= "Vegetarian".equals(selectedCategory)?"selected":"" %>>Vegetarian</option>
                <option value="Non-Vegetarian" <%= "Non-Vegetarian".equals(selectedCategory)?"selected":"" %>>Non-Vegetarian</option>
                <option value="Beverages" <%= "Beverages".equals(selectedCategory)?"selected":"" %>>Beverages</option>
            </select>
        </div>
        <div class="col-md-3">
            <select name="price" class="form-select">
                <option value="">-- Max Price --</option>
                <option value="100" <%= "100".equals(selectedPrice)?"selected":"" %>>₹100</option>
                <option value="150" <%= "150".equals(selectedPrice)?"selected":"" %>>₹150</option>
                <option value="200" <%= "200".equals(selectedPrice)?"selected":"" %>>₹200</option>
                <option value="250" <%= "250".equals(selectedPrice)?"selected":"" %>>₹250</option>
                <option value="300" <%= "300".equals(selectedPrice)?"selected":"" %>>₹300</option>
            </select>
        </div>
        <div class="col-md-2">
            <button type="submit" class="btn btn-primary w-100">Filter</button>
        </div>
    </form>

    <div class="row">
        <% if(products != null && !products.isEmpty()) {
            for(Product p : products){
                if(selectedCategory != null && !selectedCategory.isEmpty() && !p.getCategory().equalsIgnoreCase(selectedCategory)) continue;
                if(selectedPrice != null && !selectedPrice.isEmpty() && p.getPrice() > Double.parseDouble(selectedPrice)) continue;
                int availableStock = productStockMap.getOrDefault(p.getId(), p.getStock());
        %>
        <!-- ✅ 3 products per row (col-md-4) -->
        <div class="col-md-4 mb-4">
            <div class="card shadow-sm h-100">
                <img src="<%=p.getImageUrl()%>" class="product-img" alt="<%=p.getName()%>">
                <div class="card-body d-flex flex-column">
                    <h5 class="card-title fw-bold"><%= p.getName() %></h5>
                    <p class="text-muted">Category: <%= p.getCategory() %></p>

                    <!-- Price, Stock, Quantity -->
                    <div class="d-flex justify-content-between align-items-center mb-3">
                        <span class="fw-bold text-success">₹ <%= p.getPrice() %></span>
                        <span class="text-secondary">Stock: <%= availableStock %></span>
                        <span>
                            <label class="form-label me-2 mb-0">Qty</label>
                            <input type="number" name="quantity" class="form-control d-inline-block" style="width:70px;" 
                                   value="1" min="1" max="<%= availableStock %>" required form="form-<%=p.getId()%>">
                        </span>
                    </div>

                    <form id="form-<%=p.getId()%>" action="<%=request.getContextPath()%>/add-to-plan" method="post" class="mt-auto">
                        <input type="hidden" name="productId" value="<%= p.getId() %>">

                        <label class="form-label">Select Day</label>
                        <select name="day" class="form-select mb-3" required>
                            <option value="">-- Select Day --</option>
                            <option>Sunday</option><option>Monday</option><option>Tuesday</option>
                            <option>Wednesday</option><option>Thursday</option><option>Friday</option><option>Saturday</option>
                        </select>

                        <button type="submit" class="btn btn-success w-100" <%= (availableStock <= 0 ? "disabled":"") %>>
                            <%= (availableStock <= 0 ? "Out of Stock" : "Add to Plan") %>
                        </button>
                    </form>
                </div>
            </div>
        </div>
        <% } } else { %>
        <div class="col-12">
            <div class="alert alert-warning text-center p-4 rounded shadow-sm">
                <h5>No products available right now.</h5>
            </div>
        </div>
        <% } %>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
