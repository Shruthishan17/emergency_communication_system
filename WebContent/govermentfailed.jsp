<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <title>Government Portal - Login Failed</title>
    <style>
        @import url('https://fonts.googleapis.com/css?family=Roboto:400,700');

        body {
            margin: 0;
            padding: 0;
            font-family: 'Roboto', sans-serif;
            background: linear-gradient(135deg, #e74c3c, #c0392b);
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .container {
            background: #fff;
            padding: 40px;
            border-radius: 12px;
            text-align: center;
            box-shadow: 0 4px 20px rgba(0,0,0,0.2);
            width: 380px;
        }

        h1 {
            color: #c0392b;
            margin-bottom: 20px;
        }

        p {
            font-size: 16px;
            color: #333;
            margin-bottom: 25px;
        }

        .retry-btn {
            display: inline-block;
            background: #c0392b;
            color: #fff;
            padding: 12px 25px;
            text-decoration: none;
            border-radius: 8px;
            font-weight: bold;
            transition: background 0.3s;
        }

        .retry-btn:hover {
            background: #a93226;
        }

        .icon {
            font-size: 60px;
            color: #e74c3c;
            margin-bottom: 15px;
        }
    </style>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
    <div class="container">
        <div class="icon">
            <i class="fa-solid fa-circle-xmark"></i>
        </div>
        <h1>Login Failed</h1>
        <p>Sorry, your login attempt was unsuccessful.<br>
           Please check your credentials and try again.</p>
        <a href="governmentlog.jsp" class="retry-btn">Retry Login</a>
    </div>
</body>
</html>
