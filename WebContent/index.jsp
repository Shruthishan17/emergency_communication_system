<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <title>DISASTER MANAGEMENT SYSTEM</title>
</head>
<style>
@import url('https://fonts.googleapis.com/css2?family=Montserrat:wght@400;500;600;700&family=Open+Sans:wght@300;400;600&display=swap');

:root {
    --primary: #1a365d;
    --primary-dark: #153060;
    --secondary: #3182ce;
    --accent: #f56565;
    --light: #f8fafc;
    --gray: #e2e8f0;
    --dark: #2d3748;
}

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: 'Open Sans', sans-serif;
    color: var(--dark);
    line-height: 1.6;
    background-color: #f9fafb;
}

h1, h2, h3, h4, h5, h6 {
    font-family: 'Montserrat', sans-serif;
    font-weight: 700;
}

.container {
    max-width: 1200px;
    margin: 0 auto;
    padding: 0 20px;
}

/* Header & Navigation */
.header {
    background: linear-gradient(135deg, var(--primary) 0%, var(--primary-dark) 100%);
    position: relative;
    overflow: hidden;
}

.header::before {
    content: '';
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    background: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 1440 320'%3E%3Cpath fill='%23153661' fill-opacity='0.2' d='M0,224L48,213.3C96,203,192,181,288,160C384,139,480,117,576,122.7C672,128,768,160,864,170.7C960,181,1056,171,1152,165.3C1248,160,1344,160,1392,160L1440,160L1440,320L1392,320C1344,320,1248,320,1152,320C1056,320,960,320,864,320C768,320,672,320,576,320C480,320,384,320,288,320C192,320,96,320,48,320L0,320Z'%3E%3C/path%3E%3C/svg%3E");
    background-size: cover;
    background-position: bottom;
}

nav {
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 20px 0;
    position: relative;
    z-index: 2;
}

.logo {
    display: flex;
    align-items: center;
}

.logo h1 {
    font-size: 24px;
    color: var(--light);
    margin-left: 10px;
}

.logo-icon {
    font-size: 28px;
    color: var(--accent);
}

.navbar ul {
    display: flex;
    list-style: none;
}

.navbar ul li {
    margin-right: 25px;
    position: relative;
}

.navbar ul li:last-child {
    margin-right: 0;
}

.navbar ul li a {
    text-decoration: none;
    font-size: 16px;
    color: var(--light);
    font-weight: 500;
    padding: 8px 5px;
    transition: all 0.3s ease;
    display: flex;
    align-items: center;
}

.navbar ul li a i {
    margin-right: 8px;
    font-size: 18px;
}

.navbar ul li a:hover {
    color: var(--accent);
}

.navbar ul li a::after {
    content: '';
    position: absolute;
    width: 0;
    height: 2px;
    bottom: 0;
    left: 0;
    background-color: var(--accent);
    transition: width 0.3s ease;
}

.navbar ul li a:hover::after {
    width: 100%;
}

/* Hero Section */
.hero {
    padding: 80px 0 100px;
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 40px;
    position: relative;
    z-index: 2;
}

.hero-content {
    flex: 1;
    display: flex;
    flex-direction: column;
    align-items: flex-start;
}

.hero-header {
    font-size: 3.2rem;
    font-weight: 800;
    color: var(--light);
    line-height: 1.2;
    margin-bottom: 20px;
}

.hero-desc {
    font-size: 1.2rem;
    color: var(--gray);
    margin-bottom: 30px;
    max-width: 90%;
}

.hero-btn {
    display: inline-block;
    padding: 14px 35px;
    border-radius: 8px;
    border: none;
    background: linear-gradient(to right, var(--accent) 0%, #e53e3e 100%);
    color: white;
    font-size: 1rem;
    font-weight: 600;
    text-transform: uppercase;
    letter-spacing: 1px;
    cursor: pointer;
    transition: all 0.3s ease;
    box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
    text-decoration: none;
}

.hero-btn:hover {
    transform: translateY(-3px);
    box-shadow: 0 7px 14px rgba(0, 0, 0, 0.2);
}

.hero-img {
    flex: 1;
    animation: float 5s ease-in-out infinite;
}

.hero-img img {
    width: 100%;
    border-radius: 10px;
    box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.1), 0 10px 10px -5px rgba(0, 0, 0, 0.04);
}

