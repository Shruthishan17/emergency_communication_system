<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta content="width=device-width, initial-scale=1.0" name="viewport">
  <title>MediCare - Quality Healthcare</title>
  <meta content="" name="description">
  <meta content="" name="keywords">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&family=Open+Sans:wght@400;600;700&display=swap" rel="stylesheet">
</head>
<style>
:root {
  --primary: #1977cc;
  --primary-dark: #125799;
  --secondary: #3291e6;
  --accent: #5cdb95;
  --light: #f6f9fe;
  --dark: #1e293b;
  --gray: #64748b;
  --light-gray: #e2e8f0;
  --white: #ffffff;
  --card-shadow: 0 5px 15px rgba(0, 0, 0, 0.08);
  --transition: all 0.3s ease;
}

* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
}

html {
  scroll-behavior: smooth;
}

body {
  font-family: 'Open Sans', sans-serif;
  color: var(--dark);
  line-height: 1.6;
  overflow-x: hidden;
  background-color: var(--white);
}

a {
  text-decoration: none;
  color: inherit;
  transition: var(--transition);
}

em {
  font-style: normal;
  color: var(--primary);
}

.btn1, .btn2 {
  padding: 12px 28px;
  text-align: center;
  border-radius: 50px;
  outline: none !important;
  display: inline-block;
  font-weight: 600;
  cursor: pointer;
  transition: var(--transition);
  border: none;
}

.btn1 {
  background: linear-gradient(90deg, var(--primary) 0%, var(--secondary) 100%);
  color: var(--white);
}

.btn1:hover {
  background: linear-gradient(90deg, var(--primary-dark) 0%, var(--primary) 100%);
  transform: translateY(-3px);
  box-shadow: 0 10px 20px rgba(25, 119, 204, 0.2);
}

.btn2 {
  background: var(--primary);
  color: var(--white);
  border-radius: 5px;
}

.btn2:hover {
  background: var(--primary-dark);
  box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
}

.title_header {
  text-align: center;
  margin: 5vh auto;
  max-width: 800px;
  padding: 0 20px;
}

.title_header h1 {
  font-size: 2.5rem;
  margin-bottom: 15px;
  color: var(--dark);
  font-family: 'Poppins', sans-serif;
}

.title_header p {
  color: var(--gray);
  font-size: 1.1rem;
}

/* Header Styles */
header {
  width: 100%;
  position: sticky;
  top: 0;
  z-index: 1000;
  background: var(--white);
  box-shadow: 0 2px 15px rgba(0, 0, 0, 0.1);
}

.banner {
  background: linear-gradient(90deg, var(--primary) 0%, var(--secondary) 100%);
  padding: 8px 0;
  text-align: center;
  color: var(--white);
  font-size: 14px;
}

.banner a {
  margin: 0 10px;
  color: var(--white);
}

.banner a:hover {
  color: var(--light);
}

.logo-container {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 15px 5%;
}

.logo {
  display: flex;
  align-items: center;
}

.logo h1 {
  font-size: 1.8rem;
  color: var(--primary);
  font-family: 'Poppins', sans-serif;
  font-weight: 700;
}

.logo span {
  color: var(--dark);
}

/* Navigation */
.topnav {
  display: flex;
  align-items: center;
  background: var(--white);
}

.topnav a {
  padding: 16px 20px;
  color: var(--dark);
  font-weight: 500;
  position: relative;
}

.topnav a.active, .topnav a:hover {
  color: var(--primary);
}

.topnav a.active:after, .topnav a:hover:after {
  content: '';
  position: absolute;
  bottom: 0;
  left: 20px;
  right: 20px;
  height: 3px;
  background: var(--primary);
  border-radius: 3px;
}

.topnav .icon {
  display: none;
  font-size: 24px;
  padding: 10px;
}

/* Logout button style */
.logout-btn {
  margin-left: 15px;
  padding: 10px 15px;
  background: var(--primary);
  color: var(--white);
  border-radius: 50px;
  display: flex;
  align-items: center;
  gap: 8px;
  transition: var(--transition);
}

.logout-btn:hover {
  background: var(--primary-dark);
  transform: translateY(-2px);
  box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
}

/* Hero Section */
.hero {
  background: linear-gradient(rgba(25, 119, 204, 0.8), rgba(50, 145, 230, 0.8)), url('https://images.unsplash.com/photo-1532938911079-1b06ac7ceec7?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1932&q=80');
  background-size: cover;
  background-position: center;
  min-height: 85vh;
  display: flex;
  align-items: center;
  color: var(--white);
  padding: 0 5%;
}

