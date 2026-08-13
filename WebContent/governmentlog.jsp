<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Government Portal | Secure Login</title>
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
    --danger: #dc3545;
    --gradient: linear-gradient(135deg, var(--primary), var(--secondary));
}
body {
    font-family: 'Poppins', sans-serif;
    height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    background: var(--gradient);
    overflow: hidden;
    position: relative;
}

/* Background elements */
.bg-shapes {
    position: absolute;
    width: 100%;
    height: 100%;
    z-index: 0;
    overflow: hidden;
}
.shape {
    position: absolute;
    border-radius: 50%;
    background: rgba(255, 255, 255, 0.05);
}
.shape-1 {
    width: 400px;
    height: 400px;
    top: -150px;
    left: -150px;
}
.shape-2 {
    width: 300px;
    height: 300px;
    bottom: -100px;
    right: -100px;
}
.shape-3 {
    width: 200px;
    height: 200px;
    top: 40%;
    right: 20%;
}

/* Security badge */
.security-badge {
    position: absolute;
    top: 20px;
    right: 20px;
    display: flex;
    align-items: center;
    background: rgba(255, 255, 255, 0.15);
    padding: 8px 15px;
    border-radius: 20px;
    color: white;
    font-size: 14px;
    z-index: 2;
}
.security-badge i {
    margin-right: 8px;
    color: var(--success);
}

/* Container & Card */
.container {
    display: flex;
    justify-content: center;
    align-items: center;
    width: 100%;
    padding: 20px;
    position: relative;
    z-index: 1;
}
.card {
    width: 420px;
    background: rgba(255, 255, 255, 0.15);
    backdrop-filter: blur(20px);
    border-radius: 25px;
    padding: 50px 40px;
    box-shadow: 0 15px 35px rgba(0, 0, 0, 0.3);
    border: 1px solid rgba(255, 255, 255, 0.2);
    transition: transform 0.3s ease, box-shadow 0.3s ease;
    position: relative;
    overflow: hidden;
}
.card::before {
    content: '';
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    height: 5px;
    background: var(--gradient);
}
.card:hover {
    transform: translateY(-8px);
    box-shadow: 0 20px 45px rgba(0, 0, 0, 0.35);
}

/* Header */
.header {
    text-align: center;
    margin-bottom: 35px;
}
.logo {
    width: 70px;
    height: 70px;
    background: rgba(255, 255, 255, 0.2);
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    margin: 0 auto 15px;
    color: white;
    font-size: 28px;
    border: 2px solid rgba(255, 255, 255, 0.3);
}
h2 {
    font-family: 'Montserrat', sans-serif;
    font-size: 28px;
    font-weight: 700;
    margin-bottom: 8px;
    color: white;
    letter-spacing: 0.5px;
}
.subtitle {
    color: rgba(255, 255, 255, 0.8);
    font-size: 15px;
}

/* Form Elements */
form {
    display: flex;
    flex-direction: column;
}
.input-group {
    position: relative;
    margin-bottom: 25px;
}
label {
    display: block;
    font-weight: 600;
    color: #ffffff;
    margin-bottom: 8px;
    font-size: 14px;
}
.input-with-icon {
    position: relative;
}
.input-with-icon i {
    position: absolute;
    left: 16px;
    top: 50%;
    transform: translateY(-50%);
    color: rgba(255, 255, 255, 0.7);
    font-size: 16px;
}
input {
    width: 100%;
    padding: 14px 16px 14px 45px;
    border: none;
    border-radius: 12px;
    outline: none;
    font-size: 15px;
    background: rgba(255, 255, 255, 0.2);
    color: #fff;
    transition: all 0.3s ease;
    border: 1px solid rgba(255, 255, 255, 0.1);
}
input::placeholder {
    color: rgba(255, 255, 255, 0.6);
}
input:focus {
    background: rgba(255, 255, 255, 0.25);
    box-shadow: 0 0 15px rgba(0, 198, 255, 0.4);
    border-color: rgba(255, 255, 255, 0.3);
}
.toggle-password {
    position: absolute;
    right: 15px;
    top: 50%;
    transform: translateY(-50%);
    background: none;
    border: none;
    color: rgba(255, 255, 255, 0.7);
    cursor: pointer;
    font-size: 16px;
}

/* Options Row */
.options-row {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 25px;
    font-size: 14px;
}
.remember-me {
    display: flex;
    align-items: center;
}
.remember-me input {
    width: auto;
    margin-right: 8px;
}
.remember-me label {
    margin-bottom: 0;
    color: rgba(255, 255, 255, 0.9);
}
.forgot-password {
    color: #00c6ff;
    text-decoration: none;
    transition: all 0.3s ease;
}
.forgot-password:hover {
    text-decoration: underline;
    color: #fff;
}

