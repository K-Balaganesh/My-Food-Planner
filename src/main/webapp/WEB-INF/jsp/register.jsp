<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ include file="header.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <title>Register - Food Planner</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
    <style>
        body { background: #f0f2f5; font-family: 'Poppins', sans-serif; }
        .card { border-radius: 15px; box-shadow: 0 8px 20px rgba(0,0,0,0.1); }
        h3 { font-weight: 700; color: #333; }
        .btn-success { border-radius: 12px; font-weight: 600; }
        .form-control, .form-select { border-radius: 10px; }
        .validation-msg { font-size: 0.9em; margin-top: 5px; }
        .text-success { color: green; }
        .text-danger { color: red; }
    </style>
    <script>
        function checkAvailability(field) {
            let value = document.getElementsByName(field)[0].value;
            if(value.trim() === "") return;

            let xhr = new XMLHttpRequest();
            xhr.open("POST", "register", true);
            xhr.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");
            xhr.onreadystatechange = function() {
                if(xhr.readyState === 4 && xhr.status === 200) {
                    let response = xhr.responseText.trim();
                    let msgElement = document.getElementById(field + "Msg");
                    if(response === "exists") {
                        msgElement.innerHTML = field.charAt(0).toUpperCase() + field.slice(1) + " already registered!";
                        msgElement.className = "validation-msg text-danger";
                    } else if(response === "available") {
                        msgElement.innerHTML = field.charAt(0).toUpperCase() + field.slice(1) + " is available ✓";
                        msgElement.className = "validation-msg text-success";
                    }
                }
            };
            xhr.send("action=check&field=" + field + "&value=" + encodeURIComponent(value));
        }

        function validateField(field) {
            let value = document.getElementsByName(field)[0].value.trim();
            let msgElement = document.getElementById(field + "Msg");

            if(field === "name") {
                if(value.length < 4) {
                    msgElement.innerHTML = "Username must be at least 4 characters!";
                    msgElement.className = "validation-msg text-danger";
                } else {
                    msgElement.innerHTML = "Username looks good ✓";
                    msgElement.className = "validation-msg text-success";
                }
            }

            if(field === "email") {
                if(!value.includes("@gmail.com")) {
                    msgElement.innerHTML = "Email must be a valid Gmail!";
                    msgElement.className = "validation-msg text-danger";
                } else {
                    checkAvailability("email");
                }
            }

            if(field === "password") {
                if(value.length < 6) {
                    msgElement.innerHTML = "Password must be at least 6 characters!";
                    msgElement.className = "validation-msg text-danger";
                } else {
                    msgElement.innerHTML = "Password is strong ✓";
                    msgElement.className = "validation-msg text-success";
                }
            }

            if(field === "mobile") {
                if(!/^[0-9]{10}$/.test(value)) {
                    msgElement.innerHTML = "Mobile must be 10 digits!";
                    msgElement.className = "validation-msg text-danger";
                } else {
                    checkAvailability("mobile");
                }
            }
        }
    </script>
</head>
<body>
<div class="container mt-5">
    <div class="card col-md-6 offset-md-3 p-4">
        <h3 class="text-center mb-4">Create an Account</h3>

        <form action="register" method="post">
            <div class="mb-3">
                <label class="form-label fw-semibold">Full Name</label>
                <input type="text" name="name" class="form-control" required oninput="validateField('name')">
                <div id="nameMsg" class="validation-msg"></div>
            </div>

            <div class="mb-3">
                <label class="form-label fw-semibold">Age</label>
                <input type="number" name="age" class="form-control" required min="1">
            </div>

            <div class="mb-3">
                <label class="form-label fw-semibold">Gender</label>
                <select name="gender" class="form-select" required>
                    <option value="">-- Select --</option>
                    <option value="Male">Male</option>
                    <option value="Female">Female</option>
                    <option value="Other">Other</option>
                </select>
            </div>

            <div class="mb-3">
                <label class="form-label fw-semibold">Address</label>
                <input type="text" name="address" class="form-control">
            </div>

            <div class="mb-3">
                <label class="form-label fw-semibold">Email</label>
                <input type="email" name="email" class="form-control" required oninput="validateField('email')">
                <div id="emailMsg" class="validation-msg"></div>
            </div>

            <div class="mb-3">
                <label class="form-label fw-semibold">Mobile</label>
                <input type="text" name="mobile" class="form-control" required pattern="[0-9]{10}" oninput="validateField('mobile')">
                <div id="mobileMsg" class="validation-msg"></div>
            </div>

            <div class="mb-3">
                <label class="form-label fw-semibold">Password</label>
                <input type="password" name="password" class="form-control" required oninput="validateField('password')">
                <div id="passwordMsg" class="validation-msg"></div>
            </div>

            <button type="submit" class="btn btn-success w-100">Register</button>
            <p class="mt-3 text-center">Already have an account? <a href="login">Login</a></p>
        </form>

        <% if(request.getAttribute("error") != null){ %>
            <div class="alert alert-danger mt-3 rounded-3"><%= request.getAttribute("error") %></div>
        <% } %>

        <% if(request.getAttribute("success") != null){ %>
            <div class="alert alert-success mt-3 rounded-3"><%= request.getAttribute("success") %></div>
            <script>
                setTimeout(function(){ window.location.href = "login"; }, 2000);
            </script>
        <% } %>
    </div>
</div>
</body>
</html>