@keyframes float {
    0% { transform: translateY(0px); }
    50% { transform: translateY(-15px); }
    100% { transform: translateY(0px); }
}

/* Features Section */
.features {
    padding: 80px 0;
    background-color: white;
}

.section-header {
    text-align: center;
    margin-bottom: 50px;
}

.section-header h2 {
    font-size: 2.5rem;
    color: var(--primary);
    position: relative;
    display: inline-block;
    margin-bottom: 15px;
}

.section-header h2::after {
    content: '';
    position: absolute;
    width: 70px;
    height: 4px;
    background: var(--accent);
    bottom: -10px;
    left: 50%;
    transform: translateX(-50%);
    border-radius: 2px;
}

.section-header p {
    font-size: 1.1rem;
    color: var(--dark);
    max-width: 700px;
    margin: 0 auto;
}

.features-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
    gap: 30px;
}

.feature-card {
    background: white;
    border-radius: 12px;
    padding: 30px;
    text-align: center;
    box-shadow: 0 4px 6px rgba(0, 0, 0, 0.05);
    transition: all 0.3s ease;
    border: 1px solid var(--gray);
}

.feature-card:hover {
    transform: translateY(-10px);
    box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.1), 0 10px 10px -5px rgba(0, 0, 0, 0.04);
}

.feature-icon {
    width: 70px;
    height: 70px;
    background: linear-gradient(135deg, var(--secondary) 0%, var(--primary) 100%);
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    margin: 0 auto 20px;
    color: white;
    font-size: 28px;
}

.feature-card h3 {
    font-size: 1.4rem;
    margin-bottom: 15px;
    color: var(--primary);
}

.feature-card p {
    color: var(--dark);
    margin-bottom: 20px;
}

.feature-link {
    color: var(--secondary);
    text-decoration: none;
    font-weight: 600;
    display: inline-flex;
    align-items: center;
    transition: all 0.3s ease;
}

.feature-link i {
    margin-left: 5px;
    transition: transform 0.3s ease;
}

.feature-link:hover {
    color: var(--primary);
}

.feature-link:hover i {
    transform: translateX(5px);
}

/* Slogan Section */
.slogan {
    background: linear-gradient(to right, var(--primary) 0%, var(--primary-dark) 100%);
    padding: 100px 0;
    color: white;
    text-align: center;
    position: relative;
    overflow: hidden;
}

.slogan::before {
    content: '';
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    background: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 1440 320'%3E%3Cpath fill='%23ffffff' fill-opacity='0.1' d='M0,128L48,117.3C96,107,192,85,288,112C384,139,480,213,576,224C672,235,768,181,864,181.3C960,181,1056,235,1152,234.7C1248,235,1344,181,1392,154.7L1440,128L1440,0L1392,0C1344,0,1248,0,1152,0C1056,0,960,0,864,0C768,0,672,0,576,0C480,0,384,0,288,0C192,0,96,0,48,0L0,0Z'%3E%3C/path%3E%3C/svg%3E");
    background-size: cover;
    background-position: top;
}

.slogan-content {
    position: relative;
    z-index: 2;
    max-width: 800px;
    margin: 0 auto;
}

.slogan-text {
    font-size: 2rem;
    font-style: italic;
    line-height: 1.6;
    margin-bottom: 30px;
    position: relative;
}

.slogan-text::before, .slogan-text::after {
    content: '"';
    font-size: 4rem;
    color: rgba(255, 255, 255, 0.2);
    position: absolute;
}

.slogan-text::before {
    top: -30px;
    left: -40px;
}

.slogan-text::after {
    bottom: -60px;
    right: -40px;
}

.author {
    font-size: 1.2rem;
    font-weight: 600;
}

/* Emergency Alert */
.emergency-alert {
    background-color: var(--accent);
    color: white;
    padding: 15px 0;
    text-align: center;
}

