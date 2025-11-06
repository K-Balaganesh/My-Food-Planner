<%@ page session="false" %>
<%@ page import="javax.servlet.http.HttpSession" %>
<%@ page import="foodplanner.model.User" %>

<%
    HttpSession session = request.getSession(false);
    User loggedUser = (session != null) ? (User) session.getAttribute("user") : null;
    String userName = (loggedUser != null) ? loggedUser.getName() : null;
%>

<!-- Google Font -->
<link href="https://fonts.googleapis.com/css2?family=Pacifico&display=swap" rel="stylesheet">

<!-- ✅ Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark" 
     style="background: linear-gradient(90deg, #4b6cb7, #182848); font-family: 'Poppins', sans-serif;">
    <div class="container">
        <!-- Brand -->
        <a class="navbar-brand fw-bold fs-3 text-white" href="<%=request.getContextPath()%>/index.jsp"
           style="font-family: 'Pacifico', cursive; letter-spacing: 1px; transition: 0.3s;">
            My Food Planner
        </a>

        <!-- Mobile toggle -->
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav" 
                aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>

        <!-- Navbar links -->
        <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
            <ul class="navbar-nav ms-auto" style="gap: 1rem;">

                <% if (userName == null) { %>
                    <!-- Not logged in -->
                    <li class="nav-item">
                        <a class="nav-link fw-semibold text-white" href="<%=request.getContextPath()%>/login">Login</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link fw-semibold text-white" href="<%=request.getContextPath()%>/register">Register</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link fw-semibold text-white" href="<%=request.getContextPath()%>/about.jsp">About</a>
                    </li>
                <% } else { %>
                    <!-- Logged in -->
                    <li class="nav-item">
                        <a class="nav-link fw-semibold text-white" href="<%=request.getContextPath()%>/products">Products</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link fw-semibold text-white" href="<%=request.getContextPath()%>/day-planner">Planner</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link fw-semibold text-white" href="<%=request.getContextPath()%>/view-plan">My Plan</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link fw-semibold text-white" href="<%=request.getContextPath()%>/feedback">Feedback</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link fw-semibold text-white" href="<%=request.getContextPath()%>/about.jsp">About</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link fw-bold text-danger" href="<%=request.getContextPath()%>/logout">
                            Logout (<%= userName %>)
                        </a>
                    </li>
                <% } %>
            </ul>
        </div>
    </div>
</nav>
