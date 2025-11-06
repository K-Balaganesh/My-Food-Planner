<%@ page import="java.util.List, java.util.Map" %>
<%@ page import="foodplanner.model.PlanItem, foodplanner.model.Product" %>

<%
    List<PlanItem> items = (List<PlanItem>) request.getAttribute("items");
    Map<Integer, Product> productsMap = (Map<Integer, Product>) request.getAttribute("productsMap");
    double total = 0;
    String successMsg = (String) request.getAttribute("successMsg");
%>

<!DOCTYPE html>
<html>
<head>
    <title>My Plan - Food Planner</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
    <style>
        body { background: #f0f2f5; font-family: 'Poppins', sans-serif; }
        h2 { font-weight: 700; color: #333; }
        table { background: #fff; border-radius: 12px; overflow: hidden; box-shadow: 0 6px 18px rgba(0,0,0,0.1); }
        th { background: linear-gradient(90deg, #4b6cb7, #182848); color: #fff; }
        .btn-primary { border-radius: 12px; font-weight: 600; }
        .toast-container { position: fixed; top: 20px; right: 20px; z-index: 2000; }
    </style>
</head>
<body>
<div class="container mt-4">
    <h2 class="mb-4 text-center">My Ordered Items</h2>
    <table class="table table-striped mb-3">
        <thead>
        <tr>
            <th>Day</th>
            <th>Product</th>
            <th>Qty</th>
            <th>Price</th>
            <th>Subtotal</th>
        </tr>
        </thead>
        <tbody>
        <% if(items != null){
            for(PlanItem it : items){
                Product p = productsMap.get(it.getProductId());
                if(p != null){
                    double subtotal = p.getPrice() * it.getQuantity();
                    total += subtotal;
        %>
        <tr>
            <td><%= it.getDay() %></td>
            <td><%= p.getName() %></td>
            <td><%= it.getQuantity() %></td>
            <td>&#8377;<%= p.getPrice() %></td>
            <td>&#8377;<%= subtotal %></td>
        </tr>
        <% }}} %>
        </tbody>
    </table>

    <h4 class="text-end fw-bold">Total: &#8377;<%= total %></h4>
    <div class="text-end mt-3">
        <a href="<%=request.getContextPath()%>/day-planner" class="btn btn-primary">Back to Planner</a>
    </div>
</div>

<% if(successMsg != null){ %>
<div class="toast-container">
    <div id="successToast" class="toast align-items-center text-bg-success border-0" role="alert" aria-live="assertive" aria-atomic="true">
        <div class="d-flex">
            <div class="toast-body"> <%= successMsg %></div>
            <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast" aria-label="Close"></button>
        </div>
    </div>
</div>
<% } %>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
    window.onload = function(){
        var toastEl = document.getElementById('successToast');
        if(toastEl){
            var toast = new bootstrap.Toast(toastEl);
            toast.show();
        }
    }
</script>
</body>
</html>
