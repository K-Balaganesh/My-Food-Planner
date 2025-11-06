<%@ include file="header.jsp" %>
<%@ page import="javax.servlet.http.*,javax.servlet.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login - Food Planner</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
    <style>
        body { background: #f0f2f5; font-family: 'Poppins', sans-serif; }
        .card { border-radius: 15px; box-shadow: 0 8px 20px rgba(0,0,0,0.1); }
        h3 { font-weight: 700; color: #333; }
        .btn-primary { border-radius: 12px; font-weight: 600; }
    </style>
</head>
<body>
<div class="container mt-5">
    <div class="card col-md-6 offset-md-3 p-4" id="loginCard">
        <h3 class="text-center mb-4" id="loginHeading">Login</h3>
        <form method="post" id="loginForm">
            <div class="mb-3">
                <label for="emailInput" class="form-label fw-semibold">Email</label>
                <input type="email" name="email" id="emailInput" class="form-control" required>
            </div>
            <div class="mb-3">
                <label for="passwordInput" class="form-label fw-semibold">Password</label>
                <input type="password" name="password" id="passwordInput" class="form-control" required>
            </div>
            <div class="mb-3">
                <label for="roleSelect" class="form-label fw-semibold">Role</label>
                <select name="role" id="roleSelect" class="form-control" required>
                    <option value="user">User</option>
                    <option value="admin">Admin</option>
                </select>
            </div>
            <div class="mb-3 form-check">
                <input type="checkbox" class="form-check-input" id="rememberMe" name="rememberMe">
                <label class="form-check-label" for="rememberMe">Remember Me</label>
            </div>
            <button type="submit" class="btn btn-primary w-100" id="loginBtn">Login</button>
            <button type="reset" class="btn btn-secondary w-100 mt-2" id="resetBtn">Reset</button>
            <p class="mt-3 text-center" id="registerText">Do not have an account? 
                <a href="register.jsp" id="registerLink">Register</a>
            </p>
        </form>
        <p id="loginInfo" style="display:none;">Login info visible</p>
        <div id="errorMsg" class="alert alert-danger mt-3 rounded-3" style="display:none;"></div>
    </div>
</div>

<script>
    // Demo script to show element for selenium
    document.getElementById("emailInput").addEventListener("focus", function() {
        document.getElementById("loginInfo").style.display = "block";
    });
</script>
</body>
</html>
