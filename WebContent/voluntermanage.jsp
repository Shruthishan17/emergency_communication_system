<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@page import="dbcon.dbconn"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement" %>
<%@page import="java.sql.*" %>
<%@page import="java.text.SimpleDateFormat" %>
<%@page import="java.util.Date" %>
<%@ page import = "java.io.*,java.util.*, javax.servlet.*" %>

<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Volunteer Approval</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body {
  font-family: "Poppins", sans-serif;
  background: linear-gradient(135deg, #e0f7fa, #e6ffe6);
  padding: 40px;
  display: flex;
  justify-content: center;
  align-items: flex-start;
  min-height: 100vh;
}

table {
  width: 95%;
  max-width: 1200px;
  border-collapse: collapse;
  background: #fff;
  border-radius: 12px;
  overflow: hidden;
  box-shadow: 0px 6px 20px rgba(0,0,0,0.1);
}

thead tr {
  background: #087f5b;
  color: #fff;
  text-transform: uppercase;
  letter-spacing: 1px;
}

th, td {
  padding: 16px;
  text-align: center;
  vertical-align: middle;
  font-size: 15px;
}

tbody tr {
  transition: all 0.3s ease;
}

tbody tr:hover {
  background-color: #f1fdf6;
  transform: scale(1.01);
}

.image-container {
  width: 100px;
  height: 100px;
  overflow: hidden;
  border-radius: 8px;
  box-shadow: 0px 3px 6px rgba(0,0,0,0.15);
  margin: auto;
}

.image-container img {
  width: 100%;
  height: 100%;
  object-fit: cover; /* crop without stretching */
}

button a {
  text-decoration: none;
  color: white;
}

.btn-approve {
  background-color: #28a745;
  border: none;
  padding: 6px 14px;
  border-radius: 6px;
  transition: 0.3s;
}

.btn-approve:hover {
  background-color: #218838;
  transform: scale(1.05);
}
</style>
</head>

<body>
<%
   Connection con = dbconn.create();
   PreparedStatement ps = con.prepareStatement("SELECT * FROM disastermanagement.voluntreg v WHERE status='Registered'");
   ResultSet rs = ps.executeQuery();
%>

<table class="table table-striped table-hover">
  <thead>
    <tr>
      <th>Name</th>
      <th>Mail</th>
      <th>Number</th>
      <th>Date Of Application</th>
      <th>Address</th>
      <th>Disaster Skill</th>
      <th>Image</th>
      <th>Status</th>
      <th>Action</th>
    </tr>
  </thead>
  <tbody>
  <%
     while(rs.next()){
         String pic = rs.getString(13);
  %>
    <tr>
      <td><%= rs.getString(2) %></td>
      <td><%= rs.getString(3) %></td>
      <td><%= rs.getString(4) %></td>
      <td><%= rs.getString(8) %></td>
      <td><%= rs.getString(10) %></td>
      <td><%= rs.getString(7) %></td>
      <td>
        <div class="image-container">
          <img src="Local/<%=pic%>" alt="Volunteer Image">
        </div>
      </td>
      <td><span class="badge bg-warning text-dark"><%= rs.getString(14) %></span></td>
      <td>
        <button class="btn-approve">
          <a href="voluntapprov.jsp?volentermail=<%=rs.getString(3)%>">APPROVE</a>
        </button>
      </td>
    </tr>
  <% } %>
  </tbody>
</table>

</body>
</html>
