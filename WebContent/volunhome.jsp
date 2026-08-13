<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Volunteer Home</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        :root {
            --primary: #3498db;
            --secondary: #2c3e50;
            --accent: #e74c3c;
            --light: #ecf0f1;
            --dark: #2c3e50;
            --success: #27ae60;
        }

        body {
            background-color: #f9f9f9;
            color: #333;
            line-height: 1.6;
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
        }

        /* Header Styles */
        header {
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            color: white;
            padding: 15px 0;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            position: sticky;
            top: 0;
            z-index: 100;
        }

        .header-content {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .logo {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .logo i {
            font-size: 28px;
            color: white;
        }

        .logo h1 {
            font-size: 24px;
            font-weight: 700;
        }

        .nav-links {
            display: flex;
            gap: 25px;
            align-items: center;
        }

        .nav-links a {
            color: white;
            text-decoration: none;
            font-weight: 500;
            transition: all 0.3s ease;
            padding: 8px 12px;
            border-radius: 4px;
        }

        .nav-links a:hover {
            background-color: rgba(255, 255, 255, 0.1);
        }

        .logout-btn {
            background-color: var(--accent);
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 50px;
            display: flex;
            align-items: center;
            gap: 8px;
            cursor: pointer;
            transition: all 0.3s ease;
            font-weight: 600;
            box-shadow: 0 4px 8px rgba(231, 76, 60, 0.3);
        }

        .logout-btn:hover {
            background-color: #c0392b;
            transform: translateY(-2px);
            box-shadow: 0 6px 12px rgba(231, 76, 60, 0.4);
        }

        /* Hero Section */
        .hero {
            background: linear-gradient(rgba(0, 0, 0, 0.7), rgba(0, 0, 0, 0.7)), url('https://images.unsplash.com/photo-1516321318423-f06f85e504b3?ixlib=rb-4.0.3&ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&auto=format&fit=crop&w=1170&q=80') no-repeat center center/cover;
            color: white;
            text-align: center;
            padding: 100px 20px;
            margin-bottom: 40px;
        }

        .hero h2 {
            font-size: 3rem;
            margin-bottom: 20px;
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);
        }

        .hero p {
            font-size: 1.2rem;
            max-width: 700px;
            margin: 0 auto 30px;
        }

        /* Dashboard Section */
        .dashboard {
            padding: 40px 0;
        }

        .section-title {
            text-align: center;
            margin-bottom: 40px;
            color: var(--secondary);
            font-size: 2.2rem;
        }

        .stats-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-bottom: 40px;
        }

        .stat-card {
            background: white;
            border-radius: 10px;
            padding: 25px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.08);
            text-align: center;
            transition: transform 0.3s ease;
        }

        .stat-card:hover {
            transform: translateY(-5px);
        }

        .stat-card i {
            font-size: 40px;
            color: var(--primary);
            margin-bottom: 15px;
        }

        .stat-card h3 {
            font-size: 2rem;
            margin-bottom: 10px;
            color: var(--secondary);
        }

        .stat-card p {
            color: #666;
        }

        /* Upcoming Events */
        .events {
            background-color: var(--light);
            padding: 50px 0;
            margin: 40px 0;
        }

        .event-cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 20px;
        }

        .event-card {
            background: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.08);
        }

        .event-img {
            height: 180px;
            background-color: var(--primary);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 24px;
        }

        .event-content {
            padding: 20px;
        }

        .event-content h3 {
            color: var(--secondary);
            margin-bottom: 10px;
        }

        .event-content p {
            color: #666;
            margin-bottom: 15px;
        }

        .event-date {
            display: flex;
            align-items: center;
            gap: 8px;
            color: var(--primary);
            font-weight: 500;
        }

        /* Footer */
        footer {
            background-color: var(--secondary);
            color: white;
            padding: 40px 0 20px;
            text-align: center;
        }

        .footer-content {
            display: flex;
            flex-direction: column;
            align-items: center;
            gap: 20px;
            margin-bottom: 20px;
        }

        .social-links {
            display: flex;
            gap: 15px;
        }

        .social-links a {
            color: white;
            font-size: 20px;
            transition: color 0.3s ease;
        }

        .social-links a:hover {
            color: var(--primary);
        }

        .copyright {
            border-top: 1px solid rgba(255, 255, 255, 0.1);
            padding-top: 20px;
            font-size: 0.9rem;
            color: #aaa;
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .header-content {
                flex-direction: column;
                gap: 15px;
            }
            
            .nav-links {
                flex-wrap: wrap;
                justify-content: center;
            }
            
            .hero h2 {
                font-size: 2.2rem;
            }
            
            .stats-container {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
    <!-- Header with Logout Button -->
    <header>
        <div class="container">
            <div class="header-content">
                <div class="logo">
                    <i class="fas fa-hands-helping"></i>
                    <h1>Volunteer Hub</h1>
                </div>
                <div class="nav-links">
                    <a href="#"><i class="fas fa-home"></i> Home</a>
                    <a href="disasvolunview.jsp"><i class="fas fa-tasks"></i> Missions</a>
                    <a href="#"><i class="fas fa-calendar"></i> Schedule</a>
                    <a href="volunterprofile.jsp"><i class="fas fa-user"></i> Profile</a>
                    
             
                    <button class="logout-btn" onclick="location.href='voluntlog.jsp'">
                        <i class="fas fa-sign-out-alt"></i> Logout
                    </button>
                </div>
            </div>
        </div>
    </header>

    <!-- Hero Section -->
    <section class="hero">
        <div class="container">
            <h2>Making a Difference Together</h2>
            <p>Join our community of volunteers dedicated to creating positive change in our community and around the world.</p>
        </div>
    </section>

    <!-- Dashboard Section -->
    <section class="dashboard">
        <div class="container">
            <h2 class="section-title">Volunteer Dashboard</h2>
            <div class="stats-container">
                <div class="stat-card">
                    <i class="fas fa-clock"></i>
                    <h3>128</h3>
                    <p>Hours Contributed</p>
                </div>
                <div class="stat-card">
                    <i class="fas fa-calendar-check"></i>
                    <h3>14</h3>
                    <p>Events Participated</p>
                </div>
                <div class="stat-card">
                    <i class="fas fa-award"></i>
                    <h3>5</h3>
                    <p>Achievements</p>
                </div>
                <div class="stat-card">
                    <i class="fas fa-users"></i>
                    <h3>28</h3>
                    <p>People Helped</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Upcoming Events Section -->
    <section class="events">
        <div class="container">
            <h2 class="section-title">Upcoming Volunteer Opportunities</h2>
            <div class="event-cards">
                <div class="event-card">
                    <div class="event-img" style="background-color: #3498db;">
                        <i class="fas fa-utensils"></i>
                    </div>
                    <div class="event-content">
                        <h3>Food Drive</h3>
                        <p>Help distribute food to families in need at the community center.</p>
                        <div class="event-date">
                            <i class="fas fa-calendar"></i>
                            <span>Saturday, June 12, 2023</span>
                        </div>
                    </div>
                </div>
                <div class="event-card">
                    <div class="event-img" style="background-color: #2ecc71;">
                        <i class="fas fa-tree"></i>
                    </div>
                    <div class="event-content">
                        <h3>Park Cleanup</h3>
                        <p>Join us to clean and beautify Riverside Park.</p>
                        <div class="event-date">
                            <i class="fas fa-calendar"></i>
                            <span>Sunday, June 20, 2023</span>
                        </div>
                    </div>
                </div>
                <div class="event-card">
                    <div class="event-img" style="background-color: #9b59b6;">
                        <i class="fas fa-book-reader"></i>
                    </div>
                    <div class="event-content">
                        <h3>Reading Program</h3>
                        <p>Volunteer to read with children at the local library.</p>
                        <div class="event-date">
                            <i class="fas fa-calendar"></i>
                            <span>Wednesday, June 23, 2023</span>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <footer>
        <div class="container">
            <div class="footer-content">
                <div class="logo">
                    <i class="fas fa-hands-helping"></i>
                    <h2>Volunteer Hub</h2>
                </div>
                <p>Making the world a better place through volunteering</p>
                <div class="social-links">
                    <a href="#"><i class="fab fa-facebook"></i></a>
                    <a href="#"><i class="fab fa-twitter"></i></a>
                    <a href="#"><i class="fab fa-instagram"></i></a>
                    <a href="#"><i class="fab fa-linkedin"></i></a>
                </div>
            </div>
            <div class="copyright">
                <p>&copy; 2023 Volunteer Hub. All rights reserved.</p>
            </div>
        </div>
    </footer>

    <script>
        // Simple animation for stat cards
        document.addEventListener('DOMContentLoaded', function() {
            const statCards = document.querySelectorAll('.stat-card');
            
            statCards.forEach((card, index) => {
                // Delay the animation for each card
                setTimeout(() => {
                    card.style.opacity = 1;
                    card.style.transform = 'translateY(0)';
                }, 200 * index);
            });
            
            // Add click event to all logout buttons
            document.querySelectorAll('.logout-btn').forEach(button => {
                button.addEventListener('click', function() {
                    // Confirmation before logout
                    const confirmLogout = confirm('Are you sure you want to logout?');
                    if (confirmLogout) {
                        window.location.href = 'voluntlog.jsp';
                    }
                });
            });
        });
    </script>
</body>
</html>