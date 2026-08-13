<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Volunteer Registration</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
/* Reset & Base */
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
  font-family: 'Poppins', sans-serif;
}

@import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap');

body {
  display: flex;
  align-items: center;
  justify-content: center;
  min-height: 100vh;
  background: linear-gradient(135deg, #1a2a6c, #b21f1f, #fdbb2d);
  background-size: 400% 400%;
  animation: gradientBG 15s ease infinite;
  padding: 20px;
}

@keyframes gradientBG {
  0% { background-position: 0% 50%; }
  50% { background-position: 100% 50%; }
  100% { background-position: 0% 50%; }
}

/* Container */
.container {
  width: 900px;
  background: rgba(255, 255, 255, 0.12);
  backdrop-filter: blur(20px);
  padding: 40px;
  border-radius: 20px;
  box-shadow: 0 15px 35px rgba(0, 0, 0, 0.4);
  color: #fff;
  animation: fadeIn 1s ease-in-out;
  border: 1px solid rgba(255, 255, 255, 0.1);
  position: relative;
  overflow: hidden;
}

.container::before {
  content: '';
  position: absolute;
  top: -50%;
  left: -50%;
  width: 200%;
  height: 200%;
  background: radial-gradient(circle, rgba(255,255,255,0.1) 0%, transparent 70%);
  transform: rotate(0deg);
  z-index: -1;
}

@keyframes fadeIn {
  from {
    opacity: 0;
    transform: translateY(20px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

.container h2 {
  font-size: 32px;
  font-weight: 700;
  margin-bottom: 30px;
  text-align: center;
  letter-spacing: 1px;
  background: linear-gradient(to right, #ff7e5f, #feb47b);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  position: relative;
  padding-bottom: 15px;
}

.container h2::after {
  content: '';
  position: absolute;
  bottom: 0;
  left: 50%;
  transform: translateX(-50%);
  width: 100px;
  height: 4px;
  background: linear-gradient(to right, #ff7e5f, #feb47b);
  border-radius: 2px;
}

/* Form Layout */
.content {
  display: grid;
  grid-template-columns: repeat(2, 1fr);
  gap: 20px;
}

.box-content {
  display: flex;
  flex-direction: column;
  background: rgba(255, 255, 255, 0.1);
  padding: 20px;
  border-radius: 15px;
  box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
  transition: all 0.3s ease;
  position: relative;
  overflow: hidden;
}

.box-content::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  width: 5px;
  height: 100%;
  background: linear-gradient(to bottom, #ff7e5f, #feb47b);
  transition: width 0.3s ease;
}

.box-content:hover {
  transform: translateY(-5px);
  box-shadow: 0 12px 25px rgba(0, 0, 0, 0.3);
}

.box-content:hover::before {
  width: 100%;
  opacity: 0.1;
}

.box-content label {
  font-size: 14px;
  font-weight: 600;
  margin-bottom: 10px;
  color: #fff;
  z-index: 1;
  display: flex;
  align-items: center;
}

.box-content label i {
  margin-right: 10px;
  color: #feb47b;
}

/* Inputs & Select */
.box-content input,
.box-content select {
  height: 45px;
  border-radius: 10px;
  border: none;
  outline: none;
  padding: 0 15px;
  font-size: 14px;
  background: rgba(255, 255, 255, 0.15);
  color: #fff;
  transition: all 0.3s ease;
  z-index: 1;
}

.box-content input::placeholder {
  color: rgba(255, 255, 255, 0.7);
}

.box-content input:focus,
.box-content select:focus {
  background: rgba(255, 255, 255, 0.25);
  box-shadow: 0 0 15px rgba(254, 180, 123, 0.5);
}

/* File Upload */
.box-content input[type="file"] {
  padding: 10px;
  background: rgba(255, 255, 255, 0.1);
  cursor: pointer;
  height: auto;
}

.box-content input[type="file"]::-webkit-file-upload-button {
  background: linear-gradient(to right, #ff7e5f, #feb47b);
  border: none;
  border-radius: 8px;
  color: #fff;
  padding: 10px 15px;
  cursor: pointer;
  transition: all 0.3s ease;
  font-weight: 600;
}

.box-content input[type="file"]::-webkit-file-upload-button:hover {
  transform: translateY(-2px);
  box-shadow: 0 5px 15px rgba(254, 180, 123, 0.4);
}

/* Button */
.button-container {
  grid-column: span 2;
  margin-top: 30px;
  display: flex;
  justify-content: center;
}

.button-container button {
  width: 200px;
  padding: 16px;
  border: none;
  border-radius: 50px;
  font-size: 16px;
  font-weight: 600;
  color: #fff;
  background: linear-gradient(to right, #ff7e5f, #feb47b);
  cursor: pointer;
  transition: all 0.3s ease;
  box-shadow: 0 5px 15px rgba(254, 180, 123, 0.4);
  position: relative;
  overflow: hidden;
  z-index: 1;
}

.button-container button::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background: linear-gradient(to right, #feb47b, #ff7e5f);
  opacity: 0;
  transition: opacity 0.3s ease;
  z-index: -1;
}

.button-container button:hover {
  transform: translateY(-3px);
  box-shadow: 0 8px 20px rgba(254, 180, 123, 0.6);
}

.button-container button:hover::before {
  opacity: 1;
}

.button-container button:active {
  transform: translateY(1px);
}

/* Responsive Design */
@media (max-width: 920px) {
  .container {
    width: 100%;
    padding: 30px 20px;
  }
  
  .content {
    grid-template-columns: 1fr;
  }
  
  .button-container {
    grid-column: 1;
  }
}

/* Password strength indicator */
.password-strength {
  height: 5px;
  margin-top: 8px;
  border-radius: 5px;
  background: #eee;
  overflow: hidden;
}

.strength-bar {
  height: 100%;
  width: 0;
  transition: width 0.3s, background 0.3s;
}

/* Form validation styles */
.box-content input:invalid:not(:placeholder-shown) {
  border: 2px solid #ff4757;
}

.box-content input:valid:not(:placeholder-shown) {
  border: 2px solid #2ed573;
}

/* Animation for form elements */
.box-content {
  animation: slideIn 0.5s ease forwards;
  opacity: 0;
}

@keyframes slideIn {
  from {
    opacity: 0;
    transform: translateY(20px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

/* Delay animations for each form element */
.box-content:nth-child(1) { animation-delay: 0.1s; }
.box-content:nth-child(2) { animation-delay: 0.2s; }
.box-content:nth-child(3) { animation-delay: 0.3s; }
.box-content:nth-child(4) { animation-delay: 0.4s; }
.box-content:nth-child(5) { animation-delay: 0.5s; }
.box-content:nth-child(6) { animation-delay: 0.6s; }
.box-content:nth-child(7) { animation-delay: 0.7s; }
.box-content:nth-child(8) { animation-delay: 0.8s; }
.box-content:nth-child(9) { animation-delay: 0.9s; }
.box-content:nth-child(10) { animation-delay: 1.0s; }
.box-content:nth-child(11) { animation-delay: 1.1s; }
.box-content:nth-child(12) { animation-delay: 1.2s; }

/* Custom select arrow */
.box-content select {
  appearance: none;
  background-image: url("data:image/svg+xml;charset=UTF-8,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='white' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3e%3cpolyline points='6 9 12 15 18 9'%3e%3c/polyline%3e%3c/svg%3e");
  background-repeat: no-repeat;
  background-position: right 15px center;
  background-size: 16px;
  padding-right: 40px;
}
</style>
</head>
<body>

<div class="container">
  <form method="post" action="volunteerreg" enctype="multipart/form-data">
    <h2><i class="fas fa-hands-helping"></i> Volunteer Registration</h2>
    <div class="content">
      <div class="box-content">
        <label for="fullname"><i class="fas fa-user"></i> Full Name</label>
        <input type="text" name="volname" id="fullname" placeholder="Enter your Full Name" required>
      </div>
      <div class="box-content">
        <label for="email"><i class="fas fa-envelope"></i> Email</label>
        <input type="email" name="volemail" id="email" placeholder="Enter your Email" required>
      </div>
      <div class="box-content">
        <label for="phone"><i class="fas fa-phone"></i> Emergency Contact Number</label>
        <input type="tel" name="volnumber" id="phone" pattern="[0-9]{10}" placeholder="Enter Phone Number" required>
      </div>
      <div class="box-content">
        <label for="dob"><i class="fas fa-calendar"></i> Date Of Birth</label>
        <input type="date" name="dateofbirth" id="dob" required>
      </div>
      <div class="box-content">
        <label for="volunteeringDay"><i class="fas fa-calendar-day"></i> Day For Volunteering</label>
        <select name="volday" id="volunteeringDay">
          <option>Monday</option>
          <option>Tuesday</option>
          <option>Wednesday</option>
          <option>Thursday</option>
          <option>Friday</option>
          <option>Saturday</option>
          <option>Sunday</option>
        </select>
      </div>
      <div class="box-content">
        <label for="volunteeringSkill"><i class="fas fa-tools"></i> Skills For Volunteering</label>
        <select name="volskill" id="volunteeringSkill">
          <option value="early_warning">Early Warning</option>
          <option value="disaster_triage">Disaster Triage</option>
          <option value="first_aid">First Aid</option>
          <option value="Search_and_Rescue">Search and Rescue</option>
          <option value="logistic_and_communication">Logistics & Communication</option>
          <option value="team_organizations">Team Organizations</option>
        </select>
      </div>
      <div class="box-content">
        <label for="applicationDate"><i class="fas fa-file-alt"></i> Date Of Application</label>
        <input type="date" name="dateapply" id="applicationDate" required>
      </div>
      <div class="box-content">
        <label for="occupation"><i class="fas fa-briefcase"></i> Occupation</label>
        <input type="text" name="voloccupation" id="occupation" placeholder="Enter Occupation" required>
      </div>
      <div class="box-content">
        <label for="address"><i class="fas fa-map-marker-alt"></i> Address</label>
        <input type="text" name="volAddress" id="address" placeholder="Enter Address" required>
      </div>
      <div class="box-content">
        <label for="password"><i class="fas fa-lock"></i> Password</label>
        <input type="password" name="volpass" id="password" placeholder="Enter Password" required>
        <div class="password-strength">
          <div class="strength-bar" id="password-strength-bar"></div>
        </div>
      </div>
      <div class="box-content">
        <label for="confirmPassword"><i class="fas fa-lock"></i> Confirm Password</label>
        <input type="password" name="volcpass" id="confirmPassword" placeholder="Confirm Password" required>
      </div>
      <div class="box-content">
        <label for="volunteerImage"><i class="fas fa-camera"></i> Volunteer Image</label>
        <input type="file" name="filename" id="volunteerImage" accept="image/*" required>
      </div>
    </div>
    <div class="button-container">
      <button type="submit"><i class="fas fa-user-plus"></i> Register Now</button>
    </div>
  </form>
</div>

<script>
// Password strength indicator
const passwordInput = document.getElementById('password');
const strengthBar = document.getElementById('password-strength-bar');

passwordInput.addEventListener('input', function() {
  const password = passwordInput.value;
  let strength = 0;
  
  if (password.length >= 8) strength += 25;
  if (/[A-Z]/.test(password)) strength += 25;
  if (/[0-9]/.test(password)) strength += 25;
  if (/[^A-Za-z0-9]/.test(password)) strength += 25;
  
  strengthBar.style.width = strength + '%';
  
  if (strength < 50) {
    strengthBar.style.background = '#ff4757';
  } else if (strength < 75) {
    strengthBar.style.background = '#ffa502';
  } else {
    strengthBar.style.background = '#2ed573';
  }
});

// Confirm password validation
const confirmPasswordInput = document.getElementById('confirmPassword');

confirmPasswordInput.addEventListener('input', function() {
  if (passwordInput.value !== confirmPasswordInput.value) {
    confirmPasswordInput.style.borderColor = '#ff4757';
  } else {
    confirmPasswordInput.style.borderColor = '#2ed573';
  }
});
</script>

</body>
</html>