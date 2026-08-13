<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Shelter Team Login</title>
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
    background: linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)), url('images/shleterlog.jpg') no-repeat center center fixed;
    background-size: cover;
    padding: 20px;
}

.login-container {
    display: flex;
    justify-content: center;
    align-items: center;
    width: 100%;
    max-width: 1200px;
    border-radius: 20px;
    overflow: hidden;
    box-shadow: 0 15px 35px rgba(0, 0, 0, 0.5);
}

.login-left {
    flex: 1;
    background: var(--gradient);
    color: white;
    padding: 40px;
    display: flex;
    flex-direction: column;
    justify-content: center;
    align-items: center;
    text-align: center;
    min-height: 550px;
}

.login-left h1 {
    font-family: 'Montserrat', sans-serif;
    font-size: 2.5rem;
    margin-bottom: 20px;
    font-weight: 700;
}

.login-left p {
    font-size: 1.1rem;
    margin-bottom: 30px;
    opacity: 0.9;
}

.feature-list {
    text-align: left;
    margin-top: 30px;
    width: 100%;
    max-width: 350px;
}

.feature-item {
    display: flex;
    align-items: center;
    margin-bottom: 20px;
}

.feature-icon {
    width: 40px;
    height: 40px;
    background: rgba(255, 255, 255, 0.2);
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    margin-right: 15px;
    font-size: 18px;
}

.login-right {
    flex: 1;
    background: rgba(255, 255, 255, 0.95);
    backdrop-filter: blur(10px);
    padding: 40px;
    min-height: 550px;
    display: flex;
    flex-direction: column;
    justify-content: center;
}

.form-header {
    text-align: center;
    margin-bottom: 30px;
}

.form-header h2 {
    font-family: 'Montserrat', sans-serif;
    font-size: 2rem;
    color: var(--primary);
    margin-bottom: 10px;
}

.form-header p {
    color: #666;
}

.form-box {
    width: 100%;
}

.input-group {
    position: relative;
    margin-bottom: 25px;
}

.input-group i {
    position: absolute;
    left: 15px;
    top: 50%;
    transform: translateY(-50%);
    color: var(--primary);
    font-size: 18px;
    z-index: 1;
}

.input-group input,
.input-group select {
    width: 100%;
    padding: 15px 15px 15px 45px;
    border: 1px solid #ddd;
    border-radius: 8px;
    font-size: 16px;
    background: white;
    transition: all 0.3s ease;
    outline: none;
    color: #333;
}

.input-group input:focus,
.input-group select:focus {
    border-color: var(--accent);
    box-shadow: 0 0 0 3px rgba(0, 114, 255, 0.1);
}

.input-group input::placeholder {
    color: #aaa;
}

.input-group label {
    position: absolute;
    left: 45px;
    top: 15px;
    color: #999;
    font-size: 16px;
    pointer-events: none;
    transition: all 0.3s ease;
}

.input-group input:focus + label,
.input-group input:valid + label,
.input-group select:focus + label,
.input-group select:valid + label {
    top: -10px;
    left: 10px;
    font-size: 12px;
    background: white;
    padding: 0 8px;
    color: var(--accent);
}

.remember-forgot {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 25px;
    font-size: 14px;
}

.remember {
    display: flex;
    align-items: center;
}

.remember input {
    margin-right: 8px;
}

.forgot a {
    color: var(--accent);
    text-decoration: none;
    transition: color 0.3s ease;
}

.forgot a:hover {
    color: var(--primary);
    text-decoration: underline;
}

.login-btn {
    width: 100%;
    padding: 15px;
    background: var(--gradient);
    color: white;
    border: none;
    border-radius: 8px;
    font-size: 16px;
    font-weight: 600;
    cursor: pointer;
    transition: all 0.3s ease;
    box-shadow: 0 4px 15px rgba(30, 60, 114, 0.3);
}

.login-btn:hover {
    transform: translateY(-3px);
    box-shadow: 0 8px 20px rgba(30, 60, 114, 0.4);
}

.login-btn:active {
    transform: translateY(0);
}

.register-link {
    text-align: center;
    margin-top: 25px;
    font-size: 14px;
    color: #666;
}

.register-link a {
    color: var(--accent);
    text-decoration: none;
    font-weight: 600;
    transition: color 0.3s ease;
}

