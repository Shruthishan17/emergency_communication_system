<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@page import="dbcon.dbconn"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement" %>
<%@page import="java.sql.*" %>
<%@page import="java.util.*" %>
<%@page import="javax.servlet.ServletException" %>
<%@page import="javax.servlet.annotation.WebServlet" %>
<%@page import="javax.servlet.http.HttpServlet" %>
    
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Volunteer Profile</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
@import url('https://fonts.googleapis.com/css2?family=Poppins:wght@200;300;400;500;600;700&display=swap');
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
  font-family: 'Poppins', sans-serif;
}

body {
  background: #f0f2f5;
  color: #1c1e21;
  display: flex;
  justify-content: center;
  align-items: center;
  min-height: 100vh;
  padding: 20px;
}

.profile-container {
  width: 800px;
  background: #fff;
  border-radius: 8px;
  box-shadow: 0 1px 2px rgba(0, 0, 0, 0.1);
  overflow: hidden;
}

.cover-photo {
  height: 350px;
  overflow: hidden;
  position: relative;
  background: linear-gradient(135deg, #3578e5 0%, #4267B2 100%);
}

.cover-photo img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  opacity: 0.3;
}

.profile-info-container {
  padding: 0 20px 20px;
  margin-top: -80px;
  position: relative;
  z-index: 1;
}

.profile-header {
  display: flex;
  align-items: flex-end;
  margin-bottom: 20px;
}

.profile-img-container {
  width: 168px;
  height: 168px;
  border-radius: 50%;
  border: 4px solid #fff;
  background: #fff;
  overflow: hidden;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
}

.profile-img-container img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.profile-name-section {
  margin-left: 20px;
  padding-bottom: 15px;
  flex-grow: 1;
}

.profile-name {
  font-size: 32px;
  font-weight: 700;
  color: #1c1e21;
  margin-bottom: 5px;
}

.profile-career {
  font-size: 17px;
  color: #65676b;
  margin-bottom: 15px;
}

.profile-actions {
  display: flex;
  gap: 10px;
}

.btn {
  padding: 8px 15px;
  border-radius: 6px;
  font-weight: 600;
  font-size: 15px;
  cursor: pointer;
  display: flex;
  align-items: center;
  gap: 5px;
}

.btn-primary {
  background: #1b74e4;
  color: #fff;
  border: none;
}

.btn-secondary {
  background: #e4e6eb;
  color: #050505;
  border: none;
}

.profile-content {
  display: grid;
  grid-template-columns: 1fr 300px;
  gap: 20px;
}

.profile-details {
  background: #f0f2f5;
  border-radius: 8px;
  padding: 15px;
}

.section-title {
  font-size: 20px;
  font-weight: 700;
  margin-bottom: 15px;
  padding-bottom: 10px;
  border-bottom: 1px solid #dddfe2;
}

.detail-item {
  display: flex;
  margin-bottom: 12px;
}

.detail-icon {
  width: 36px;
  height: 36px;
  background: #e4e6eb;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  margin-right: 10px;
  color: #65676b;
}

.detail-content h4 {
  font-size: 15px;
  color: #65676b;
  margin-bottom: 2px;
}

.detail-content p {
  font-size: 15px;
  color: #050505;
  font-weight: 500;
}

.profile-sidebar {
  display: flex;
  flex-direction: column;
  gap: 15px;
}

.sidebar-card {
  background: #f0f2f5;
  border-radius: 8px;
  padding: 15px;
}

.bio-content {
  font-size: 15px;
  line-height: 1.5;
  color: #050505;
}

.social-icons {
  display: flex;
  justify-content: center;
  gap: 15px;
  margin-top: 10px;
}

.social-icons a {
  width: 40px;
  height: 40px;
  border-radius: 50%;
  background: #e4e6eb;
  display: flex;
  align-items: center;
  justify-content: center;
  color: #65676b;
  text-decoration: none;
  transition: all 0.3s ease;
}