.emergency-content {
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 15px;
}

.emergency-btn {
    background: white;
    color: var(--accent);
    border: none;
    padding: 10px 25px;
    border-radius: 5px;
    font-weight: 700;
    cursor: pointer;
    transition: all 0.3s ease;
}

.emergency-btn:hover {
    background: rgba(255, 255, 255, 0.9);
    transform: scale(1.05);
}

/* Footer */
.footer {
    background: var(--dark);
    color: white;
    padding: 40px 0 20px;
}

.footer-content {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
    gap: 40px;
    margin-bottom: 30px;
}

.footer-logo {
    margin-bottom: 20px;
    font-size: 1.8rem;
}

.footer-desc {
    margin-bottom: 20px;
    color: var(--gray);
}

.footer-heading {
    font-size: 1.2rem;
    margin-bottom: 20px;
    position: relative;
    padding-bottom: 10px;
}

.footer-heading::after {
    content: '';
    position: absolute;
    width: 40px;
    height: 3px;
    background: var(--accent);
    bottom: 0;
    left: 0;
}

.footer-links {
    list-style: none;
}

.footer-links li {
    margin-bottom: 12px;
}

.footer-links a {
    color: var(--gray);
    text-decoration: none;
    transition: all 0.3s ease;
    display: flex;
    align-items: center;
}

.footer-links a i {
    margin-right: 10px;
}

.footer-links a:hover {
    color: white;
    transform: translateX(5px);
}

.copyright {
    text-align: center;
    padding-top: 20px;
    border-top: 1px solid rgba(255, 255, 255, 0.1);
    color: var(--gray);
    font-size: 0.9rem;
}

/* Responsive Design */
@media (max-width: 992px) {
    .hero {
        flex-direction: column;
        text-align: center;
    }
    
    .hero-content {
        align-items: center;
    }
    
    .hero-header {
        font-size: 2.5rem;
    }
    
    .navbar ul {
        flex-wrap: wrap;
        justify-content: center;
    }
}

@media (max-width: 768px) {
    .hero-header {
        font-size: 2rem;
    }
    
    .section-header h2 {
        font-size: 2rem;
    }
    
    .slogan-text {
        font-size: 1.5rem;
    }
    
    nav {
        flex-direction: column;
    }
    
    .logo {
        margin-bottom: 15px;
    }
}

