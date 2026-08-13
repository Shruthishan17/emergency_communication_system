<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Government Portal - Home</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
@import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&family=Montserrat:wght@400;500;600;700&display=swap');

/* Reset & Base */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}
:root {
    --primary: #1e3c72;
    --secondary: #2a5298;
    --accent: #0072ff;
    --light: #f8f9fa;
    --dark: #212529;
    --success: #28a745;
    --warning: #ffc107;
    --gradient: linear-gradient(135deg, var(--primary), var(--secondary));
}
body {
    font-family: 'Poppins', sans-serif;
    overflow-x: hidden;
    background: var(--light);
    color: var(--dark);
    line-height: 1.6;
}

/* Header & Navigation */
.header {
    position: fixed;
    top: 0;
    left: 0;
    width: 100%;
    z-index: 1000;
    background: rgba(255, 255, 255, 0.95);
    box-shadow: 0 2px 15px rgba(0, 0, 0, 0.1);
    transition: all 0.3s ease;
}
.header.scrolled {
    background: rgba(255, 255, 255, 0.98);
    box-shadow: 0 5px 20px rgba(0, 0, 0, 0.15);
}
.nav-container {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 15px 5%;
    max-width: 1400px;
    margin: 0 auto;
}
.logo {
    display: flex;
    align-items: center;
    gap: 10px;
}
.logo-img {
    width: 50px;
    height: 50px;
    background: var(--gradient);
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    color: white;
    font-size: 20px;
}
.logo-text {
    font-family: 'Montserrat', sans-serif;
    font-weight: 700;
    font-size: 22px;
    color: var(--primary);
}
.nav-menu {
    display: flex;
    list-style: none;
    gap: 30px;
    align-items: center;
}
.nav-link {
    text-decoration: none;
    color: var(--dark);
    font-weight: 500;
    padding: 8px 15px;
    border-radius: 6px;
    transition: all 0.3s ease;
    position: relative;
}
.nav-link:after {
    content: '';
    position: absolute;
    bottom: 0;
    left: 50%;
    width: 0;
    height: 3px;
    background: var(--accent);
    border-radius: 3px;
    transition: all 0.3s ease;
    transform: translateX(-50%);
}
.nav-link:hover {
    color: var(--accent);
}
.nav-link:hover:after {
    width: 70%;
}
.nav-link.active {
    color: var(--accent);
}
.nav-link.active:after {
    width: 70%;
}
.mobile-toggle {
    display: none;
    background: none;
    border: none;
    font-size: 24px;
    cursor: pointer;
    color: var(--primary);
}

/* Logout icon */
.logout {
    display: flex;
    align-items: center;
    justify-content: center;
    color: var(--primary);
    font-size: 20px;
    cursor: pointer;
    transition: color 0.3s ease;
    text-decoration: none;
    padding: 8px 15px;
    border-radius: 6px;
}

.logout:hover {
    color: var(--accent);
}

/* Hero Section */
.hero {
    height: 100vh;
    background: linear-gradient(rgba(30, 60, 114, 0.8), rgba(42, 82, 152, 0.8)), url('images/govern1.jpg') center/cover no-repeat;
    display: flex;
    align-items: center;
    justify-content: center;
    text-align: center;
    color: white;
    padding: 0 20px;
    position: relative;
}
.hero-content {
    max-width: 900px;
    z-index: 2;
    animation: fadeInUp 1s ease;
}
.hero-title {
    font-family: 'Montserrat', sans-serif;
    font-size: 3.5rem;
    font-weight: 700;
    margin-bottom: 20px;
    line-height: 1.2;
}
.hero-subtitle {
    font-size: 1.5rem;
    margin-bottom: 30px;
    font-weight: 400;
}
.hero-buttons {
    display: flex;
    gap: 15px;
    justify-content: center;
    margin-top: 30px;
}
.btn {
    padding: 12px 28px;
    border-radius: 50px;
    font-weight: 600;
    text-decoration: none;
    display: inline-block;
    transition: all 0.3s ease;
    font-size: 1rem;
    border: 2px solid transparent;
    cursor: pointer;
}
.btn-primary {
    background: white;
    color: var(--primary);
}
.btn-primary:hover {
    background: transparent;
    color: white;
    border-color: white;
    transform: translateY(-3px);
    box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
}
.btn-outline {
    background: transparent;
    color: white;
    border: 2px solid white;
}
.btn-outline:hover {
    background: white;
    color: var(--primary);
    transform: translateY(-3px);
    box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
}

