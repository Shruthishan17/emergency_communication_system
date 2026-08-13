<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@page import="java.util.*" %>
     
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Medical Team Registration</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
</head>
<style>
    :root {
        --primary: #2A6CCB;
        --primary-dark: #1a5bb9;
        --secondary: #38B6FF;
        --accent: #FF6B6B;
        --light: #F8FAFC;
        --dark: #1E293B;
        --gray: #64748B;
        --success: #10B981;
        --border: #E2E8F0;
        --card-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -2px rgba(0, 0, 0, 0.05);
    }
    
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }
    
    body {
        font-family: 'Poppins', sans-serif;
        background: linear-gradient(135deg, #f5f7fa 0%, #e4e8f0 100%);
        color: var(--dark);
        min-height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        padding: 20px;
    }
    
    .container {
        width: 100%;
        max-width: 500px;
        background: white;
        border-radius: 16px;
        overflow: hidden;
        box-shadow: var(--card-shadow);
        animation: fadeIn 0.5s ease-out;
    }
    
    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(20px); }
        to { opacity: 1; transform: translateY(0); }
    }
    
    .header {
        background: linear-gradient(120deg, var(--primary), var(--secondary));
        color: white;
        padding: 25px 30px;
        text-align: center;
    }
    
    .header h1 {
        font-weight: 600;
        font-size: 24px;
        margin-bottom: 5px;
    }
    
    .header p {
        font-size: 14px;
        opacity: 0.9;
    }
    
    .form-body {
        padding: 30px;
    }
    
    .form-group {
        margin-bottom: 20px;
    }
    
    .form-group label {
        display: block;
        font-size: 14px;
        font-weight: 500;
        margin-bottom: 8px;
        color: var(--dark);
    }
    
    .input-icon {
        position: relative;
    }
    
    .input-icon i {
        position: absolute;
        left: 15px;
        top: 50%;
        transform: translateY(-50%);
        color: var(--gray);
        font-size: 16px;
    }
    
    input[type="text"], input[type="password"], select {
        width: 100%;
        padding: 12px 15px 12px 45px;
        border: 1px solid var(--border);
        border-radius: 10px;
        font-family: 'Poppins', sans-serif;
        font-size: 15px;
        transition: all 0.3s;
        background-color: var(--light);
    }
    
    input[type="text"]:focus, input[type="password"]:focus, select:focus {
        outline: none;
        border-color: var(--primary);
        box-shadow: 0 0 0 3px rgba(42, 108, 203, 0.2);
    }
    
    .medical-id-container {
        background-color: #EBF5FF;
        padding: 15px;
        border-radius: 10px;
        margin-bottom: 20px;
        display: flex;
        align-items: center;
        border-left: 4px solid var(--primary);
    }
    
    .medical-id-container i {
        font-size: 24px;
        color: var(--primary);
        margin-right: 15px;
    }
    
    .medical-id-text {
        flex: 1;
    }
    
    .medical-id-text h3 {
        font-size: 16px;
        font-weight: 600;
        color: var(--primary);
        margin-bottom: 5px;
    }
    
    .medical-id-value {
        font-size: 18px;
        font-weight: 700;
        letter-spacing: 1px;
        color: var(--dark);
    }
    
    .btn {
        background: linear-gradient(120deg, var(--primary), var(--secondary));
        color: white;
        border: none;
        padding: 15px;
        border-radius: 10px;
        width: 100%;
        font-family: 'Poppins', sans-serif;
        font-size: 16px;
        font-weight: 500;
        cursor: pointer;
        transition: all 0.3s;
        box-shadow: 0 4px 6px rgba(42, 108, 203, 0.2);
    }
    
    .btn:hover {
        background: linear-gradient(120deg, var(--primary-dark), var(--primary));
        box-shadow: 0 6px 8px rgba(42, 108, 203, 0.3);
        transform: translateY(-2px);
    }
    
    .btn:active {
        transform: translateY(0);
    }
    
    .footer {
        text-align: center;
        padding: 20px 30px;
        font-size: 13px;
        color: var(--gray);
        border-top: 1px solid var(--border);
    }
    
    .footer a {
        color: var(--primary);
        text-decoration: none;
    }
    
    /* Responsive adjustments */
    @media (max-width: 576px) {
        .container {
            border-radius: 12px;
        }
        
        .form-body {
            padding: 20px;
        }
        
        .header {
            padding: 20px;
        }
    }
</style>

<%
Random rand = new Random();
int n = rand.nextInt(90000) + 10000;
String medicalId = "M" + n;
%>

<body>
    <form action="medicalreg" method="post">
        <div class="container">
            <div class="header">
                <h1>Medical Team Registration</h1>
                <p>Register your medical facility to get started</p>
            </div>
            
            <div class="form-body">
                <div class="medical-id-container">
                    <i class="fas fa-hospital-user"></i>
                    <div class="medical-id-text">
                        <h3>Your Medical ID</h3>
                        <div class="medical-id-value"><%= medicalId %></div>
                    </div>
                </div>
                
                <input type="hidden" name="id" value="<%= medicalId %>">
                
                <div class="form-group">
                    <label for="location">Zone</label>
                    <div class="input-icon">
                        <i class="fas fa-map-marker-alt"></i>
                        <select id="location" name="location" required>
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
                    <label for="noofpatient">Number of Patients</label>
                    <div class="input-icon">
                        <i class="fas fa-users"></i>
                        <input type="text" id="noofpatient" placeholder="Enter number of patients" name="noofpatient" required>
                    </div>
                </div>
                
                <div class="form-group">
                    <label for="password">Password</label>
                    <div class="input-icon">
                        <i class="fas fa-lock"></i>
                        <input type="password" id="password" placeholder="Create a secure password" name="password" required>
                    </div>
                </div>
                
                <button type="submit" class="btn">
                    <i class="fas fa-user-plus"></i> Register Medical Team
                </button>
            </div>
            
            <div class="footer">
                Already have an account? <a href="#">Sign in</a>
            </div>
        </div>
    </form>
</body>
</html>