.register-link a:hover {
    color: var(--primary);
    text-decoration: underline;
}

/* Responsive design */
@media (max-width: 992px) {
    .login-container {
        flex-direction: column;
        max-width: 500px;
    }
    
    .login-left, .login-right {
        width: 100%;
    }
    
    .login-left {
        min-height: auto;
        padding: 30px 20px;
    }
    
    .login-right {
        padding: 30px 20px;
    }
}

@media (max-width: 576px) {
    body {
        padding: 10px;
    }
    
    .login-left h1 {
        font-size: 2rem;
    }
    
    .form-header h2 {
        font-size: 1.7rem;
    }
    
    .remember-forgot {
        flex-direction: column;
        align-items: flex-start;
        gap: 10px;
    }
    
    .forgot {
        align-self: flex-end;
    }
}

/* Animation for form elements */
@keyframes fadeIn {
    from {
        opacity: 0;
        transform: translateY(20px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

.form-box > * {
    animation: fadeIn 0.5s ease forwards;
}

.form-box > *:nth-child(1) { animation-delay: 0.1s; }
.form-box > *:nth-child(2) { animation-delay: 0.2s; }
.form-box > *:nth-child(3) { animation-delay: 0.3s; }
.form-box > *:nth-child(4) { animation-delay: 0.4s; }
.form-box > *:nth-child(5) { animation-delay: 0.5s; }
.form-box > *:nth-child(6) { animation-delay: 0.6s; }

/* Custom select styling */
.input-group select {
    appearance: none;
    -webkit-appearance: none;
    -moz-appearance: none;
    background-image: url("data:image/svg+xml;charset=UTF-8,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%231e3c72' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3e%3cpolyline points='6 9 12 15 18 9'%3e%3c/polyline%3e%3c/svg%3e");
    background-repeat: no-repeat;
    background-position: right 15px center;
    background-size: 16px;
}

.input-group select option {
    background: white;
    color: #333;
    padding: 10px;
}
</style>
</head>
<body>

<div class="login-container">
    <div class="login-left">
        <h1>Shelter Management System</h1>
        <p>Access your shelter management dashboard to coordinate disaster response efforts</p>
        
        <div class="feature-list">
            <div class="feature-item">
                <div class="feature-icon">
                    <i class="fas fa-users"></i>
                </div>
                <div>
                    <h3>Manage Shelter Operations</h3>
                    <p>Coordinate resources and personnel efficiently</p>
                </div>
            </div>
            
            <div class="feature-item">
                <div class="feature-icon">
                    <i class="fas fa-map-marker-alt"></i>
                </div>
                <div>
                    <h3>Location-Based Access</h3>
                    <p>Access data specific to your assigned location</p>
                </div>
            </div>
            
            <div class="feature-item">
                <div class="feature-icon">
                    <i class="fas fa-shield-alt"></i>
                </div>
                <div>
                    <h3>Secure Login</h3>
                    <p>Your data is protected with advanced security</p>
                </div>
            </div>
        </div>
    </div>
    
    <div class="login-right">
        <div class="form-header">
            <h2>Shelter Team Login</h2>
            <p>Enter your credentials to access the system</p>
        </div>
        
        <div class="form-box">
            <form action="governseltlog" method="post">
                <div class="input-group">
                    <i class="fas fa-user"></i>
                    <input type="text" name="shelterid" required>
                    <label>Shelter ID</label>
                </div>
                
                <div class="input-group">
                    <i class="fas fa-map-marker-alt"></i>
                    <select name="location" required>
                        <option value="" disabled selected></option>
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
                    <label>Location</label>
                </div>
                
                <div class="input-group">
                    <i class="fas fa-lock"></i>
                    <input type="password" name="password" required>
                    <label>Password</label>
                </div>
                
             <!--    <div class="remember-forgot">
                    <div class="remember">
                        <input type="checkbox" id="remember">
                        <label for="remember">Remember me</label>
                    </div>
                    <div class="forgot">
                        <a href="#">Forgot Password?</a>
                    </div>
                </div> -->
                
                <button type="submit" class="login-btn">Login</button>
                
                <div class="register-link">
                    <p>Don't have an account? <a href="shelterreg.jsp">Sign Up</a></p>
                </div>
            </form>
        </div>
    </div>
</div>

</body>
</html>