/* Features Section */
.section {
    padding: 80px 5%;
}
.section-title {
    text-align: center;
    margin-bottom: 50px;
    position: relative;
}
.section-title:after {
    content: '';
    position: absolute;
    bottom: -15px;
    left: 50%;
    transform: translateX(-50%);
    width: 80px;
    height: 4px;
    background: var(--gradient);
    border-radius: 2px;
}
.section-title h2 {
    font-family: 'Montserrat', sans-serif;
    font-size: 2.5rem;
    color: var(--primary);
    margin-bottom: 15px;
}
.section-title p {
    color: #666;
    max-width: 700px;
    margin: 0 auto;
}
.features {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
    gap: 30px;
    max-width: 1200px;
    margin: 0 auto;
}
.feature-card {
    background: white;
    border-radius: 12px;
    overflow: hidden;
    box-shadow: 0 5px 15px rgba(0, 0, 0, 0.08);
    transition: all 0.3s ease;
    text-align: center;
    padding: 30px;
}
.feature-card:hover {
    transform: translateY(-10px);
    box-shadow: 0 15px 30px rgba(0, 0, 0, 0.1);
}
.feature-icon {
    width: 70px;
    height: 70px;
    background: var(--gradient);
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    margin: 0 auto 20px;
    color: white;
    font-size: 28px;
}
.feature-title {
    font-size: 1.5rem;
    margin-bottom: 15px;
    color: var(--primary);
}
.feature-desc {
    color: #666;
}

/* About Section */
.about {
    background: linear-gradient(rgba(255, 255, 255, 0.9), rgba(255, 255, 255, 0.9)), url('images/pattern.png');
    background-attachment: fixed;
}
.about-content {
    max-width: 1200px;
    margin: 0 auto;
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 50px;
    align-items: center;
}
.about-image {
    border-radius: 12px;
    overflow: hidden;
    box-shadow: 0 15px 30px rgba(0, 0, 0, 0.15);
    height: 400px;
    background: url('images/govern2.jpg') center/cover no-repeat;
}
.about-text h3 {
    font-family: 'Montserrat', sans-serif;
    font-size: 2rem;
    margin-bottom: 20px;
    color: var(--primary);
}
.about-text p {
    margin-bottom: 20px;
    color: #555;
}
.about-stats {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 20px;
    margin-top: 30px;
}
.stat {
    text-align: center;
    padding: 20px;
    background: white;
    border-radius: 8px;
    box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
}
.stat-number {
    font-size: 2.5rem;
    font-weight: 700;
    color: var(--accent);
    margin-bottom: 5px;
}
.stat-label {
    color: #666;
    font-weight: 500;
}

/* Newsletter Section */
.newsletter {
    background: var(--gradient);
    padding: 80px 5%;
    color: white;
    text-align: center;
}
.newsletter-container {
    max-width: 700px;
    margin: 0 auto;
}
.newsletter h2 {
    font-family: 'Montserrat', sans-serif;
    font-size: 2.2rem;
    margin-bottom: 15px;
}
.newsletter p {
    margin-bottom: 30px;
    opacity: 0.9;
}
.newsletter-form {
    display: flex;
    gap: 10px;
    justify-content: center;
    flex-wrap: wrap;
}
.newsletter-input {
    flex: 1;
    min-width: 300px;
    padding: 15px 20px;
    border: none;
    border-radius: 50px;
    font-size: 1rem;
    outline: none;
}
.newsletter-btn {
    padding: 15px 30px;
    background: var(--light);
    color: var(--primary);
    border: none;
    border-radius: 50px;
    font-weight: 600;
    cursor: pointer;
    transition: all 0.3s ease;
}
.newsletter-btn:hover {
    background: var(--warning);
    transform: translateY(-3px);
    box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
}

/* Footer */
.footer {
    background: var(--dark);
    color: white;
    padding: 60px 5% 30px;
}
.footer-container {
    max-width: 1200px;
    margin: 0 auto;
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
    gap: 40px;
}
.footer-col h4 {
    font-family: 'Montserrat', sans-serif;
    font-size: 1.3rem;
    margin-bottom: 20px;
    position: relative;
    padding-bottom: 10px;
}
.footer-col h4:after {
    content: '';
    position: absolute;
    bottom: 0;
    left: 0;
    width: 50px;
    height: 3px;
    background: var(--accent);
}
.footer-col ul {
    list-style: none;
}
.footer-col ul li {
    margin-bottom: 12px;
}
.footer-col ul li a {
    color: #ccc;
    text-decoration: none;
    transition: all 0.3s ease;
}
.footer-col ul li a:hover {
    color: white;
    padding-left: 5px;
}
.footer-social {
    display: flex;
    gap: 15px;
    margin-top: 20px;
}
.footer-social a {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    width: 40px;
    height: 40px;
    background: rgba(255, 255, 255, 0.1);
    border-radius: 50%;
    color: white;
    transition: all 0.3s ease;
}
.footer-social a:hover {
    background: var(--accent);
    transform: translateY(-3px);
}
.footer-bottom {
    text-align: center;
    margin-top: 50px;
    padding-top: 20px;
    border-top: 1px solid rgba(255, 255, 255, 0.1);
}