.hero-content {
  max-width: 600px;
}

.hero-content h1 {
  font-size: 3rem;
  margin-bottom: 20px;
  font-family: 'Poppins', sans-serif;
  line-height: 1.2;
}

.hero-content p {
  font-size: 1.2rem;
  margin-bottom: 30px;
  opacity: 0.9;
}

/* Features Section */
.features {
  padding: 80px 5%;
  background: var(--light);
}

.features-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 30px;
  margin-top: 50px;
}

.feature-card {
  background: var(--white);
  padding: 30px;
  border-radius: 10px;
  text-align: center;
  box-shadow: var(--card-shadow);
  transition: var(--transition);
}

.feature-card:hover {
  transform: translateY(-10px);
  box-shadow: 0 15px 30px rgba(0, 0, 0, 0.1);
}

.feature-card i {
  font-size: 3rem;
  color: var(--primary);
  margin-bottom: 20px;
}

.feature-card h3 {
  margin-bottom: 15px;
  font-family: 'Poppins', sans-serif;
}

.feature-card p {
  color: var(--gray);
}

/* Services Section */
.services {
  padding: 80px 5%;
}

.service-cards {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 25px;
  margin-top: 50px;
}

.service-card {
  background: var(--white);
  border-radius: 10px;
  overflow: hidden;
  box-shadow: var(--card-shadow);
  transition: var(--transition);
}

.service-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 15px 30px rgba(0, 0, 0, 0.1);
}

.service-card img {
  width: 100%;
  height: 200px;
  object-fit: cover;
}

.service-content {
  padding: 25px;
}

.service-content h3 {
  color: var(--primary);
  margin-bottom: 15px;
  font-family: 'Poppins', sans-serif;
}

.service-content p {
  color: var(--gray);
  margin-bottom: 20px;
}

/* Stats Section */
.stats {
  background: linear-gradient(rgba(25, 119, 204, 0.9), rgba(25, 119, 204, 0.9)), url('https://images.unsplash.com/photo-1586773860418-d37222d8fce3?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2073&q=80');
  background-size: cover;
  background-attachment: fixed;
  color: var(--white);
  padding: 80px 5%;
  text-align: center;
}

.stats-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
  gap: 30px;
  margin-top: 50px;
}

.stat-item h3 {
  font-size: 2.5rem;
  margin-bottom: 10px;
  font-family: 'Poppins', sans-serif;
}

.stat-item p {
  font-size: 1.1rem;
  opacity: 0.9;
}

/* Footer */
footer {
  background: var(--dark);
  color: var(--white);
  padding: 60px 5% 30px;
}

.footer-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
  gap: 40px;
  margin-bottom: 40px;
}

.footer-column h3 {
  font-size: 1.2rem;
  margin-bottom: 20px;
  font-family: 'Poppins', sans-serif;
  position: relative;
  padding-bottom: 10px;
}

.footer-column h3:after {
  content: '';
  position: absolute;
  bottom: 0;
  left: 0;
  width: 40px;
  height: 3px;
  background: var(--primary);
  border-radius: 3px;
}

.footer-column a {
  display: block;
  margin-bottom: 12px;
  color: var(--light-gray);
  transition: var(--transition);
}

.footer-column a:hover {
  color: var(--primary);
  padding-left: 5px;
}

.social-links {
  display: flex;
  gap: 15px;
  margin-top: 20px;
}

.social-links a {
  display: flex;
  align-items: center;
  justify-content: center;
  width: 40px;
  height: 40px;
  background: rgba(255, 255, 255, 0.1);
  border-radius: 50%;
  transition: var(--transition);
}

.social-links a:hover {
  background: var(--primary);
  transform: translateY(-3px);
}

.footer-bottom {
  text-align: center;
  padding-top: 30px;
  border-top: 1px solid rgba(255, 255, 255, 0.1);
  color: var(--light-gray);
  font-size: 0.9rem;
}

/* Responsive Design */
@media screen and (max-width: 992px) {
  .hero-content h1 {
    font-size: 2.5rem;
  }
  
  .topnav a {
    padding: 16px 15px;
    font-size: 0.9rem;
  }
}