/* Button */
button {
    padding: 15px;
    background: linear-gradient(90deg, #00c6ff, #0072ff);
    color: #fff;
    font-size: 16px;
    font-weight: 600;
    border: none;
    border-radius: 12px;
    cursor: pointer;
    transition: all 0.3s ease;
    letter-spacing: 0.5px;
    margin-top: 10px;
    position: relative;
    overflow: hidden;
}
button::before {
    content: '';
    position: absolute;
    top: 0;
    left: -100%;
    width: 100%;
    height: 100%;
    background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);
    transition: all 0.5s ease;
}
button:hover {
    transform: translateY(-3px);
    box-shadow: 0 8px 20px rgba(0, 114, 255, 0.5);
}
button:hover::before {
    left: 100%;
}

/* Footer Links */
.footer-links {
    text-align: center;
    margin-top: 30px;
    padding-top: 20px;
    border-top: 1px solid rgba(255, 255, 255, 0.1);
}
.footer-links p {
    color: rgba(255, 255, 255, 0.7);
    font-size: 14px;
    margin-bottom: 10px;
}
.footer-links a {
    color: #00c6ff;
    text-decoration: none;
    margin: 0 10px;
    transition: all 0.3s ease;
}
.footer-links a:hover {
    color: #fff;
    text-decoration: underline;
}

/* Responsive */
@media (max-width: 480px) {
    .card {
        width: 90%;
        padding: 40px 25px;
    }
    .options-row {
        flex-direction: column;
        align-items: flex-start;
        gap: 10px;
    }
    .security-badge {
        top: 10px;
        right: 10px;
        font-size: 12px;
    }
}

/* Animation for subtle background movement */
@keyframes float {
    0%, 100% { transform: translateY(0) rotate(0deg); }
    50% { transform: translateY(-20px) rotate(5deg); }
}
.shape {
    animation: float 15s ease-in-out infinite;
}
.shape-2 {
    animation-delay: 5s;
}
.shape-3 {
    animation-delay: 10s;
}
</style>
</head>
<body>
<div class="bg-shapes">
    <div class="shape shape-1"></div>
    <div class="shape shape-2"></div>
    <div class="shape shape-3"></div>
</div>

<div class="security-badge">
    <i class="fas fa-shield-alt"></i>
    <span>Secure Government Portal</span>
</div>

<div class="container">
  <div class="card">
    <div class="header">
        <div class="logo">
            <i class="fas fa-landmark"></i>
        </div>
        <h2>Government Portal</h2>
        <p class="subtitle">Secure Login for Authorized Personnel</p>
    </div>
    
    <form action="governlog" method="post">
      <div class="input-group">
        <label for="username">Username</label>
        <div class="input-with-icon">
            <i class="fas fa-user"></i>
            <input type="text" id="username" name="username" placeholder="Enter your government ID" required>
        </div>
      </div>

      <div class="input-group">
        <label for="password">Password</label>
        <div class="input-with-icon">
            <i class="fas fa-lock"></i>
            <input type="password" id="password" name="password" placeholder="Enter your secure password" required>
            <button type="button" class="toggle-password" id="togglePassword">
                <i class="fas fa-eye"></i>
            </button>
        </div>
      </div>

    <!--   <div class="options-row">
        <div class="remember-me">
            <input type="checkbox" id="remember" name="remember">
            <label for="remember">Remember me</label>
        </div>
        <a href="#" class="forgot-password">Forgot Password?</a>
      </div> -->

      <button type="submit">
        <i class="fas fa-lock-open"></i> Secure Login
      </button>
    </form>
    
   <!--  <div class="footer-links">
        <p>New government employee? <a href="#">Request Access</a></p>
        <div>
            <a href="#">Help Center</a>
            <a href="#">Privacy Policy</a>
            <a href="#">Terms of Use</a>
        </div>
    </div> -->
  </div>
</div>

<script>
document.addEventListener('DOMContentLoaded', function() {
    // Toggle password visibility
    const togglePassword = document.getElementById('togglePassword');
    const passwordInput = document.getElementById('password');
    
    togglePassword.addEventListener('click', function() {
        const type = passwordInput.getAttribute('type') === 'password' ? 'text' : 'password';
        passwordInput.setAttribute('type', type);
        
        // Toggle eye icon
        const eyeIcon = this.querySelector('i');
        eyeIcon.classList.toggle('fa-eye');
        eyeIcon.classList.toggle('fa-eye-slash');
    });
    
    // Form validation
    const loginForm = document.querySelector('form');
    loginForm.addEventListener('submit', function(e) {
        const username = document.getElementById('username').value.trim();
        const password = document.getElementById('password').value.trim();
        
        if (!username || !password) {
            e.preventDefault();
            alert('Please fill in all required fields.');
            return false;
        }
    });
});
</script>
</body>
</html>