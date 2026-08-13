<%-- <%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@page import="dbcon.dbconn"%>
<%@page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Disaster Complaint View</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
@import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&family=Montserrat:wght@400;500;600;700&display=swap');

:root {
    --primary: #1e3c72;
    --secondary: #2a5298;
    --accent: #0072ff;
    --dark: #2c3e50;
}

body {
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(to bottom, #f5f7fa, #c3cfe2);
    color: var(--dark);
    padding: 20px;
    min-height: 100vh;
}

.container {
    max-width: 1400px;
    margin: 0 auto;
    background: white;
    border-radius: 12px;
    box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
    overflow: hidden;
}

.header {
    background: linear-gradient(135deg, var(--primary), var(--secondary));
    color: white;
    padding: 25px 30px;
    text-align: center;
}

.header h1 {
    font-family: 'Montserrat', sans-serif;
    font-size: 28px;
}

.table-container {
    overflow-x: auto;
    padding: 20px;
}

table {
    width: 100%;
    border-collapse: collapse;
    margin: 0 auto;
    border-radius: 8px;
    overflow: hidden;
}

th, td {
    padding: 14px 18px;
    text-align: center;
    font-size: 14px;
    border-bottom: 1px solid #eaeaea;
}

th {
    background: var(--primary);
    color: white;
    font-weight: 600;
    position: sticky;
    top: 0;
}

tr:nth-child(even) {
    background-color: #f8f9fa;
}

tr:hover {
    background-color: #e9f7ff;
    transition: background-color 0.3s ease;
}

.location-link {
    color: var(--accent);
    text-decoration: none;
    font-weight: 500;
}

.location-link:hover {
    color: var(--primary);
    text-decoration: underline;
}

.forward-btn {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    background: #2ecc71;
    color: white;
    border: none;
    padding: 8px 14px;
    border-radius: 6px;
    font-weight: 500;
    cursor: pointer;
    text-decoration: none;
    gap: 6px;
}

.forward-btn:hover {
    background: #27ae60;
}

.empty-state {
    text-align: center;
    padding: 40px;
    color: #7f8c8d;
}

.empty-state i {
    font-size: 50px;
    margin-bottom: 20px;
    color: #bdc3c7;
}

/* Tooltip for weather */
.tooltip {
    position: relative;
    display: inline-block;
}

.tooltip .tooltiptext {
    visibility: hidden;
    width: 160px;
    background-color: #2c3e50;
    color: #fff;
    text-align: left;
    padding: 8px;
    border-radius: 6px;
    position: absolute;
    z-index: 1;
    bottom: 125%;
    left: 50%;
    transform: translateX(-50%);
    opacity: 0;
    transition: opacity 0.3s;
    font-size: 12px;
}

.tooltip:hover .tooltiptext {
    visibility: visible;
    opacity: 1;
}
</style>
</head>
<body>

<div class="container">
    <div class="header">
        <h1><i class="fas fa-exclamation-triangle"></i> Disaster Complaints Management</h1>
        <p>Review and forward disaster complaints to appropriate teams</p>
    </div>
    
    <div class="table-container">
        <table>
            <thead>
                <tr>
                    <th>Complainer Name</th>
                    <th>Aadhar</th>
                    <th>Phone No</th>
                    <th>Disaster Date</th>
                    <th>Day</th>
                    <th>Type Of Disaster</th>
                    <th>Name Of Disaster</th>
                    <th>No Of Affected</th>
                    <th>No Of Victims</th>
                    <th>Zone</th>
                    <th>Time</th>
                    <th>Location</th>	
                    <th>Weather Info</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
            <%
                Connection con = dbconn.create();
                PreparedStatement ps = con.prepareStatement("SELECT * FROM disastermanagement.publiccomplaint p where status='Complaint'");
                ResultSet rs = ps.executeQuery();
                
                if (!rs.isBeforeFirst()) {
            %>
                <tr>
                    <td colspan="14">
                        <div class="empty-state">
                            <i class="fas fa-inbox"></i>
                            <p>No pending complaints found</p>
                        </div>
                    </td>
                </tr>
            <%
                } else {
                    while(rs.next()) {
                        double lat = rs.getDouble("latitude");
                        double lng = rs.getDouble("longitude");
                        String mapLink = "https://www.google.com/maps/@"+lat+","+lng+",15z/data=!3m1!1e3"; // Satellite view
                        String weatherDesc = rs.getString("weatherDesc");
                        int cloudPercent = rs.getInt("cloudPercent");
                        double temp = rs.getDouble("temp");
            %>
                <tr>
                    <td><%= rs.getString("name") %></td>
                    <td><%= rs.getString("aadharno") %></td>
                    <td><%= rs.getString("phoneno") %></td>
                    <td><%= rs.getString("date") %></td>
                    <td><%= rs.getString("day") %></td>
                    <td><%= rs.getString("type") %></td>
                    <td><%= rs.getString("aboutdis") %></td>
                    <td><%= rs.getString("noofpeople") %></td>
                    <td><%= rs.getString("noofvict") %></td>
                    <td><%= rs.getString("zone") %></td>
                    <td><%= rs.getString("time") %></td>
                    <td>
                        <a href="<%= mapLink %>" class="location-link" target="_blank">
                            <i class="fas fa-map-marker-alt"></i> View
                        </a>
                    </td>
                    <td>
                        <div class="tooltip">
                            <span>Weather Info</span>
                            <span class="tooltiptext">
                            <td>
    <a href="weatherdetails.jsp?lat=<%= lat %>&lng=<%= lng %>&desc=<%= weatherDesc %>&cloud=<%= cloudPercent %>&temp=<%= temp %>" 
       class="forward-btn">
       View Weather
    </a>
</td>

                            </span>
                        </div>
                    </td>
                    <td>
                        <a href="compforward.jsp?compemail=<%= rs.getString("email") %>" class="forward-btn">
                            <i class="fas fa-paper-plane"></i> Forward
                        </a>
                    </td>
                </tr>
            <%
                    }
                }
            %>
            </tbody>
        </table>
    </div>
</div>

</body>
</html>
 --%>
 
 <%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@page import="dbcon.dbconn"%>
<%@page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Disaster Complaint View</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
@import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&family=Montserrat:wght@400;500;600;700&display=swap');

:root {
    --primary: #1e3c72;
    --secondary: #2a5298;
    --accent: #0072ff;
    --dark: #2c3e50;
}

body {
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(to bottom, #f5f7fa, #c3cfe2);
    color: var(--dark);
    padding: 20px;
    min-height: 100vh;
}

.container {
    max-width: 1400px;
    margin: 0 auto;
    background: white;
    border-radius: 12px;
    box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
    overflow: hidden;
}

.header {
    background: linear-gradient(135deg, var(--primary), var(--secondary));
    color: white;
    padding: 25px 30px;
    text-align: center;
}

.header h1 {
    font-family: 'Montserrat', sans-serif;
    font-size: 28px;
}

.table-container {
    overflow-x: auto;
    padding: 20px;
}

table {
    width: 100%;
    border-collapse: collapse;
    margin: 0 auto;
    border-radius: 8px;
    overflow: hidden;
}

th, td {
    padding: 14px 18px;
    text-align: center;
    font-size: 14px;
    border-bottom: 1px solid #eaeaea;
}

th {
    background: var(--primary);
    color: white;
    font-weight: 600;
    position: sticky;
    top: 0;
}

tr:nth-child(even) {
    background-color: #f8f9fa;
}

tr:hover {
    background-color: #e9f7ff;
    transition: background-color 0.3s ease;
}

.location-link {
    color: var(--accent);
    text-decoration: none;
    font-weight: 500;
}

.location-link:hover {
    color: var(--primary);
    text-decoration: underline;
}

.forward-btn {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    background: #2ecc71;
    color: white;
    border: none;
    padding: 8px 14px;
    border-radius: 6px;
    font-weight: 500;
    cursor: pointer;
    text-decoration: none;
    gap: 6px;
}

.forward-btn:hover {
    background: #27ae60;
}

.empty-state {
    text-align: center;
    padding: 40px;
    color: #7f8c8d;
}

.empty-state i {
    font-size: 50px;
    margin-bottom: 20px;
    color: #bdc3c7;
}

.action-links {
    display: flex;
    flex-direction: column;
    gap: 6px;
    align-items: center;
}
</style>
</head>
<body>

<div class="container">
    <div class="header">
        <h1><i class="fas fa-exclamation-triangle"></i> Disaster Complaints Management</h1>
        <p>Review and forward disaster complaints to appropriate teams</p>
    </div>
    
    <div class="table-container">
        <table>
            <thead>
                <tr>
                    <th>Complainer Name</th>
                    <th>Aadhar</th>
                    <th>Phone No</th>
                    <th>Disaster Date</th>
                    <th>Day</th>
                    <th>Type Of Disaster</th>
                    <th>Name Of Disaster</th>
                    <th>No Of Affected</th>
                    <th>No Of Victims</th>
                    <th>Zone</th>
                    <th>Time</th>
                    <th>Map Views</th>
                   <!--  <th>Weather Info</th> -->
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
            <%
                Connection con = dbconn.create();
                PreparedStatement ps = con.prepareStatement("SELECT * FROM disastermanagement.publiccomplaint WHERE status='Complaint'");
                ResultSet rs = ps.executeQuery();
                
                if (!rs.isBeforeFirst()) {
            %>
                <tr>
                    <td colspan="14">
                        <div class="empty-state">
                            <i class="fas fa-inbox"></i>
                            <p>No pending complaints found</p>
                        </div>
                    </td>
                </tr>
            <%
                } else {
                    while(rs.next()) {
                        double lat = rs.getDouble("latitude");
                        double lng = rs.getDouble("longitude");

                        // Google Maps Satellite View
                        String satelliteLink = "https://www.google.com/maps/@"+lat+","+lng+",18z/data=!3m1!1e3";
                        // Google Maps Street View
                        String streetLink = "https://www.google.com/maps?q=&layer=c&cbll="+lat+","+lng;
                        
                        String weatherDesc = rs.getString("weatherDesc");
                        int cloudPercent = rs.getInt("cloudPercent");
                        double temp = rs.getDouble("temp");
            %>
                <tr>
                    <td><%= rs.getString("name") %></td>
                    <td><%= rs.getString("aadharno") %></td>
                    <td><%= rs.getString("phoneno") %></td>
                    <td><%= rs.getString("date") %></td>
                    <td><%= rs.getString("day") %></td>
                    <td><%= rs.getString("type") %></td>
                    <td><%= rs.getString("aboutdis") %></td>
                    <td><%= rs.getString("noofpeople") %></td>
                    <td><%= rs.getString("noofvict") %></td>
                    <td><%= rs.getString("zone") %></td>
                    <td><%= rs.getString("time") %></td>
                    <td class="action-links">
                        <a href="<%= satelliteLink %>" class="location-link" target="_blank">
                            <i class="fas fa-globe"></i> Satellite
                        </a>
                        <a href="<%= streetLink %>" class="location-link" target="_blank">
                            <i class="fas fa-street-view"></i> Street View
                        </a>
                    </td>
                   <%--  <td>
                        <a href="weatherdetails.jsp?lat=<%= lat %>&lng=<%= lng %>&desc=<%= weatherDesc %>&cloud=<%= cloudPercent %>&temp=<%= temp %>" 
                           class="forward-btn">
                           View Weather
                        </a>
                    </td> --%>
                    <td>
                        <a href="compforward.jsp?compemail=<%= rs.getString("email") %>" class="forward-btn">
                            <i class="fas fa-paper-plane"></i> Forward
                        </a>
                    </td>
                </tr>
            <%
                    }
                }
            %>
            </tbody>
        </table>
    </div>
</div>

</body>
</html>
 