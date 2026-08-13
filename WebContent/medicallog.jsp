<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Medical Team Login</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&family=Montserrat:wght@400;500;600;700&display=swap" rel="stylesheet">
<style>
:root {
    --primary: #1a237e;
    --secondary: #283593;
    --accent: #3949ab;
    --medical: #1565c0;
    --light: #f8f9fa;
    --dark: #212529;
    --success: #28a745;
    --gradient: linear-gradient(135deg, var(--primary), var(--medical));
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
    background: linear-gradient(rgba(0,0,0,0.7), rgba(0,0,0,0.7)), url('https://images.unsplash.com/photo-1532938911079-1b06ac7ceec7?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1200&q=80') no-repeat center center fixed;
    background-size: cover;
    padding: 20px;
}

.login-container {
    width: 100%;
    max-width: 450px;
    background: rgba(255, 255, 255, 0.12);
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
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 10px;
}

.header p {
    color: rgba(255, 255, 255, 0.8);
    font-size: 14px;
}

.form-group {
    margin-bottom: 25px;
    position: relative;
}

.input-icon {
    position: relative;
}

.input-icon i {
    position: absolute;
    left: 15px;
    top: 50%;
    transform: translateY(-50%);
    color: var(--medical);
    font-size: 18px;
    z-index: 1;
}

.input-icon input,
.input-icon select {
    width: 100%;
    padding: 16px 15px 16px 45px;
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
    box-shadow: 0 0 0 3px rgba(25, 118, 210, 0.3);
}

.input-icon input::placeholder {
    color: #999;
}

.input-label {
    display: block;
    color: white;
    margin-bottom: 8px;
    font-size: 14px;
    font-weight: 500;
    display: flex;
    align-items: center;
    gap: 8px;
}

.login-btn {
    width: 100%;
    padding: 16px;
    background: var(--gradient);
    color: white;
    border: none;
    border-radius: 10px;
    font-size: 16px;
    font-weight: 600;
    cursor: pointer;
    transition: all 0.3s ease;
    margin-top: 10px;
    box-shadow: 0 4px 15px rgba(21, 101, 192, 0.4);
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 10px;
}

.login-btn:hover {
    transform: translateY(-3px);
    box-shadow: 0 8px 20px rgba(21, 101, 192, 0.5);
}

.login-btn:active {
    transform: translateY(0);
}

.register-link {
    text-align: center;
    margin-top: 25px;
    color: rgba(255, 255, 255, 0.8);
    font-size: 14px;
}

.register-link a {
    color: white;
    text-decoration: none;
    font-weight: 600;
    transition: all 0.3s ease;
    display: inline-flex;
    align-items: center;
    gap: 5px;
}

.register-link a:hover {
    text-decoration: underline;
    color: #bbdefb;
}

.divider {
    display: flex;
    align-items: center;
    margin: 25px 0;
    color: rgba(255, 255, 255, 0.7);
}

.divider::before,
.divider::after {
    content: "";
    flex: 1;
    height: 1px;
    background: rgba(255, 255, 255, 0.3);
}

.divider span {
    padding: 0 15px;
    font-size: 14px;
}

/* Custom select styling */
.input-icon select {
    appearance: none;
    -webkit-appearance: none;
    -moz-appearance: none;
    background-image: url("data:image/svg+xml;charset=UTF-8,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%231565c0' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3e%3cpolyline points='6 9 12 15 18 9'%3e%3c/polyline%3e%3c/svg%3e");
    background-repeat: no-repeat;
    background-position: right 15px center;
    background-size: 16px;
}

.input-icon select option {
    background: white;
    color: #333;
    padding: 10px;
}

/* Animation for form elements */
.form-group {
    animation: slideIn 0.5s ease forwards;
    opacity: 0;
}

.form-group:nth-child(1) { animation-delay: 0.1s; }
.form-group:nth-child(2) { animation-delay: 0.2s; }
.form-group:nth-child(3) { animation-delay: 0.3s; }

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

/* Responsive design */
@media (max-width: 576px) {
    .login-container {
        padding: 30px 25px;
    }
    
    .header h2 {
        font-size: 24px;
    }
    
    .input-icon input,
    .input-icon select {
        padding: 14px 15px 14px 40px;
    }
}

/* Pulse animation for medical icon */
@keyframes pulse {
    0% { transform: scale(1); }
    50% { transform: scale(1.05); }
    100% { transform: scale(1); }
}

.medical-icon {
    animation: pulse 2s infinite;
}

/* Password toggle */
.password-toggle {
    position: absolute;
    right: 15px;
    top: 50%;
    transform: translateY(-50%);
    color: #777;
    cursor: pointer;
    z-index: 2;
}

.password-toggle:hover {
    color: var(--medical);
}
</style>
</head>
<body>

<div class="login-container">
    <div class="header">
        <h2><i class="fas fa-hospital-medical medical-icon"></i> Medical Team Login</h2>
        <p>Access your medical emergency management dashboard</p>
    </div>
    
    <form action="medicallog" method="post">
        <div class="form-group">
            <label class="input-label"><i class="fas fa-id-badge"></i> Medical ID</label>
            <div class="input-icon">
                <i class="fas fa-user-md"></i>
                <input type="text" name="medicalid" placeholder="Enter your Medical ID" required>
            </div>
        </div>
        
        <div class="form-group">
            <label class="input-label"><i class="fas fa-map-marker-alt"></i> Zone</label>
            <div class="input-icon">
                <i class="fas fa-map-pin"></i>
                <select name="zone" required>
                    <option value="" disabled selected>Select your zone</option>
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
            <label class="input-label"><i class="fas fa-lock"></i> Password</label>
            <div class="input-icon">
                <i class="fas fa-key"></i>
                <input type="password" id="password" name="password" placeholder="Enter your password" required>
                <span class="password-toggle" id="passwordToggle">
                    <i class="fas fa-eye"></i>
                </span>
            </div>
        </div>
        
        <button type="submit" class="login-btn">
            <i class="fas fa-sign-in-alt"></i> Login
        </button>
    </form>
    
    <div class="divider">
        <span>OR</span>
    </div>
    
    <div class="register-link">
        <p>If you are not registered, <a href="medicalreg.jsp"><i class="fas fa-user-plus"></i> Sign Up Here</a></p>
    </div>
</div>

<script>
// Password visibility toggle
document.addEventListener('DOMContentLoaded', function() {
    const passwordInput = document.getElementById('password');
    const passwordToggle = document.getElementById('passwordToggle');
    const eyeIcon = passwordToggle.querySelector('i');
    
    passwordToggle.addEventListener('click', function() {
        if (passwordInput.type === 'password') {
            passwordInput.type = 'text';
            eyeIcon.classList.remove('fa-eye');
            eyeIcon.classList.add('fa-eye-slash');
        } else {
            passwordInput.type = 'password';
            eyeIcon.classList.remove('fa-eye-slash');
            eyeIcon.classList.add('fa-eye');
        }
    });
});
</script>
</body>
</html>