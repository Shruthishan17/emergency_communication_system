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
    <title>Disaster Management System | Public Complaints</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@400;500;600;700&family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">
</head>

<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    body {
        font-family: 'Poppins', sans-serif;
        background: linear-gradient(135deg, #f5f7fa 0%, #e4e8f0 100%);
        color: #333;
        line-height: 1.6;
        padding: 0;
        min-height: 100vh;
    }

    .container {
        max-width: 1400px;
        margin: 0 auto;
        padding: 20px;
    }

    .header {
        background: linear-gradient(120deg, #2c3e50, #1a2a3a);
        color: white;
        padding: 25px 30px;
        border-radius: 12px;
        margin-bottom: 25px;
        box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
    }

    .header h1 {
        font-family: 'Montserrat', sans-serif;
        font-weight: 700;
        font-size: 28px;
        display: flex;
        align-items: center;
        gap: 12px;
    }

    .header p {
        font-size: 16px;
        opacity: 0.85;
        margin-top: 5px;
    }

    .table-container {
        background: white;
        border-radius: 12px;
        overflow: hidden;
        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.08);
    }

    .table-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 20px 25px;
        background: #f8f9fa;
        border-bottom: 1px solid #eaecef;
    }

    .search-box {
        position: relative;
        width: 300px;
    }

    .search-box input {
        width: 100%;
        padding: 12px 15px 12px 40px;
        border: 1px solid #ddd;
        border-radius: 8px;
        font-size: 14px;
        transition: all 0.3s;
    }

    .search-box input:focus {
        outline: none;
        border-color: #4a90e2;
        box-shadow: 0 0 0 3px rgba(74, 144, 226, 0.2);
    }

    .search-box i {
        position: absolute;
        left: 15px;
        top: 50%;
        transform: translateY(-50%);
        color: #aaa;
    }

    .table-info {
        font-weight: 500;
        color: #4a5568;
    }

    .table-scroll {
        overflow-x: auto;
    }

    table {
        width: 100%;
        border-collapse: separate;
        border-spacing: 0;
        min-width: 1000px;
    }

    th {
        background: linear-gradient(to bottom, #4a6fa5, #3c5a8f);
        color: white;
        font-weight: 600;
        text-align: left;
        padding: 16px 20px;
        font-size: 14px;
        text-transform: uppercase;
        letter-spacing: 0.5px;
        position: sticky;
        top: 0;
        cursor: pointer;
        user-select: none;
    }

    th i {
        margin-left: 5px;
        font-size: 12px;
        opacity: 0.7;
    }

    td {
        padding: 16px 20px;
        border-bottom: 1px solid #eaecef;
        font-size: 14px;
        color: #4a5568;
    }

    tr:nth-child(even) {
        background-color: #f9fafb;
    }

    tr:hover {
        background-color: #f1f5f9;
        transition: background-color 0.2s;
    }

    .disaster-type {
        background: #ffedcc;
        color: #e67e22;
        padding: 5px 10px;
        border-radius: 20px;
        font-size: 12px;
        font-weight: 500;
    }

    .zone-tag {
        background: #e0f2fe;
        color: #0ea5e9;
        padding: 5px 10px;
        border-radius: 20px;
        font-size: 12px;
        font-weight: 500;
    }

    .location-btn {
        display: inline-flex;
        align-items: center;
        gap: 6px;
        background: #4a90e2;
        color: white;
        padding: 8px 15px;
        border-radius: 6px;
        text-decoration: none;
        font-size: 13px;
        font-weight: 500;
        transition: all 0.3s;
    }

    .location-btn:hover {
        background: #3a7bc8;
        transform: translateY(-2px);
        box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
    }

    .table-footer {
        padding: 20px 25px;
        background: #f8f9fa;
        border-top: 1px solid #eaecef;
        display: flex;
        justify-content: center;
    }

    .pagination {
        display: flex;
        align-items: center;
        gap: 15px;
    }

    .pagination-btn {
        background: white;
        border: 1px solid #ddd;
        padding: 8px 16px;
        border-radius: 6px;
        font-family: 'Poppins', sans-serif;
        font-size: 14px;
        cursor: pointer;
        transition: all 0.3s;
        display: flex;
        align-items: center;
        gap: 5px;
    }

    .pagination-btn:hover {
        background: #f1f5f9;
        border-color: #cbd5e0;
    }

    .page-info {
        font-size: 14px;
        color: #4a5568;
    }

    @media (max-width: 768px) {
        .table-header {
            flex-direction: column;
            gap: 15px;
            align-items: flex-start;
        }
        
        .search-box {
            width: 100%;
        }
        
        .header {
            text-align: center;
        }
        
        .header h1 {
            justify-content: center;
        }
    }
</style>
<body>
    <div class="container">
        <header class="header">
            <h1><i class="fas fa-exclamation-triangle"></i> Disaster Management System</h1>
            <p>Public Complaints - Forwarded Cases</p>
        </header>
        
        <div class="content">
            <div class="table-container">
                <div class="table-header">
                    <div class="search-box">
                        <input type="text" id="searchInput" placeholder="Search complaints...">
                        <i class="fas fa-search"></i>
                    </div>
                    <div class="table-info">
                        <span id="complaintCount">Complaints</span>
                    </div>
                </div>
                
                <div class="table-scroll">
                    <table id="complaintsTable">
                        <thead>
                            <tr>
                                <th>Complainer Name <i class="fas fa-sort"></i></th>
                                <th>Phone No <i class="fas fa-sort"></i></th>
                                <th>Disaster Date <i class="fas fa-sort"></i></th>
                                <th>Day <i class="fas fa-sort"></i></th>
                                <th>Type Of Disaster <i class="fas fa-sort"></i></th>
                                <th>Name Of Disaster <i class="fas fa-sort"></i></th>
                                <th>No of Affected <i class="fas fa-sort"></i></th>
                                <th>Victims <i class="fas fa-sort"></i></th>
                                <th>Time <i class="fas fa-sort"></i></th>
                                <th>Zone <i class="fas fa-sort"></i></th>
                                <th>Location</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                Connection con;
                                con = dbconn.create();
                                
                                
                                
                                PreparedStatement ps = con.prepareStatement("SELECT * FROM disastermanagement.publiccomplaint p where status='Forward'");
                                ResultSet rs = ps.executeQuery();
                                
                                int count = 0;
                                while(rs.next()) {
                                    count++;
                            %>
                            <tr>
                                <td><%= rs.getString(2) %></td>
                                <td><%= rs.getString(4) %></td>
                                <td><%= rs.getString(5) %></td>
                                <td><%= rs.getString(6) %></td>
                                <td><span class="disaster-type"><%= rs.getString(7) %></span></td>
                                <td><%= rs.getString(9) %></td>
                                <td><%= rs.getString(8) %></td>
                                <td><%= rs.getString(14) %></td>
                                <td><%= rs.getString(12) %></td>
                                <td><span class="zone-tag"><%= rs.getString(15) %></span></td>
                                <td>
                                    <a href="https://www.google.com/maps?q=<%= rs.getString(16) %>,<%= rs.getString(17) %>" target="_blank" class="location-btn">
                                        <i class="fas fa-map-marker-alt"></i> View Map
                                    </a>
                                </td>
                            </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
                
                <div class="table-footer">
                    <div class="pagination">
                        <button class="pagination-btn" id="prevBtn"><i class="fas fa-chevron-left"></i> Previous</button>
                        <span class="page-info">Page 1 of 1</span>
                        <button class="pagination-btn" id="nextBtn">Next <i class="fas fa-chevron-right"></i></button>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script>
        // Update complaint count
        document.getElementById('complaintCount').textContent = <%= count %> + ' Complaints Found';
        
        // Add sorting functionality
        const getCellValue = (tr, idx) => tr.children[idx].innerText || tr.children[idx].textContent;
        
        const comparer = (idx, asc) => (a, b) => ((v1, v2) => 
            v1 !== '' && v2 !== '' && !isNaN(v1) && !isNaN(v2) ? v1 - v2 : v1.toString().localeCompare(v2)
            )(getCellValue(asc ? a : b, idx), getCellValue(asc ? b : a, idx));
        
        document.querySelectorAll('th').forEach(th => th.addEventListener('click', (() => {
            const table = th.closest('table');
            const tbody = table.querySelector('tbody');
            Array.from(tbody.querySelectorAll('tr'))
                .sort(comparer(Array.from(th.parentNode.children).indexOf(th), this.asc = !this.asc))
                .forEach(tr => tbody.appendChild(tr) );
        })));
        
        // Search functionality
        document.getElementById('searchInput').addEventListener('input', function() {
            const filter = this.value.toLowerCase();
            const rows = document.querySelectorAll('tbody tr');
            
            rows.forEach(row => {
                const text = row.textContent.toLowerCase();
                row.style.display = text.includes(filter) ? '' : 'none';
            });
            
            // Update count
            const visibleRows = Array.from(rows).filter(row => row.style.display !== 'none');
            document.getElementById('complaintCount').textContent = visibleRows.length + ' Complaints Found';
        });
    </script>
</body>
</html>
