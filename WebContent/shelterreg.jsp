<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Shelter Registration</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&family=Montserrat:wght@400;500;600;700&display=swap" rel="stylesheet">
<style>
:root {
    --primary: #1e3c72;
    --secondary: #2a5298;
    --accent: #0072ff;
    --light: #f8f9fa;
    --dark: #212529;
    --success: #28a745;
    --gradient: linear-gradient(135deg, var(--primary), var(--secondary));
}

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Poppins', sans-serif;
}

body {
    display: flex;
    justify-content: center;
    align-items: center;
    min-height: 100vh;
    background: linear-gradient(rgba(0,0,0,0.7), rgba(0,0,0,0.7)), url('images/governlog.jpg') no-repeat center center fixed;
    background-size: cover;
    padding: 20px;
}

.register-container {
    width: 100%;
    max-width: 450px;
    background: rgba(255, 255, 255, 0.15);
    backdrop-filter: blur(12px);
    border-radius: 20px;
    padding: 40px 35px;
    box-shadow: 0 15px 35px rgba(0, 0, 0, 0.3);
    border: 1px solid rgba(255, 255, 255, 0.2);
    animation: fadeIn 0.8s ease;
}

@keyframes fadeIn {
    from {
        opacity: 0;
        transform: translateY(-20px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

.header {
    text-align: center;
    margin-bottom: 30px;
}

.header h2 {
    font-family: 'Montserrat', sans-serif;
    color: white;
    font-size: 28px;
    margin-bottom: 10px;
    font-weight: 700;
    text-shadow: 0 2px 4px rgba(0, 0, 0, 0.3);
}

.header p {
    color: rgba(255, 255, 255, 0.8);
    font-size: 14px;
}

.form-group {
    margin-bottom: 20px;
    position: relative;
}

.form-group label {
    display: block;
    color: white;
    margin-bottom: 8px;
    font-size: 14px;
    font-weight: 500;
}

.input-icon {
    position: relative;
}

.input-icon i {
    position: absolute;
    left: 15px;
    top: 50%;
    transform: translateY(-50%);
    color: var(--primary);
    font-size: 16px;
    z-index: 1;
}

.input-icon input,
.input-icon select {
    width: 100%;
    padding: 14px 15px 14px 45px;
    border: none;
    border-radius: 10px;
    font-size: 15px;
    background: rgba(255, 255, 255, 0.9);
    transition: all 0.3s ease;
    outline: none;
    color: #333;
    box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
}

.input-icon input:focus,
.input-icon select:focus {
    background: white;
    box-shadow: 0 0 0 3px rgba(0, 114, 255, 0.3);
}

.input-icon input::placeholder {
    color: #999;
}

.generated-id {
    background-color: #e8f4ff !important;
    color: var(--primary) !important;
    font-weight: 600;
}

.register-btn {
    width: 100%;
    padding: 15px;
    background: var(--gradient);
    color: white;
    border: none;
    border-radius: 10px;
    font-size: 16px;
    font-weight: 600;
    cursor: pointer;
    transition: all 0.3s ease;
    margin-top: 10px;
    box-shadow: 0 4px 15px rgba(30, 60, 114, 0.4);
}

.register-btn:hover {
    transform: translateY(-3px);
    box-shadow: 0 8px 20px rgba(30, 60, 114, 0.5);
}

.register-btn:active {
    transform: translateY(0);
}

.login-link {
    text-align: center;
    margin-top: 25px;
    color: rgba(255, 255, 255, 0.8);
    font-size: 14px;
}

.login-link a {
    color: white;
    text-decoration: none;
    font-weight: 600;
    transition: all 0.3s ease;
    display: inline-flex;
    align-items: center;
    gap: 5px;
}

.login-link a:hover {
    text-decoration: underline;
    color: #a8d1ff;
}

/* Custom select styling */
.input-icon select {
    appearance: none;
    -webkit-appearance: none;
    -moz-appearance: none;
    background-image: url("data:image/svg+xml;charset=UTF-8,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%231e3c72' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3e%3cpolyline points='6 9 12 15 18 9'%3e%3c/polyline%3e%3c/svg%3e");
    background-repeat: no-repeat;
    background-position: right 15px center;
    background-size: 16px;
}

.input-icon select option {
    background: white;
    color: #333;
    padding: 10px;
}

/* Password strength indicator */
.password-strength {
    height: 5px;
    background: #eee;
    border-radius: 3px;
    margin-top: 8px;
    overflow: hidden;
    display: none;
}

.password-strength-bar {
    height: 100%;
    width: 0;
    border-radius: 3px;
    transition: width 0.3s ease;
}

/* Responsive design */
@media (max-width: 576px) {
    .register-container {
        padding: 30px 25px;
    }
    
    .header h2 {
        font-size: 24px;
    }
    
    .input-icon input,
    .input-icon select {
        padding: 12px 15px 12px 40px;
    }
}

/* Animation for form elements */
.form-group {
    animation: slideIn 0.5s ease forwards;
    opacity: 0;
}

.form-group:nth-child(1) { animation-delay: 0.1s; }
.form-group:nth-child(2) { animation-delay: 0.2s; }
.form-group:nth-child(3) { animation-delay: 0.3s; }
.form-group:nth-child(4) { animation-delay: 0.4s; }
.form-group:nth-child(5) { animation-delay: 0.5s; }

@keyframes slideIn {
    from {
        opacity: 0;
        transform: translateX(-20px);
    }
    to {
        opacity: 1;
        transform: translateX(0);
    }
}

/* Tooltip for generated ID */
.tooltip {
    position: relative;
    display: inline-block;
    width: 100%;
}

.tooltip .tooltiptext {
    visibility: hidden;
    width: 140px;
    background-color: #555;
    color: #fff;
    text-align: center;
    border-radius: 6px;
    padding: 5px;
    position: absolute;
    z-index: 1;
    bottom: 125%;
    left: 50%;
    margin-left: -70px;
    opacity: 0;
    transition: opacity 0.3s;
    font-size: 12px;
}

.tooltip .tooltiptext::after {
    content: "";
    position: absolute;
    top: 100%;
    left: 50%;
    margin-left: -5px;
    border-width: 5px;
    border-style: solid;
    border-color: #555 transparent transparent transparent;
}

.tooltip:hover .tooltiptext {
    visibility: visible;
    opacity: 1;
}
</style>
</head>

<%
Random rand = new Random();
int n = rand.nextInt(90000) + 10000;
%>

<body>
<div class="register-container">
    <div class="header">
        <h2><i class="fas fa-home"></i> Shelter Registration</h2>
        <p>Register your shelter to help during disasters</p>
    </div>
    
    <form action="governselterreg" method="post">
        <div class="form-group">
            <label for="id">Shelter ID</label>
            <div class="input-icon tooltip">
                <i class="fas fa-id-card"></i>
                <input type="text" id="id" name="id" value="S<%=n%>" class="generated-id" readonly>
                <span class="tooltiptext">Automatically generated ID</span>
            </div>
        </div>
        
        <div class="form-group">
            <label for="location">Location</label>
            <div class="input-icon">
                <i class="fas fa-map-marker-alt"></i>
                <select id="location" name="location" required>
                    <option value="" disabled selected>Select your location</option>
                    <option value="Ambattur">Ambattur</option>
                    <option value="Perambur">Perambur</option>
                    <option value="Saidapet">Saidapet</option>
                    <option value="Avadi">Avadi</option>
                    <option value="Madipakkam">Madipakkam</option>
                    <option value="Chengalpattu">Chengalpattu</option>
                    <option value="Madhavaram">Madhavaram</option>
                    <option value="Anna Nagar">Anna Nagar</option>
                    <option value="Nungambakkam">Nungambakkam</option>
                    <option value="Tondiarpet">Tondiarpet</option>
                    <option value="Gopalapuram">Gopalapuram</option>
                    <option value="Adyar">Adyar</option>
                    <option value="Ayanavaram">Ayanavaram</option>
                    <option value="Nandanam">Nandanam</option>
                    <option value="Karapakkam">Karapakkam</option>
                </select>
            </div>
        </div>
        
        <div class="form-group">
            <label for="seats">Number of Seats</label>
            <div class="input-icon">
                <i class="fas fa-chair"></i>
                <input type="number" id="seats" name="seats" placeholder="Enter number of available seats" required min="1">
            </div>
        </div>
        
        <div class="form-group">
            <label for="password">Password</label>
            <div class="input-icon">
                <i class="fas fa-lock"></i>
                <input type="password" id="password" name="password" placeholder="Create a secure password" required>
            </div>
            <div class="password-strength">
                <div class="password-strength-bar"></div>
            </div>
        </div>
        
        <button type="submit" class="register-btn">
            <i class="fas fa-user-plus"></i> Register Shelter
        </button>
        
        <div class="login-link">
            Already have an account? <a href="shelterlog.jsp"><i class="fas fa-sign-in-alt"></i> Login here</a>
        </div>
    </form>
</div>

<script>
// Password strength indicator
document.addEventListener('DOMContentLoaded', function() {
    const passwordInput = document.getElementById('password');
    const strengthBar = document.querySelector('.password-strength-bar');
    const strengthContainer = document.querySelector('.password-strength');
    
    passwordInput.addEventListener('focus', function() {
        strengthContainer.style.display = 'block';
    });
    
    passwordInput.addEventListener('input', function() {
        const password = passwordInput.value;
        let strength = 0;
        
        // Check password strength
        if (password.length > 5) strength += 25;
        if (password.length > 8) strength += 25;
        if (/[A-Z]/.test(password)) strength += 25;
        if (/[0-9]/.test(password)) strength += 25;
        
        // Update strength bar
        strengthBar.style.width = strength + '%';
        
        // Change color based on strength
        if (strength < 50) {
            strengthBar.style.background = '#e74c3c'; // Red
        } else if (strength < 75) {
            strengthBar.style.background = '#f39c12'; // Orange
        } else {
            strengthBar.style.background = '#2ecc71'; // Green
        }
    });
});
</script>
</body>
</html>