/* Animations */
@keyframes fadeInUp {
    from {
        opacity: 0;
        transform: translateY(30px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

/* Responsive */
@media (max-width: 992px) {
    .hero-title {
        font-size: 2.8rem;
    }
    .about-content {
        grid-template-columns: 1fr;
    }
    .about-image {
        height: 300px;
    }
}

@media (max-width: 768px) {
    .nav-menu {
        position: fixed;
        top: 80px;
        left: -100%;
        background: white;
        width: 80%;
        height: calc(100vh - 80px);
        flex-direction: column;
        gap: 0;
        padding: 30px;
        box-shadow: 5px 0 15px rgba(0, 0, 0, 0.1);
        transition: all 0.4s ease;
    }
    .nav-menu.active {
        left: 0;
    }
    .nav-link {
        padding: 15px 10px;
        border-bottom: 1px solid #eee;
        width: 100%;
    }
    .mobile-toggle {
        display: block;
    }
    .hero-title {
        font-size: 2.3rem;
    }
    .hero-subtitle {
        font-size: 1.2rem;
    }
    .hero-buttons {
        flex-direction: column;
        align-items: center;
    }
    .section-title h2 {
        font-size: 2rem;
    }
    .about-stats {
        grid-template-columns: 1fr;
    }
    .newsletter-form {
        flex-direction: column;
    }
    .newsletter-input {
        min-width: auto;
    }
    
    /* Mobile logout positioning */
    .logout {
        position: absolute;
        top: 25px;
        right: 70px;
        z-index: 1001;
    }
}

@media (max-width: 480px) {
    .hero-title {
        font-size: 2rem;
    }
    .feature-card {
        padding: 20px;
    }
    .section-title h2 {
        font-size: 1.8rem;
    }
    
    /* Mobile logout positioning for smaller screens */
    .logout {
        right: 60px;
    }
}
</style>
</head>
<body>

<header class="header" id="header">
    <div class="nav-container">
        <div class="logo">
            <div class="logo-img">
                <i class="fas fa-landmark"></i>
            </div>
            <div class="logo-text">Government Portal</div>
        </div>
        
        <ul class="nav-menu" id="navMenu">
            <li><a href="discomplaintview.jsp" class="nav-link">Disaster Complaint</a></li>
            <li><a href="medical&shelter.jsp" class="nav-link">Medical Shelter Team</a></li>
            <li><a href="sheltermanage.jsp" class="nav-link">Shelters</a></li> 
            <li><a href="medicalmanage.jsp" class="nav-link">Medical</a></li>
            <li><a href="voluntermanage.jsp" class="nav-link">Volunteer</a></li>
            <li><a href="volunteerlist.jsp" class="nav-link">Volunteer List</a></li>
            <li><a href="governmentlog.jsp" class="logout">
                <i class="fas fa-sign-out-alt"></i>
            </a></li>
        </ul>
        
        <button class="mobile-toggle" id="mobileToggle">
            <i class="fas fa-bars"></i>
        </button>
    </div>
</header>

<!-- Rest of your content remains the same -->
<section id="home" class="hero">
    <div class="hero-content">
        <h1 class="hero-title">Government Portal</h1>
        <p class="hero-subtitle">I dream of a young India that is not constrained by any limitations whatsoever. I want the youth of this country to lead a life filled with hope and opportunity.</p>
        <div class="hero-buttons">
            <a href="#services" class="btn btn-primary">Our Services</a>
            <a href="#contact" class="btn btn-outline">Contact Us</a>
        </div>
    </div>
</section>

<section class="section" id="services">
    <div class="section-title">
        <h2>Our Services</h2>
        <p>We provide various services to citizens for a better governance experience</p>
    </div>
    <div class="features">
        <div class="feature-card">
            <div class="feature-icon">
                <i class="fas fa-users"></i>
            </div>
            <h3 class="feature-title">Citizen Services</h3>
            <p class="feature-desc">Access various government services and schemes designed for citizens.</p>
        </div>
        <div class="feature-card">
            <div class="feature-icon">
                <i class="fas fa-file-contract"></i>
            </div>
            <h3 class="feature-title">Documentation</h3>
            <p class="feature-desc">Apply for certificates, licenses, and other important documents.</p>
        </div>
        <div class="feature-card">
            <div class="feature-icon">
                <i class="fas fa-hand-holding-usd"></i>
            </div>
            <h3 class="feature-title">Financial Services</h3>
            <p class="feature-desc">Information about various financial schemes and support programs.</p>
        </div>
    </div>
</section>

<section id="about" class="section about">
    <div class="section-title">
        <h2>About Government</h2>
        <p>Learn more about our mission, vision, and achievements</p>
    </div>
    <div class="about-content">
        <div class="about-image"></div>
        <div class="about-text">
            <h3>Working for a Better Tomorrow</h3>
            <p>A youthful nation like ours must leave an impact in the entire world. Our government is committed to creating opportunities for all citizens and building a prosperous nation.</p>
            <p>We believe in transparency, accountability, and people's participation in governance. Our initiatives are focused on sustainable development and inclusive growth.</p>
            <div class="about-stats">
                <div class="stat">
                    <div class="stat-number">250+</div>
                    <div class="stat-label">Schemes</div>
                </div>
                <div class="stat">
                    <div class="stat-number">50M+</div>
                    <div class="stat-label">Citizens Served</div>
                </div>
                <div class="stat">
                    <div class="stat-number">95%</div>
                    <div class="stat-label">Satisfaction Rate</div>
                </div>
            </div>
        </div>
    </div>
</section>

<section class="newsletter">
    <div class="newsletter-container">
        <h2>Stay Updated</h2>
        <p>Subscribe to our newsletter to receive important updates and notifications</p>
        <form class="newsletter-form">
            <input type="email" class="newsletter-input" placeholder="your.email@example.com" required>
            <button type="submit" class="newsletter-btn">Subscribe</button>
        </form>
    </div>
</section>

<footer class="footer" id="contact">
    <div class="footer-container">
        <div class="footer-col">
            <h4>Government Portal</h4>
            <p>Dedicated to serving citizens with transparency and efficiency. Our mission is to make governance accessible to all.</p>
            <div class="footer-social">
                <a href="#"><i class="fab fa-facebook-f"></i></a>
                <a href="#"><i class="fab fa-twitter"></i></a>
                <a href="#"><i class="fab fa-instagram"></i></a>
                <a href="#"><i class="fab fa-linkedin-in"></i></a>
            </div>
        </div>
        <div class="footer-col">
            <h4>Quick Links</h4>
            <ul>
                <li><a href="#home">Home</a></li>
                <li><a href="#about">About Us</a></li>
                <li><a href="voluntermanage.jsp">Volunteer Program</a></li>
                <li><a href="volunteerlist.jsp">Volunteer List</a></li>
                <li><a href="#">Services</a></li>
            </ul>
        </div>
        <div class="footer-col">
            <h4>Contact Us</h4>
            <ul>
                <li><i class="fas fa-map-marker-alt"></i> Government Complex, New Delhi</li>
                <li><i class="fas fa-phone"></i> +91 1234567890</li>
                <li><i class="fas fa-envelope"></i> info@govportal.gov.in</li>
                <li><i class="fas fa-clock"></i> Mon-Fri: 9AM to 5PM</li>
            </ul>
        </div>
    </div>
    <div class="footer-bottom">
        <p>&copy; 2025 Government Portal. All Rights Reserved.</p>
    </div>
</footer>

<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script>
$(document).ready(function() {
    // Mobile menu toggle
    $('#mobileToggle').click(function() {
        $('#navMenu').toggleClass('active');
    });
    
    // Smooth scrolling for navigation links
  $('a.nav-link').on('click', function(e) {
    var href = $(this).attr('href');

    // Check if it is an internal anchor
    if (href.startsWith('#')) {
        e.preventDefault();
        var $target = $(href);
        
        $('html, body').animate({
            'scrollTop': $target.offset().top - 80
        }, 800, 'swing', function() {
            window.location.hash = href;
        });
        
        // Close mobile menu after click
        $('#navMenu').removeClass('active');
    } 
    // Otherwise, let the link navigate normally
});

    
    // Header scroll effect
    $(window).scroll(function() {
        if ($(this).scrollTop() > 100) {
            $('#header').addClass('scrolled');
        } else {
            $('#header').removeClass('scrolled');
        }
    });
    
    // Update active nav link on scroll
    $(window).scroll(function() {
        var scrollDistance = $(window).scrollTop();
        
        $('section').each(function(i) {
            if ($(this).position().top - 100 <= scrollDistance) {
                $('a.nav-link.active').removeClass('active');
                $('a.nav-link').eq(i).addClass('active');
            }
        });
    });

});
</script>
</body>
</html>