@media screen and (max-width: 768px) {
  .topnav {
    flex-direction: column;
    align-items: flex-start;
    padding: 20px 5%;
  }
  
  .topnav a:not(:first-child) {
    display: none;
  }
  
  .topnav a.icon {
    display: block;
    position: absolute;
    right: 20px;
    top: 15px;
  }
  
  .topnav.responsive {
    position: relative;
    height: auto;
  }
  
  .topnav.responsive a {
    display: block;
    width: 100%;
    text-align: left;
    padding: 12px 20px;
  }
  
  .topnav.responsive a:after {
    display: none;
  }
  
  .hero-content h1 {
    font-size: 2rem;
  }
  
  .hero-content p {
    font-size: 1rem;
  }
  
  .title_header h1 {
    font-size: 2rem;
  }
  
  /* Responsive logout button */
  .logout-btn {
    margin: 15px 0 0 0;
    width: 100%;
    justify-content: center;
  }
}

@media screen and (max-width: 576px) {
  .logo h1 {
    font-size: 1.5rem;
  }
  
  .hero {
    min-height: 70vh;
    text-align: center;
  }
  
  .hero-content {
    margin: 0 auto;
  }
  
  .features-grid, .service-cards, .stats-grid, .footer-grid {
    grid-template-columns: 1fr;
  }
  
  .footer-column {
    margin-bottom: 30px;
  }
}
</style>
<body>
<!-- Header -->
<header>
  <div class="banner">
    <a href="#" title="Facebook"><i class="fab fa-facebook-f"></i></a>
    <a href="#" title="Instagram"><i class="fab fa-instagram"></i></a>
    <a href="#" title="Twitter"><i class="fab fa-twitter"></i></a>
  </div>
  
  <div class="logo-container">
    <div class="logo">
      <h1>Medi<span>Care</span></h1>
    </div>
    
    <div class="topnav" id="myTopnav">
     
     
     <a href="index.jsp" class="active">
  <!-- Home Icon -->
  <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" fill="currentColor" viewBox="0 0 16 16">
    <path d="M8 .5l-6.5 6V15h5v-4h3v4h5V6.5L8 .5z"/>
  </svg>
  HOME
</a>

<a href="dismedicalview.jsp">
  <!-- Disaster Icon (warning triangle) -->
  <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" fill="currentColor" viewBox="0 0 16 16">
    <path d="M7.938 2.016a1 1 0 0 1 1.125 0l6.857 4.762a1 1 0 0 1 .38 1.113l-2.618 8.09a1 1 0 0 1-.95.69H3.268a1 1 0 0 1-.95-.69L-.3 7.891a1 1 0 0 1 .38-1.113L7.938 2.016zM8 6a.905.905 0 0 0-.9.9v2.7a.9.9 0 1 0 1.8 0V6.9A.905.905 0 0 0 8 6zm0 6.002a1 1 0 1 0 0-2.002 1 1 0 0 0 0 2.002z"/>
  </svg>
  DISASTER
</a>

<a href="medviewapproved.jsp">
  <!-- History Icon (clock) -->
  <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" fill="currentColor" viewBox="0 0 16 16">
    <path d="M8 3.5a.5.5 0 0 1 .5.5v4.25l3.5 2.1a.5.5 0 1 1-.5.866l-4-2.4A.5.5 0 0 1 7.5 8V4a.5.5 0 0 1 .5-.5z"/>
    <path d="M8 16A8 8 0 1 0 8 0a8 8 0 0 0 0 16zM1.5 8A6.5 6.5 0 1 1 8 14.5 6.507 6.507 0 0 1 1.5 8z"/>
  </svg>
  HISTORY
</a>
     
     
     
      <a href="medicallog.jsp" class="logout-btn">
        <i class="fas fa-sign-out-alt"></i> 
      </a>
      <a href="javascript:void(0);" class="icon" onclick="toggleNav()">
        <i class="fa fa-bars"></i>
      </a>
    </div>
  </div>
</header>

<!-- Hero Section -->
<section class="hero">
  <div class="hero-content">
    <h1>Take the World's Best Quality Treatment</h1>
    <p>Experience healthcare excellence with our state-of-the-art facilities and expert medical professionals.</p>
    <a href="#" class="btn1">Learn More <i class="fas fa-arrow-right"></i></a>
  </div>
</section>

<!-- Features Section -->
<section class="features">
  <div class="title_header">
    <h1>Why Choose Us</h1>
    <p>We are committed to providing the highest quality healthcare services to our patients</p>
  </div>
  
  <div class="features-grid">
    <div class="feature-card">
      <i class="fas fa-user-md"></i>
      <h3>Expert Doctors</h3>
      <p>Our team consists of highly qualified and experienced medical professionals.</p>
    </div>
    
    <div class="feature-card">
      <i class="fas fa-clock"></i>
      <h3>24/7 Availability</h3>
      <p>We provide round-the-clock emergency services and medical care.</p>
    </div>
    
    <div class="feature-card">
      <i class="fas fa-procedures"></i>
      <h3>Modern Equipment</h3>
      <p>State-of-the-art medical technology for accurate diagnosis and treatment.</p>
    </div>
    
    <div class="feature-card">
      <i class="fas fa-heartbeat"></i>
      <h3>Comprehensive Care</h3>
      <p>From diagnosis to recovery, we're with you every step of the way.</p>
    </div>
  </div>
