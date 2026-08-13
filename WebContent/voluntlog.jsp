<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="ISO-8859-1">
    <title>Volunteer | Login</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
</head>
<style>
    :root {
        --primary: #4f46e5;
        --primary-dark: #4338ca;
        --secondary: #10b981;
        --accent: #f97316;
        --light: #f9fafb;
        --dark: #1f2937;
        --gray: #6b7280;
        --light-gray: #e5e7eb;
    }
    
    * {
        font-family: 'Poppins', sans-serif;
    }
    
    body {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        min-height: 100vh;
        display: flex;
        align-items: center;
        justify-content: center;
        position: relative;
        overflow: hidden;
    }
    
    body::before {
        content: '';
        position: absolute;
        width: 100%;
        height: 100%;
        background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 1440 320'%3E%3Cpath fill='%23ffffff' fill-opacity='0.1' d='M0,128L48,117.3C96,107,192,85,288,112C384,139,480,213,576,224C672,235,768,181,864,160C960,139,1056,149,1152,165.3C1248,181,1344,203,1392,213.3L1440,224L1440,320L1392,320C1344,320,1248,320,1152,320C1056,320,960,320,864,320C768,320,672,320,576,320C480,320,384,320,288,320C192,320,96,320,48,320L0,320Z'%3E%3C/path%3E%3C/svg%3E");
        background-size: cover;
        background-position: bottom;
        opacity: 0.2;
    }
    
    .form-container {
        background: rgba(255, 255, 255, 0.95);
        backdrop-filter: blur(10px);
        border-radius: 16px;
        box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.25);
        overflow: hidden;
        transition: all 0.3s ease;
    }
    
    .form-container:hover {
        transform: translateY(-5px);
        box-shadow: 0 35px 60px -12px rgba(0, 0, 0, 0.3);
    }
    
    .input-field {
        transition: all 0.3s ease;
        border: 2px solid #e5e7eb;
    }
    
    .input-field:focus {
        border-color: var(--primary);
        box-shadow: 0 0 0 3px rgba(79, 70, 229, 0.2);
    }
    
    .btn-login {
        background: linear-gradient(135deg, var(--primary) 0%, var(--primary-dark) 100%);
        transition: all 0.3s ease;
        position: relative;
        overflow: hidden;
    }
    
    .btn-login:hover {
        background: linear-gradient(135deg, var(--primary-dark) 0%, var(--primary) 100%);
        transform: translateY(-2px);
        box-shadow: 0 10px 25px -5px rgba(79, 70, 229, 0.4);
    }
    
    .btn-login:active {
        transform: translateY(0);
    }
    
    .btn-login::after {
        content: '';
        position: absolute;
        width: 30px;
        height: 300px;
        background: rgba(255, 255, 255, 0.3);
        transform: rotate(45deg);
        left: -100px;
        top: -50px;
        animation: shine 3s infinite;
    }
    
    @keyframes shine {
        0% { left: -100px; }
        20% { left: 120%; }
        100% { left: 120%; }
    }
    
    .floating-label {
        position: relative;
        margin-bottom: 20px;
    }
    
    .floating-label label {
        position: absolute;
        top: 18px;
        left: 15px;
        color: var(--gray);
        pointer-events: none;
        transition: 0.3s ease all;
    }
    
    .floating-label input:focus ~ label,
    .floating-label input:not(:placeholder-shown) ~ label {
        top: -10px;
        left: 10px;
        font-size: 12px;
        background: white;
        padding: 0 8px;
        color: var(--primary);
    }
    
    .social-login {
        display: flex;
        justify-content: center;
        gap: 16px;
        margin-top: 20px;
    }
    
    .social-btn {
        width: 45px;
        height: 45px;
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        color: white;
        transition: all 0.3s ease;
    }
    
    .social-btn:hover {
        transform: translateY(-3px);
        box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
    }
    
    .facebook { background: #3b5998; }
    .google { background: #dd4b39; }
    .twitter { background: #1da1f2; }
    
    .divider {
        display: flex;
        align-items: center;
        margin: 25px 0;
    }
    
    .divider::before,
    .divider::after {
        content: '';
        flex: 1;
        height: 1px;
        background: var(--light-gray);
    }
    
    .divider span {
        padding: 0 15px;
        color: var(--gray);
        font-size: 14px;
    }
    
    .pulse {
        animation: pulse 2s infinite;
    }
    
    @keyframes pulse {
        0% { transform: scale(1); }
        50% { transform: scale(1.05); }
        100% { transform: scale(1); }
    }
</style>
<body>

<form method="post" action="volunterlog">
    <div class="form-container p-8 max-w-md w-full mx-4">
        <div class="text-center mb-8">
            <div class="inline-block p-4 rounded-full bg-indigo-50 mb-4 pulse">
                <i class="fas fa-hands-helping text-4xl text-indigo-600"></i>
            </div>
            <h1 class="text-3xl font-bold text-gray-800 mb-2">Welcome Back</h1>
            <p class="text-gray-600">Sign in to continue your volunteer journey</p>
        </div>
        
        <div class="space-y-6">
            <div class="floating-label">
                <input id="vemail" name="vemail" type="email" placeholder=" " 
                       class="input-field rounded-lg w-full p-4 focus:outline-none"/>
                <label for="vemail"><i class="far fa-envelope mr-2"></i>Email Address</label>
            </div>
            
            <div class="floating-label">
                <input id="vpass" name="vpass" type="password" placeholder=" " 
                       class="input-field rounded-lg w-full p-4 focus:outline-none"/>
                <label for="vpass"><i class="fas fa-lock mr-2"></i>Password</label>
            </div>
            
           <!--  <div class="flex justify-between items-center">
                <div class="flex items-center">
                    <input id="remember" type="checkbox" class="h-4 w-4 text-indigo-600 focus:ring-indigo-500 border-gray-300 rounded">
                    <label for="remember" class="ml-2 block text-sm text-gray-700">Remember me</label>
                </div>
                <a href="#" class="text-sm text-indigo-600 hover:text-indigo-500 transition">Forgot password?</a>
            </div> -->
            
            <button type="submit" class="btn-login text-white font-medium rounded-lg py-4 px-4 w-full text-lg">
                <i class="fas fa-sign-in-alt mr-2"></i>Sign In
            </button>
            
            <div class="divider">
                <span>Or continue with</span>
            </div>
            
           <!--  <div class="social-login">
                <a href="#" class="social-btn facebook">
                    <i class="fab fa-facebook-f"></i>
                </a>
                <a href="#" class="social-btn google">
                    <i class="fab fa-google"></i>
                </a>
                <a href="#" class="social-btn twitter">
                    <i class="fab fa-twitter"></i>
                </a>
            </div> -->
        </div>
        
        <p class="mt-8 text-center text-gray-600">
            Don't have an account? 
            <a href="voluntreg.jsp" class="text-indigo-600 font-semibold hover:text-indigo-500 transition">
                Sign Up <i class="fas fa-arrow-right ml-1 text-xs"></i>
            </a>
        </p>
    </div>
</form>

</body>
</html>