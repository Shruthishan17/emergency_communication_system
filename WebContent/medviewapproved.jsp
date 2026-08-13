<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@page import="dbcon.dbconn"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement" %>
<%@page import="java.sql.*" %>
<%@page import="java.util.*" %>
<%@page import="java.io.FileInputStream" %>
<%@page import="java.io.IOException" %>
<%@page import="java.io.PrintWriter" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="ISO-8859-1">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Medical Team | Approved Requests</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&family=Roboto:wght@300;400;500&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #2c7da0;
            --secondary: #a5d8ff;
            --accent: #e63946;
            --light: #f1faee;
            --dark: #1d3557;
            --success: #2a9d8f;
            --warning: #f4a261;
            --pending: #e76f51;
            --card-shadow: 0 10px 20px rgba(0,0,0,0.12), 0 4px 8px rgba(0,0,0,0.06);
            --transition: all 0.3s ease;
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #f1faee 0%, #a8dadc 100%);
            color: #333;
            line-height: 1.6;
            min-height: 100vh;
            padding: 20px;
        }
        
        .container {
            max-width: 1200px;
            margin: 0 auto;
        }
        
        header {
            text-align: center;
            margin-bottom: 30px;
            padding: 25px;
            background: linear-gradient(120deg, var(--primary), #1d3557);
            color: white;
            border-radius: 12px;
            box-shadow: var(--card-shadow);
            position: relative;
            overflow: hidden;
        }
        
        header::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: url('data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100" preserveAspectRatio="none"><path d="M0,0 L100,0 L100,100 Z" fill="rgba(255,255,255,0.05)"/></svg>');
            background-size: cover;
        }
        
        header h1 {
            font-size: 2.5rem;
            margin-bottom: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 15px;
            position: relative;
        }
        
        header p {
            font-size: 1.1rem;
            opacity: 0.9;
            position: relative;
        }
        
        .dashboard-cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }
        
        .card {
            background: white;
            border-radius: 12px;
            padding: 20px;
            text-align: center;
            box-shadow: var(--card-shadow);
            transition: var(--transition);
        }
        
        .card:hover {
            transform: translateY(-5px);
        }
        
        .card i {
            font-size: 2.5rem;
            margin-bottom: 15px;
        }
        
        .card.primary { background: linear-gradient(120deg, var(--primary), #468faf); color: white; }
        .card.success { background: linear-gradient(120deg, var(--success), #2a9d8f); color: white; }
        .card.warning { background: linear-gradient(120deg, var(--warning), #e76f51); color: white; }
        .card.pending { background: linear-gradient(120deg, var(--pending), #e63946); color: white; }
        
        .card h3 {
            font-size: 2rem;
            margin: 10px 0;
        }
        
        .card p {
            font-size: 0.9rem;
        }
        
        .filters {
            display: flex;
            gap: 15px;
            margin-bottom: 20px;
            flex-wrap: wrap;
        }
        
        .filter-btn {
            padding: 10px 20px;
            background: white;
            border: none;
            border-radius: 30px;
            cursor: pointer;
            font-weight: 500;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            transition: var(--transition);
            display: flex;
            align-items: center;
            gap: 8px;
        }
        
        .filter-btn.active {
            background: var(--primary);
            color: white;
        }
        
        .filter-btn:hover {
            transform: translateY(-2px);
        }
        
        .table-container {
            background: white;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: var(--card-shadow);
            margin-bottom: 30px;
        }
        
        .table-header {
            padding: 20px;
            background: var(--primary);
            color: white;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
        }
        
        .table-header h2 {
            font-size: 1.5rem;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .search-box {
            display: flex;
            align-items: center;
            background: rgba(255, 255, 255, 0.2);
            border-radius: 30px;
            padding: 8px 15px;
        }
        
        .search-box input {
            background: transparent;
            border: none;
            color: white;
            padding: 5px;
            width: 200px;
            outline: none;
        }
        
        .search-box input::placeholder {
            color: rgba(255, 255, 255, 0.7);
        }
        
        .table-scroll {
            overflow-x: auto;
            max-height: 500px;
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 800px;
        }
        
        th, td {
            padding: 16px 20px;
            text-align: left;
            border-bottom: 1px solid #eaecef;
        }
        
        th {
            background-color: #468faf;
            color: white;
            font-weight: 600;
            text-transform: uppercase;
            font-size: 0.9rem;
            letter-spacing: 0.5px;
            position: sticky;
            top: 0;
            cursor: pointer;
        }
        
        th i {
            margin-left: 5px;
            font-size: 0.8rem;
        }
        
        tr:nth-child(even) {
            background-color: #f9fafb;
        }
        
        tr:hover {
            background-color: #f1f5f9;
        }
        
        .status-badge {
            display: inline-block;
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 500;
            text-transform: capitalize;
        }
        
        .status-approved {
            background: #e0f2f1;
            color: #00796b;
        }
        
        .status-support {
            background: #ffebee;
            color: #d32f2f;
        }
        
        .disaster-type {
            display: inline-block;
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 500;
            background: #e3f2fd;
            color: #1565c0;
        }
        
        .action-btn {
            padding: 8px 15px;
            background: var(--primary);
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 0.9rem;
            display: inline-flex;
            align-items: center;
            gap: 5px;
            transition: var(--transition);
        }
        
        .action-btn:hover {
            background: #1d3557;
            transform: translateY(-2px);
        }
        
        .pagination {
            display: flex;
            justify-content: center;
            padding: 20px;
            gap: 10px;
        }
        
        .pagination button {
            padding: 8px 16px;
            background: var(--primary);
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: var(--transition);
        }
        
        .pagination button:hover {
            background: #468faf;
        }
        
        .pagination button.active {
            background: var(--success);
        }
        
        footer {
            text-align: center;
            padding: 20px;
            color: #5c6b73;
            font-size: 0.9rem;
        }
        
        @media (max-width: 768px) {
            .dashboard-cards {
                grid-template-columns: 1fr;
            }
            
            .table-header {
                flex-direction: column;
                align-items: flex-start;
            }
            
            .search-box {
                width: 100%;
            }
            
            .search-box input {
                width: 100%;
            }
            
            header h1 {
                font-size: 2rem;
            }
            
            .filters {
                flex-direction: column;
            }
        }
        
        .no-data {
            text-align: center;
            padding: 40px;
            color: #95a5a6;
        }
        
        .no-data i {
            font-size: 3rem;
            margin-bottom: 15px;
            opacity: 0.5;
        }
        
        .medical-indicator {
            display: inline-flex;
            align-items: center;
            gap: 5px;
            font-size: 0.9rem;
            color: #5c6b73;
        }
        
        .priority-high {
            color: #e63946;
            font-weight: 600;
        }
        
        .priority-medium {
            color: #f4a261;
            font-weight: 600;
        }
        
        .priority-low {
            color: #2a9d8f;
            font-weight: 600;
        }
    </style>
</head>
<body>
    <div class="container">
        <header>
            <h1><i class="fas fa-first-aid"></i> Medical Team Dashboard</h1>
            <p>Approved and Support Medical Requests History</p>
        </header>
        
        <div class="dashboard-cards">
            <div class="card primary">
                <i class="fas fa-ambulance"></i>
                <h3 id="totalRequests">0</h3>
                <p>Total Medical Requests</p>
            </div>
            <div class="card success">
                <i class="fas fa-check-circle"></i>
                <h3 id="approvedRequests">0</h3>
                <p>Approved Requests</p>
            </div>
            <div class="card pending">
                <i class="fas fa-hands-helping"></i>
                <h3 id="supportRequests">0</h3>
                <p>Support Requests</p>
            </div>
            <div class="card warning">
                <i class="fas fa-user-injured"></i>
                <h3 id="totalAffected">0</h3>
                <p>Total People Affected</p>
            </div>
        </div>
        
    <!--     <div class="filters">
            <button class="filter-btn active"><i class="fas fa-filter"></i> All Requests</button>
            <button class="filter-btn"><i class="fas fa-check"></i> Approved</button>
            <button class="filter-btn"><i class="fas fa-hands-helping"></i> Support</button>
            <button class="filter-btn"><i class="fas fa-calendar"></i> This Week</button>
            <button class="filter-btn"><i class="fas fa-download"></i> Export</button>
        </div> -->
        
        <div class="table-container">
            <div class="table-header">
                <h2><i class="fas fa-history"></i> Medical Request History</h2>
                <div class="search-box">
                    <i class="fas fa-search"></i>
                    <input type="text" id="searchInput" placeholder="Search medical requests...">
                </div>
            </div>
            
            <div class="table-scroll">
                <table id="requestsTable">
                    <thead>
                        <tr>
                            <th data-sort="name">Complainer Name <i class="fas fa-sort"></i></th>
                            <th data-sort="phone">Phone No <i class="fas fa-sort"></i></th>
                            <th data-sort="date">Disaster Date <i class="fas fa-sort"></i></th>
                            <th data-sort="day">Day <i class="fas fa-sort"></i></th>
                            <th data-sort="type">Disaster Type <i class="fas fa-sort"></i></th>
                            <th data-sort="disaster">Disaster Name <i class="fas fa-sort"></i></th>
                            <th data-sort="affected">Affected <i class="fas fa-sort"></i></th>
                            <th data-sort="time">Time <i class="fas fa-sort"></i></th>
                            <th data-sort="status">Status <i class="fas fa-sort"></i></th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            Connection con;
                            con = dbconn.create();
                           
                            PreparedStatement ps = con.prepareStatement(
                                "SELECT * FROM disastermanagement.publiccomplaint p " +
                                "WHERE status='Forward' AND (medstatus='Approved' OR medstatus='Support')"
                            );
                            
                            ResultSet rs = ps.executeQuery();
                            
                            int totalRequests = 0;
                            int approvedRequests = 0;
                            int supportRequests = 0;
                            int totalAffected = 0;
                            
                            while(rs.next()) {
                                totalRequests++;
                                String status = rs.getString("medstatus");
                                if ("Approved".equalsIgnoreCase(status)) {
                                    approvedRequests++;
                                } else if ("Support".equalsIgnoreCase(status)) {
                                    supportRequests++;
                                }
                                
                                try {
                                    totalAffected += Integer.parseInt(rs.getString(8));
                                } catch (NumberFormatException e) {
                                    // Handle cases where affected count is not a number
                                }
                        %>
                        <tr>
                            <td>
                                <div class="medical-indicator">
                                    <i class="fas fa-user"></i>
                                    <%= rs.getString(2) %>
                                </div>
                            </td>
                            <td>
                                <div class="medical-indicator">
                                    <i class="fas fa-phone"></i>
                                    <%= rs.getString(4) %>
                                </div>
                            </td>
                            <td><%= rs.getString(5) %></td>
                            <td><%= rs.getString(6) %></td>
                            <td><span class="disaster-type"><%= rs.getString(7) %></span></td>
                            <td><%= rs.getString(9) %></td>
                            <td>
                                <span class="medical-indicator">
                                    <i class="fas fa-users"></i>
                                    <%= rs.getString(8) %>
                                </span>
                            </td>
                            <td><%= rs.getString(12) %></td>
                            <td>
                                <span class="status-badge <% if ("Approved".equalsIgnoreCase(rs.getString("medstatus"))) { %>status-approved<% } else { %>status-support<% } %>">
                                    <i class="fas <% if ("Approved".equalsIgnoreCase(rs.getString("medstatus"))) { %>fa-check-circle<% } else { %>fa-hands-helping<% } %>"></i>
                                    <%= rs.getString("medstatus") %>
                                </span>
                            </td>
                        </tr>
                        <% } %>
                        
                        <% if(totalRequests == 0) { %>
                        <tr>
                            <td colspan="9">
                                <div class="no-data">
                                    <i class="fas fa-file-medical"></i>
                                    <h3>No Medical Requests Found</h3>
                                    <p>There are currently no approved or support medical requests to display.</p>
                                </div>
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
            
            <div class="pagination">
                <button id="prevBtn"><i class="fas fa-chevron-left"></i> Previous</button>
                <button class="active">1</button>
                <button>2</button>
                <button>3</button>
                <button id="nextBtn">Next <i class="fas fa-chevron-right"></i></button>
            </div>
        </div>
        
        <footer>
            <p>Medical Response Team &copy; 2023 | Disaster Management System</p>
        </footer>
    </div>

    <script>
        // Update dashboard stats
        document.getElementById('totalRequests').textContent = <%= totalRequests %>;
        document.getElementById('approvedRequests').textContent = <%= approvedRequests %>;
        document.getElementById('supportRequests').textContent = <%= supportRequests %>;
        document.getElementById('totalAffected').textContent = <%= totalAffected %>;
        
        // Search functionality
        document.getElementById('searchInput').addEventListener('input', function() {
            const filter = this.value.toLowerCase();
            const rows = document.querySelectorAll('tbody tr');
            
            rows.forEach(row => {
                const text = row.textContent.toLowerCase();
                row.style.display = text.includes(filter) ? '' : 'none';
            });
        });
        
        // Filter buttons
        document.querySelectorAll('.filter-btn').forEach(button => {
            button.addEventListener('click', function() {
                document.querySelectorAll('.filter-btn').forEach(btn => btn.classList.remove('active'));
                this.classList.add('active');
                
                // Filter functionality would be implemented here
                alert('Filter functionality would be implemented based on: ' + this.textContent);
            });
        });
        
        // Simple sorting functionality
        document.querySelectorAll('th[data-sort]').forEach(header => {
            header.addEventListener('click', () => {
                const column = header.getAttribute('data-sort');
                alert('Sorting by ' + column + ' would be implemented here with JavaScript');
                // Actual sorting implementation would require more complex JavaScript
            });
        });
        
        // Pagination buttons
        document.getElementById('prevBtn').addEventListener('click', () => {
            alert('Previous page navigation would be implemented here');
        });
        
        document.getElementById('nextBtn').addEventListener('click', () => {
            alert('Next page navigation would be implemented here');
        });
    </script>
</body>
</html>