</section>

<!-- Services Section -->
<section class="services">
  <div class="title_header">
    <h1>Our Services</h1>
    <p>Comprehensive healthcare services tailored to meet your needs</p>
  </div>
  
  <div class="service-cards">
    <div class="service-card">
      <img src="https://images.unsplash.com/photo-1584467735871-8b9ec6d5d637?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80" alt="Emergency Care">
      <div class="service-content">
        <h3>Emergency Care</h3>
        <p>Immediate medical attention for urgent health conditions with our expert emergency team.</p>
        <a href="#" class="btn2">Read More</a>
      </div>
    </div>
    
    <div class="service-card">
      <img src="https://images.unsplash.com/photo-1559757148-5c350d0d3c56?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2069&q=80" alt="Medical Consultation">
      <div class="service-content">
        <h3>Medical Consultation</h3>
        <p>Professional medical advice and treatment plans from our experienced specialists.</p>
        <a href="#" class="btn2">Read More</a>
      </div>
    </div>
    
    <div class="service-card">
      <img src="https://images.unsplash.com/photo-1579684385127-1ef15d508118?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2080&q=80" alt="Diagnostic Services">
      <div class="service-content">
        <h3>Diagnostic Services</h3>
        <p>Advanced diagnostic imaging and laboratory tests for accurate health assessment.</p>
        <a href="#" class="btn2">Read More</a>
      </div>
    </div>
  </div>
</section>

<!-- Stats Section -->
<section class="stats">
  <div class="title_header">
    <h1>Our Achievements</h1>
    <p>Numbers that speak about our quality healthcare services</p>
  </div>
  
  <div class="stats-grid">
    <div class="stat-item">
      <h3>15,000+</h3>
      <p>Happy Patients</p>
    </div>
    
    <div class="stat-item">
      <h3>250+</h3>
      <p>Expert Doctors</p>
    </div>
    
    <div class="stat-item">
      <h3>25+</h3>
      <p>Years of Experience</p>
    </div>
    
    <div class="stat-item">
      <h3>24/7</h3>
      <p>Emergency Services</p>
    </div>
  </div>
</section>

<!-- Footer -->
<footer>
  <div class="footer-grid">
    <div class="footer-column">
      <h3>MediCare</h3>
      <p>Providing quality healthcare services with compassion and excellence since 1998.</p>
      <div class="social-links">
        <a href="#"><i class="fab fa-facebook-f"></i></a>
        <a href="#"><i class="fab fa-instagram"></i></a>
        <a href="#"><i class="fab fa-twitter"></i></a>
        <a href="#"><i class="fab fa-linkedin-in"></i></a>
      </div>
    </div>
    
    <div class="footer-column">
      <h3>Quick Links</h3>
      <a href="index.jsp">Home</a>
      <a href="dismedicalview.jsp">Disaster</a>
      <a href="medviewapproved.jsp">View</a>
      <a href="#">About Us</a>
      <a href="#">Contact</a>
    </div>
    
    <div class="footer-column">
      <h3>Our Services</h3>
      <a href="#">Emergency Care</a>
      <a href="#">Medical Consultation</a>
      <a href="#">Diagnostic Services</a>
      <a href="#">Surgical Procedures</a>
      <a href="#">Health Checkups</a>
    </div>
    
    <div class="footer-column">
      <h3>Contact Info</h3>
      <a href="#"><i class="fas fa-map-marker-alt"></i> 123 Medical Avenue, Healthcare City</a>
      <a href="tel:+1234567890"><i class="fas fa-phone"></i> +1 (234) 567-890</a>
      <a href="mailto:info@medicare.com"><i class="fas fa-envelope"></i> info@medicare.com</a>
      <a href="#"><i class="fas fa-clock"></i> Open 24/7</a>
    </div>
  </div>
  
  <div class="footer-bottom">
    <p>&copy; 2023 MediCare. All rights reserved.</p>
  </div>
</footer>

<script>
function toggleNav() {
  var x = document.getElementById("myTopnav");
  if (x.className === "topnav") {
    x.className += " responsive";
  } else {
    x.className = "topnav";
  }
}
</script>
</body>
</html>