@media (max-width: 576px) {
    .hero-header {
        font-size: 1.8rem;
    }
    
    .hero-desc {
        font-size: 1rem;
    }
    
    .feature-card {
        padding: 20px;
    }
    
    .emergency-content {
        flex-direction: column;
    }
}
</style>
<body>
    
    <section class="header">
        <div class="container">
            <nav>
                <div class="logo">
                    <i class="fas fa-house-damage logo-icon"></i>
                    <h1>DISASTER MANAGEMENT</h1>
                </div>
                <div class="navbar">
                    <ul>
                        <li><a href="#"><i class="fas fa-home"></i>Home</a></li>
                        <li><a href="governmentlog.jsp"><i class="fas fa-landmark"></i>Government</a></li>
                        <li><a href="voluntlog.jsp"><i class="fas fa-hands-helping"></i>Volunteer</a></li>
                        <li><a href="shelterslog.jsp"><i class="fas fa-house-user"></i>Shelters</a></li>
                        <li><a href="medicallog.jsp"><i class="fas fa-first-aid"></i>Medical</a></li>
                    </ul>
                </div>
            </nav>

            <div class="hero">
                <div class="hero-content">
                    <div class="hero-header">Disaster Complaint System</div>
                    <p class="hero-desc">
                        Report disaster incidents quickly and efficiently to ensure rapid response from emergency services. Your timely report can save lives.
                    </p>
                    <a href="disastercomplaint.jsp" class="hero-btn">File a Complaint</a>
                </div>
                <div class="hero-img">
                    <img src="https://media.istockphoto.com/id/480471509/photo/search-and-rescue.jpg?s=612x612&w=0&k=20&c=F5xcCAAubQ1elcl5afjtaZsEvTFDVwGiFXeBvSf3QuI=" alt="Emergency Response Team">
                </div>
            </div>
        </div>
    </section>

    <section class="emergency-alert">
        <div class="container">
            <div class="emergency-content">
                <i class="fas fa-exclamation-triangle" style="font-size: 24px;"></i>
                <p style="margin: 0; font-weight: 600;">In case of immediate danger, call your local emergency number</p>
              <button class="emergency-btn" onclick="window.location.href='einfo.html'">Emergency Info</button>

            </div>
        </div>
    </section>

    <section class="features">
        <div class="container">
            <div class="section-header">
                <h2>Our Services</h2>
                <p>We provide comprehensive disaster management solutions to keep communities safe</p>
            </div>
            
            <div class="features-grid">
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-hands-helping"></i>
                    </div>
                    <h3>Volunteer Coordination</h3>
                    <p>Join our network of volunteers or request assistance during disaster situations.</p>
                    <a href="voluntlog.jsp" class="feature-link">Get involved <i class="fas fa-arrow-right"></i></a>
                </div>
                
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-landmark"></i>
                    </div>
                    <h3>Government Resources</h3>
                    <p>Access government advisories, resources, and official disaster declarations.</p>
                    <a href="governmentlog.jsp" class="feature-link">View resources <i class="fas fa-arrow-right"></i></a>
                </div>
                
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-house-user"></i>
                    </div>
                    <h3>Emergency Shelter</h3>
                    <p>Find safe shelters in your area or register your facility as an emergency shelter.</p>
                    <a href="shelterslog.jsp" class="feature-link">Find shelter <i class="fas fa-arrow-right"></i></a>
                </div>
                
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-first-aid"></i>
                    </div>
                    <h3>Medical Assistance</h3>
                    <p>Request medical help or find information about health services during disasters.</p>
                    <a href="medicallog.jsp" class="feature-link">Get help <i class="fas fa-arrow-right"></i></a>
                </div>
            </div>
        </div>
    </section>

    <section class="slogan">
        <div class="container">
            <div class="slogan-content">
                <p class="slogan-text">We cannot stop natural disasters but we can arm ourselves with knowledge: so many lives wouldn't have to be lost if there was enough disaster preparedness.</p>
                <p class="author">- Petra Nemcova</p>
            </div>
        </div>
    </section>

    <footer class="footer">
        <div class="container">
            <div class="footer-content">
                <div class="footer-about">
                    <div class="footer-logo">DISASTER MANAGEMENT SYSTEM</div>
                    <p class="footer-desc">Providing critical disaster management services and coordination to help communities prepare, respond, and recover from emergencies.</p>
                </div>
                
                <div class="footer-links">
                    <h3 class="footer-heading">Quick Links</h3>
                    <ul class="footer-links">
                        <li><a href="#"><i class="fas fa-angle-right"></i> Home</a></li>
                        <li><a href="voluntlog.jsp"><i class="fas fa-angle-right"></i> Volunteer</a></li>
                        <li><a href="governmentlog.jsp"><i class="fas fa-angle-right"></i> Government</a></li>
                        <li><a href="shelterslog.jsp"><i class="fas fa-angle-right"></i> Shelters</a></li>
                        <li><a href="medicallog.jsp"><i class="fas fa-angle-right"></i> Medical</a></li>
                    </ul>
                </div>
                
                <div class="footer-contact">
                    <h3 class="footer-heading">Contact Us</h3>
                    <ul class="footer-links">
                        <li><a href="#"><i class="fas fa-map-marker-alt"></i> Emergency Operations Center</a></li>
                        <li><a href="tel:+11234567890"><i class="fas fa-phone"></i> +1 (123) 456-7890</a></li>
                        <li><a href="mailto:info@disastermanagement.com"><i class="fas fa-envelope"></i> info@disastermanagement.com</a></li>
                    </ul>
                </div>
            </div>
            
            <div class="copyright">
                <p>&copy; 2025 Disaster Management System. All rights reserved.</p>
            </div>
        </div>
    </footer>

</body>
</html>