.social-icons a:hover {
  background: #1b74e4;
  color: #fff;
  transform: translateY(-3px);
}

.fb:hover { background: #4267B2 !important; }
.messenger:hover { background: #006AFF !important; }
.insta:hover { background: #E1306C !important; }
.telegram:hover { background: #0088CC !important; }
.email:hover { background: #34A853 !important; }

@media (max-width: 830px) {
  .profile-container {
    width: 100%;
  }
  
  .profile-content {
    grid-template-columns: 1fr;
  }
  
  .profile-header {
    flex-direction: column;
    align-items: center;
    text-align: center;
  }
  
  .profile-name-section {
    margin-left: 0;
    margin-top: 15px;
  }
}

<%

String volunemail=session.getAttribute("vemail").toString();

Connection con= dbconn.create();

PreparedStatement ps=con.prepareStatement("SELECT * FROM disastermanagement.voluntreg v where vemail='"+volunemail+"' ");

 ResultSet rs=ps.executeQuery();
 
 while(rs.next()) {
   String image=rs.getString(13);
%>
</style>
</head>
<body>
  <div class="profile-container">
    <div class="cover-photo">
      <!-- You could add a cover photo feature to your database later -->
      <img src="https://images.unsplash.com/photo-1518837695005-2083093ee35b?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1200&q=80" alt="Cover photo">
    </div>
    
    <div class="profile-info-container">
      <div class="profile-header">
        <div class="profile-img-container">
          <img src="Local/<%=image%>" alt="Profile picture">
        </div>
        
        <div class="profile-name-section">
          <h1 class="profile-name"><%=rs.getString(2)%></h1>
          <div class="profile-career"><%=rs.getString(7)%></div>
          
          <!-- <div class="profile-actions">
            <button class="btn btn-primary">
              <i class="fas fa-comment-dots"></i> Message
            </button>
            <button class="btn btn-secondary">
              <i class="fas fa-user-plus"></i> Follow
            </button>
          </div> -->
        </div>
      </div>
      
      <div class="profile-content">
        <div class="profile-details">
          <h2 class="section-title">About</h2>
          
          <div class="detail-item">
            <div class="detail-icon">
              <i class="fas fa-envelope"></i>
            </div>
            <div class="detail-content">
              <h4>Email</h4>
              <p><%=rs.getString(3)%></p>
            </div>
          </div>
          
          <div class="detail-item">
            <div class="detail-icon">
              <i class="fas fa-phone"></i>
            </div>
            <div class="detail-content">
              <h4>Phone No</h4>
              <p><%=rs.getString(4)%></p>
            </div>
          </div>
          
          <div class="detail-item">
            <div class="detail-icon">
              <i class="fas fa-birthday-cake"></i>
            </div>
            <div class="detail-content">
              <h4>Date of Birth</h4>
              <p><%=rs.getString(5)%></p>
            </div>
          </div>
          
          <div class="detail-item">
            <div class="detail-icon">
              <i class="fas fa-map-marker-alt"></i>
            </div>
            <div class="detail-content">
              <h4>Address</h4>
              <p><%=rs.getString(10)%></p>
            </div>
          </div>
        </div>
        
        <div class="profile-sidebar">
          <div class="sidebar-card">
            <h3 class="section-title">Intro</h3>
            <p class="bio-content">Volunteer dedicated to helping communities in need. Ready to assist during disasters and emergencies.</p>
          </div>
          
          <div class="sidebar-card">
            <h3 class="section-title">Connect</h3>
            <div class="social-icons">
              <a href="#" class="fb"><i class="fab fa-facebook-f"></i></a>
              <a href="#" class="messenger"><i class="fab fa-facebook-messenger"></i></a>
              <a href="#" class="insta"><i class="fab fa-instagram"></i></a>
              <a href="#" class="telegram"><i class="fab fa-telegram-plane"></i></a>
              <a href="#" class="email"><i class="far fa-envelope"></i></a>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
<% } %>
</body>
</html>