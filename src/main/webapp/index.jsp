<%@ page contentType="text/html;charset=UTF-8" %>
<%@ include file="WEB-INF/jsp/header.jsp" %>

<!DOCTYPE html>
<html>
<head>
    <title>Custom Food Planner - Home</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
    <style>
        body {
            background: linear-gradient(to right, #f0f2f5, #d9e2f3);
            font-family: 'Poppins', sans-serif;
        }

        /* Carousel styles */
        .carousel-inner img {
            width: 90%;
            height: 400px; 
            object-fit: cover;
            border-radius: 15px;
            margin: 0 auto;
        }
        .carousel-caption {
            background: rgba(0,0,0,0.5);
            padding: 0.5rem 1rem;
            border-radius: 10px;
        }
        .carousel-caption h5 {
            font-size: 1.5rem;
            font-weight: 700;
            color: #fff;
        }
        .carousel-caption p {
            font-size: 1rem;
            color: #f0f0f0;
        }

        /* Jumbotron styles */
        .jumbotron {
            background: #ffffffcc;
            padding: 2rem 2rem;
            border-radius: 15px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.1);
            margin-top: 2rem;
            text-align: center;
        }
        h1.display-5 {
            font-weight: 700;
            color: #2c3e50;
            font-family: 'Georgia', serif;
            font-size: 3rem;
        }
        p.lead {
            font-size: 1.3rem;
            color: #555;
            font-family: 'Verdana', sans-serif;
        }
        .btn-primary, .btn-success, .btn-warning {
            border-radius: 12px;
            padding: 0.75rem 2rem;
            font-weight: 600;
            font-size: 1.1rem;
            margin: 0.5rem;
        }
        hr {
            border-top: 2px solid #007bff;
            width: 50%;
            margin: 1.5rem auto;
        }

        /* Info Sections */
        .info-section {
            margin-top: 40px;
            padding: 30px;
            background: #fff;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }
        .info-title {
            font-family: 'Georgia', serif;
            font-size: 2rem;
            font-weight: bold;
            color: #2c3e50;
        }
        .info-text {
            font-size: 1rem;
            line-height: 1.6;
            color: #34495e;
        }
        .highlight {
            color: #e74c3c;
            font-weight: bold;
        }
        .info-text ul {
            list-style: none;
            padding: 0;
            line-height: 2;
        }
        .info-text ul li::before {
            content: "✔️ ";
            margin-right: 8px;
        }

        /* Form Section */
        .form-section {
            margin-top: 40px;
            padding: 30px;
            background: #f8f9fa;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }
    </style>
</head>
<body>

<div class="container mt-4">

    <!-- Carousel / Slideshow -->
    <div id="foodCarousel" class="carousel slide mb-4" data-bs-ride="carousel">
        <div class="carousel-inner">
            <div class="carousel-item active">
                <img src="<%=request.getContextPath()%>/images/slider3.jpg" class="d-block w-100" alt="Slide 1">
                <div class="carousel-caption d-none d-md-block">
                    <h5>Fresh and Healthy Meals</h5>
                    <p>Plan your weekly meals with ease and stay fit!</p>
                </div>
            </div>
            <div class="carousel-item">
                <img src="<%=request.getContextPath()%>/images/slider2.jpg" class="d-block w-100" alt="Slide 2">
                <div class="carousel-caption d-none d-md-block">
                    <h5>Organize Your Grocery List</h5>
                    <p>Track your products and never run out of essentials.</p>
                </div>
            </div>
            <div class="carousel-item">
                <img src="<%=request.getContextPath()%>/images/slider1.jpg" class="d-block w-100" alt="Slide 3">
                <div class="carousel-caption d-none d-md-block">
                    <h5>Delicious Recipes</h5>
                    <p>Explore meals that are easy to cook and healthy.</p>
                </div>
            </div>
            <div class="carousel-item">
                <img src="<%=request.getContextPath()%>/images/slider4.jpg" class="d-block w-100" alt="Slide 4">
                <div class="carousel-caption d-none d-md-block">
                    <h5>Plan Your Week</h5>
                    <p>Create personalized meal plans and stick to your goals.</p>
                </div>
            </div>
        </div>
        <button class="carousel-control-prev" type="button" data-bs-target="#foodCarousel" data-bs-slide="prev">
            <span class="carousel-control-prev-icon" aria-hidden="true"></span>
            <span class="visually-hidden">Previous</span>
        </button>
        <button class="carousel-control-next" type="button" data-bs-target="#foodCarousel" data-bs-slide="next">
            <span class="carousel-control-next-icon" aria-hidden="true"></span>
            <span class="visually-hidden">Next</span>
        </button>
    </div>

    <!-- Welcome Jumbotron -->
    <div class="jumbotron">
        <h1 class="display-5">Welcome to My Food Court</h1>
        <p class="lead">Plan your meals for the week, track your groceries, and stay healthy!</p>
        <hr class="my-4">
        <a class="btn btn-primary btn-lg" href="products" role="button">Browse Products</a>
        <a class="btn btn-success btn-lg" href="day-planner" role="button">Plan My Week</a>
        <a class="btn btn-warning btn-lg" href="offers" role="button">View Offers</a>
        <p class="mt-4 text-muted">Organize your meals easily and enjoy a healthy lifestyle with personalized weekly plans.</p>
    </div>

    <!-- Info Sections: Why Choose Us -->
    <div class="info-section text-center">
        <h3 class="info-title">Why Choose Us?</h3>
        <div class="info-text mt-3">
            <ul>
                <li>⏰ <span class="highlight">Timely planning</span> for every meal</li>
                <li>🎁 <span class="highlight">Special offers</span> for weekly plans</li>
                <li>⭐ <span class="highlight">Expertise</span> in healthy meal planning</li>
                <li>🌱 <span class="highlight">Fresh ingredients</span> every week</li>
            </ul>
            <p>
                With Food Planner, you save <span class="highlight">time</span>, reduce <span class="highlight">waste</span>, and eat <span class="highlight">healthier</span> every day.
            </p>
        </div>
    </div>

    <!-- About Section -->
    <div class="info-section text-center mt-4">
        <h3 class="info-title">About Food Planner</h3>
        <p class="info-text mt-3">
            Welcome to <span class="highlight">Food Planner</span>! Our platform helps you <strong>organize meals</strong>, 
            <em>track your weekly food plans</em>, and manage your <u>grocery list</u> efficiently.
        </p>
        <p class="info-text">
            We believe in saving your <span class="highlight">time</span>, reducing <span class="highlight">waste</span>, 
            and making your diet <span class="highlight">healthier</span> through better planning.
        </p>
        <p class="info-text">
            🌱 Plan smart, eat better, and enjoy stress-free meals with Food Planner!
        </p>
    </div>

    <!-- Form Section for Selenium Commands -->
    <div class="form-section">
        <h3 class="info-title mb-3">Try Interactive Features</h3>
        <form action="#" method="post">
            <div class="mb-3">
                <label for="username" class="form-label">Username</label>
                <input type="text" class="form-control" id="username" name="username" placeholder="Enter your name">
            </div>
            <div class="mb-3">
                <label for="email" class="form-label">Email</label>
                <input type="email" class="form-control" id="email" name="email" placeholder="Enter your email">
            </div>
            <div class="mb-3">
                <label for="mealType" class="form-label">Select Meal Type</label>
                <select class="form-select" id="mealType" name="mealType">
                    <option value="">Choose...</option>
                    <option value="breakfast">Breakfast</option>
                    <option value="lunch">Lunch</option>
                    <option value="dinner">Dinner</option>
                </select>
            </div>
            <div class="mb-3 form-check">
                <input type="checkbox" class="form-check-input" id="subscribe" name="subscribe">
                <label class="form-check-label" for="subscribe">Subscribe for weekly plan</label>
            </div>
            <div class="mb-3">
                <button type="submit" class="btn btn-primary" id="submitBtn">Submit</button>
                <button type="reset" class="btn btn-secondary" id="resetBtn">Reset</button>
            </div>
        </form>
    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
