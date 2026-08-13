<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>shelter home</title>
<!-- Add Font Awesome for icons -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>

<style>

* {
  box-sizing: border-box;
}

html {
  margin: 0;
  padding: 0;
}

body{
  margin:0;
  padding: 0;
  background: linear-gradient(rgba(0, 0, 0, 0.35), rgba(0, 0, 0, 0.35)), url("https://starhaveninc.org/storage/2020/03/emergency-shelter-1200x755.jpg") no-repeat;
  background-size: cover;
  color: black;
  font-family: "open sans";
  height: 100vh;
  display: flex;
  flex-direction: column;
  justify-content: space-between;
}

/* ------------------------ NAVBAR ----------------*/


header{
  display:flex;
  justify-content: space-between;
  color: white;
  background: rgba(0,0,0,0.2)
}

header div{
  display:flex;
  justify-content: space-between;
  align-items: center;
  font-family: Pacifico;
  margin: 0 2rem;
}

header div i{
  font-size: 2rem;
  margin: 1rem;
}


header nav{
  padding: 1rem 2rem;
  display: flex;
  align-items: center;
}

nav ul {
  display: flex;
  align-items: center;
  margin: 0;
  padding: 0;
}

nav ul li{
  list-style: none;
  display: inline;
  text-transform: uppercase;
  font-weight: bold;
  letter-spacing: 5px;
}

nav li a{
  padding: 1rem;
  margin: 1rem;
  text-decoration: none;
  color: white;
  transition: all 250ms ease-in;
}

nav li a:hover{
  background: rgba(255,255,255,.3);
  color: black;
}

/* Logout icon styles */
.logout-icon {
  margin-left: 1.5rem;
  font-size: 1.5rem;
  color: white;
  cursor: pointer;
  transition: all 250ms ease-in;
}

.logout-icon:hover {
  color: #ff4d4d;
  transform: scale(1.1);
}

/* ------------------------ TOP SECTION ----------------*/

.titles{
  color: white;
  text-align: center;
  width: 50vw;
  margin: 0 auto;
}

.titles h1{
  font-family: Pacifico;
  font-size: 5rem;
  margin-bottom: 0;
  text-shadow: 1px 1px 0 black;

}

.titles p{
  letter-spacing: 3px;
  text-shadow: 1px 1px 0 black;
}

/* ------------------------ BOT SECTION ----------------*/

.container-boxes{
  margin: 0 auto;
  padding: 0;
  display:flex;
  justify-content: space-around;
  align-items: flex-end;
  max-width: 80vw;
}

.box{
  background: rgba(255,255,255,.1);
  margin: 1rem;
  padding: .5rem;
  display: flex;
  justify-content: space-between;
  align-items: center;
  max-width: 350px;
  max-height: 180px;
  min-height: 180px;
  transition: all 250ms ease-out;
}

.box:hover{
  background: rgba(255,255,255,.7);
  transform: translateY(-20%);
}

.box a{
  text-decoration: none;
  color: black;
}

.icon{
  font-size: 3rem;
  padding: 1rem;
}

.text h3{
  text-transform: uppercase;
  letter-spacing: 4px;
  margin-bottom: 0;
}

.text p{
  margin-top: 1rem;
  line-height: 1.5rem;
  text-align: left;
}

.text{
  padding: .5rem;
}


/* MEDIAQUERIES */


@media (max-width: 1160px){
   .icon{
    font-size: 2rem;
    padding: 0.5rem;
  }
  .text h3{
    text-transform: uppercase;
    letter-spacing: 4px;
    margin-bottom: 0;
    font-size: 1rem;
  }

  .text p{
    margin-top: 1rem;
    line-height: 1.5rem;
    text-align: left;
    font-size: .8rem;
  }
  nav li a:hover{
  background: none;
  color: black;
  }
  .logout-icon {
    font-size: 1.3rem;
    margin-left: 1rem;
  }
}


@media (max-width: 850px){
  body{
    height: 100%;
  }
  .container-boxes{
    flex-direction: column;
  }
  .box:hover{
    background: rgba(255,255,255,.7);
    transform: none;
  }
  .titles h1{
  font-size: 3rem;
  }
  header {
    flex-direction: column;
    align-items: center;
  }
  header nav {
    padding: 0.5rem;
  }
  nav ul {
    flex-wrap: wrap;
    justify-content: center;
  }
  nav li a {
    padding: 0.5rem;
    margin: 0.5rem;
  }
  .logout-icon {
    margin: 0.5rem;
  }
}

</style>
<body>

  <header>
    <div>
      <i class="fas fa-atom"></i>
      <p>S H E L T E R</p>
    </div>
    <nav>
   
      <ul>
  <li>
    <a href="index.jsp">
      <!-- Home Icon -->
      <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" fill="currentColor" viewBox="0 0 16 16">
        <path d="M8 .5l-6.5 6V15h5v-4h3v4h5V6.5L8 .5z"/>
      </svg>
      Home
    </a>
  </li>

  <li>
    <a href="disassheltview.jsp">
      <!-- Disaster Icon (warning triangle) -->
      <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" fill="currentColor" viewBox="0 0 16 16">
        <path d="M7.938 2.016a1 1 0 0 1 1.125 0l6.857 4.762a1 1 0 0 1 .38 1.113l-2.618 8.09a1 1 0 0 1-.95.69H3.268a1 1 0 0 1-.95-.69L-.3 7.891a1 1 0 0 1 .38-1.113L7.938 2.016zM8 6a.905.905 0 0 0-.9.9v2.7a.9.9 0 1 0 1.8 0V6.9A.905.905 0 0 0 8 6zm0 6.002a1 1 0 1 0 0-2.002 1 1 0 0 0 0 2.002z"/>
      </svg>
      Disaster
    </a>
  </li>

  <li>
    <a href="shelterviewapproved.jsp">
      <!-- History Icon (clock) -->
      <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" fill="currentColor" viewBox="0 0 16 16">
        <path d="M8 3.5a.5.5 0 0 1 .5.5v4.25l3.5 2.1a.5.5 0 1 1-.5.866l-4-2.4A.5.5 0 0 1 7.5 8V4a.5.5 0 0 1 .5-.5z"/>
        <path d="M8 16A8 8 0 1 0 8 0a8 8 0 0 0 0 16zM1.5 8A6.5 6.5 0 1 1 8 14.5 6.507 6.507 0 0 1 1.5 8z"/>
      </svg>
      History
    </a>
  </li>


        <!-- Logout icon -->
        <li><a href="javascript:void(0)" onclick="logout()" class="logout-icon" title="Logout">
            <i class="fas fa-sign-out-alt"></i>
          </a>
        </li>
      </ul>
    </nav>
  </header>

  <!-- JavaScript function for logout -->
  <script>
    function logout() {
      if(confirm("Are you sure you want to logout?")) {
        window.location.href = "shelterslog.jsp";
      }
    }
  </script>
      
</body>
</html>