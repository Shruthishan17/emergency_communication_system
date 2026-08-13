<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    
<%@page import="java.time.DayOfWeek" %>
<%@page import="java.time.LocalDate" %>   
    
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Disaster Complaint Reporting</title>
  <script src="https://cdn.tailwindcss.com"></script>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}

:root {
    --primary: #2563eb;
    --primary-dark: #1d4ed8;
    --secondary: #f97316;
    --danger: #dc2626;
    --success: #16a34a;
    --dark: #1e293b;
    --light: #f8fafc;
}

body {
    margin: 0;
    min-height: 100vh;
    display: flex;
    align-items: center;
    justify-content: center;
    background: linear-gradient(135deg, #1e3a8a 0%, #0f172a 100%);
    padding: 20px;
    position: relative;
    overflow-x: hidden;
}

body::before {
    content: "";
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    background: url('data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1440 320"><path fill="%23ffffff" fill-opacity="0.03" d="M0,128L48,117.3C96,107,192,85,288,112C384,139,480,213,576,218.7C672,224,768,160,864,138.7C960,117,1056,139,1152,149.3C1248,160,1344,160,1392,160L1440,160L1440,320L1392,320C1344,320,1248,320,1152,320C1056,320,960,320,864,320C768,320,672,320,576,320C480,320,384,320,288,320C192,320,96,320,48,320L0,320Z"></path></svg>') no-repeat bottom;
    background-size: cover;
}

.container {
    width: 100%;
    max-width: 900px;
    background: rgba(255, 255, 255, 0.08);
    backdrop-filter: blur(12px);
    border-radius: 16px;
    overflow: hidden;
    box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
    border: 1px solid rgba(255, 255, 255, 0.1);
    margin: 20px 0;
}

.header {
    background: linear-gradient(90deg, var(--primary) 0%, var(--primary-dark) 100%);
    padding: 25px 30px;
    color: white;
    display: flex;
    align-items: center;
    justify-content: space-between;
}

.header h2 {
    font-size: 26px;
    font-weight: 600;
    display: flex;
    align-items: center;
    gap: 12px;
}

.header h2 i {
    font-size: 28px;
}

.alert-banner {
    background: rgba(220, 38, 38, 0.15);
    color: #fecaca;
    padding: 12px 20px;
    font-size: 14px;
    display: flex;
    align-items: center;
    gap: 10px;
    border-bottom: 1px solid rgba(220, 38, 38, 0.3);
}

.alert-banner i {
    font-size: 18px;
}

.form-container {
    padding: 30px;
}

.form-grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 20px;
}

.form-group {
    margin-bottom: 18px;
}

.form-group.full-width {
    grid-column: 1 / span 2;
}

.form-group label {
    display: block;
    margin-bottom: 8px;
    color: #e2e8f0;
    font-weight: 500;
    font-size: 14px;
    display: flex;
    align-items: center;
    gap: 6px;
}

.form-group label i {
    color: var(--primary);
    font-size: 16px;
}

.form-control {
    width: 100%;
    padding: 14px 16px;
    border-radius: 10px;
    border: 1px solid rgba(255, 255, 255, 0.1);
    background: rgba(0, 0, 0, 0.2);
    color: white;
    font-size: 15px;
    transition: all 0.3s ease;
}

.form-control:focus {
    outline: none;
    border-color: var(--primary);
    box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.3);
}

.form-control::placeholder {
    color: #94a3b8;
}

select.form-control {
    appearance: none;
    background-image: url("data:image/svg+xml;charset=UTF-8,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='white' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3e%3cpolyline points='6 9 12 15 18 9'%3e%3c/polyline%3e%3c/svg%3e");
    background-repeat: no-repeat;
    background-position: right 16px center;
    background-size: 16px;
}

.urgency-notice {
    background: rgba(249, 115, 22, 0.15);
    border: 1px solid rgba(249, 115, 22, 0.3);
    border-radius: 10px;
    padding: 15px;
    margin: 20px 0;
    display: flex;
    align-items: center;
    gap: 12px;
    grid-column: 1 / span 2;
}

.urgency-notice i {
    color: var(--secondary);
    font-size: 22px;
}

.urgency-notice p {
    color: #fed7aa;
    font-size: 14px;
    line-height: 1.5;
}

.button-container {
    grid-column: 1 / span 2;
    margin-top: 15px;
}

.submit-btn {
    width: 100%;
    padding: 16px;
    background: linear-gradient(90deg, var(--primary) 0%, var(--primary-dark) 100%);
    border: none;
    border-radius: 10px;
    color: white;
    font-size: 17px;
    font-weight: 600;
    cursor: pointer;
    transition: all 0.3s ease;
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 10px;
}

.submit-btn:hover {
    background: linear-gradient(90deg, var(--primary-dark) 0%, var(--primary) 100%);
    transform: translateY(-2px);
    box-shadow: 0 6px 15px rgba(37, 99, 235, 0.4);
}

.submit-btn:active {
    transform: translateY(0);
}

.required-field::after {
    content: "*";
    color: var(--danger);
    margin-left: 4px;
}

@media (max-width: 768px) {
    .form-grid {
        grid-template-columns: 1fr;
    }
    
    .form-group.full-width {
        grid-column: 1;
    }
    
    .urgency-notice {
        grid-column: 1;
    }
    
    .button-container {
        grid-column: 1;
    }
    
    .header {
        flex-direction: column;
        text-align: center;
        gap: 10px;
    }
}

.emergency-contact {
    text-align: center;
    margin-top: 25px;
    color: #94a3b8;
    font-size: 14px;
    grid-column: 1 / span 2;
}

.emergency-contact a {
    color: var(--secondary);
    text-decoration: none;
    font-weight: 600;
}

.emergency-contact a:hover {
    text-decoration: underline;
}
</style>

<%
LocalDate today = LocalDate.now();
DayOfWeek dayOfWeek = today.getDayOfWeek();
System.out.println("Today's day of the week: " + dayOfWeek);	
%>

<body>
<div class="container">
    <div class="header">
        <h2><i class="fas fa-exclamation-triangle"></i> DISASTER COMPLAINT REPORT</h2>
        <div class="current-date"><%= today.toString() %></div>
    </div>
    
    <div class="alert-banner">
        <i class="fas fa-info-circle"></i>
        <span>Please provide accurate information to help us respond quickly to the emergency.</span>
    </div>

    <div class="form-container">
        <form action="publiccompl" method="post" id="disasterForm">
            <div class="form-grid">
                <!-- Full Name -->
                <div class="form-group">
                    <label for="fullName" class="required-field"><i class="fas fa-user"></i> Full Name</label>
                    <input type="text" name="name" id="fullName" class="form-control" placeholder="Enter your full name" required>
                </div>

                <!-- Email -->
                <div class="form-group">
                    <label for="email" class="required-field"><i class="fas fa-envelope"></i> Email</label>
                    <input type="email" name="compemail" id="email" class="form-control" placeholder="Enter your email address" required>
                </div>

                <!-- Phone -->
                <div class="form-group">
                    <label for="contactNumber" class="required-field"><i class="fas fa-phone"></i> Phone Number</label>
                    <input type="tel" name="number" pattern="[0-9]{10}" id="contactNumber" class="form-control" placeholder="10-digit phone number" required>
                </div>


				<!-- Aadhaar -->
<!-- Aadhaar -->
<div class="form-group">
  <label for="aadharNumber" class="required-field">
    <i class="fas fa-id-card"></i> Aadhaar Number
  </label>
  <input type="text" name="aadhar" id="aadharNumber"
         class="form-control" placeholder="12-digit Aadhaar number" 
         maxlength="12" required
         oninput="validateAadhaar(this)">
  <small id="aadharError" style="color: red; display: none;">Invalid Aadhaar number</small>
</div>
	


                <!-- Date of Incident -->
                <div class="form-group">
                    <label for="dob" class="required-field"><i class="fas fa-calendar-day"></i> Date of Incident</label>
                    <input type="date" name="disdate" id="dob" class="form-control" required>
                </div>

                <!-- Disaster Type -->
                <div class="form-group">
                    <label for="disasterType" class="required-field"><i class="fas fa-cloud-bolt"></i> Disaster Type</label>
                    <select id="disasterType" name="disastertype" class="form-control" required>
                        <option value="" disabled selected>Select disaster type</option>
                        <option value="Natural Disaster">Natural Disaster</option>
                        <option value="Man-Made Disaster">Man-Made Disaster</option>
                    </select>
                </div>

                <!-- Affected People -->
                <div class="form-group">
                    <label for="numPeople" class="required-field"><i class="fas fa-users"></i> Affected People</label>
                    <input type="number" id="numPeople" name="noofpeople" class="form-control" placeholder="Number of affected people" min="1" required>
                </div>

                <!-- Victims -->
                <div class="form-group">
                    <label for="victimCount" class="required-field"><i class="fas fa-band-aid"></i> Victims</label>
                    <input type="number" id="victimCount" name="victpeople" class="form-control" placeholder="Number of victims" min="0" required>
                </div>

                <!-- Zone -->
                <div class="form-group">
                    <label for="zone" class="required-field"><i class="fas fa-map-marker-alt"></i> Zone</label>
                    <select id="zone" name="zone" class="form-control" required>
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

                <!-- Disaster Time -->
                <div class="form-group">
                    <label for="disasterTime" class="required-field"><i class="fas fa-clock"></i> Disaster Time</label>
                    <input type="time" name="disastime" id="disasterTime" class="form-control" required>
                </div>

                <!-- About Disaster -->
                <div class="form-group full-width">
                    <label for="aboutDisaster" class="required-field"><i class="fas fa-file-alt"></i> About Disaster</label>
                    <textarea id="aboutDisaster" name="aboutdis" class="form-control" placeholder="Please describe the disaster in detail" rows="3" required></textarea>
                </div>

                <!-- Address -->
                <div class="form-group full-width">
                    <label for="address" class="required-field"><i class="fas fa-home"></i> Address</label>
                    <textarea id="address" name="compaddress" class="form-control" placeholder="Enter the complete address of the incident" rows="2" required></textarea>
                </div>

                <!-- Map Link & Use My Location -->
                <div class="form-group full-width">
                    <label for="mapLink" class="required-field"><i class="fas fa-map-pin"></i> Map Link</label>
                    <input type="url" name="maplink" id="mapLink" class="form-control" placeholder="Paste Google Maps link of the location" required>
                    <div style="margin-top:10px; display:flex; gap:10px; flex-wrap:wrap;">
                        <button type="button" id="useMyLocationBtn" class="submit-btn" style="padding:8px 12px; font-size:14px;">
                          <i class="fas fa-location-crosshairs"></i> Use my location
                        </button>
                    </div>
                </div>

                <!-- Latitude & Longitude -->
                <div class="form-group">
                 <label for="latitudeDisplay"><i class="fas fa-map-marker-alt"></i> Latitude</label>
                 <input type="text" id="latitudeDisplay" class="form-control" placeholder="Latitude will appear here">
                 <!--  <input type="text" id="latitudeDisplay" class="form-control" readonly placeholder="Latitude will appear here"> -->
                  <input type="hidden" name="latitude" id="latitudeInput">
                </div>
                <div class="form-group">
                  <label for="longitudeDisplay"><i class="fas fa-map-marker-alt"></i> Longitude</label>
                  <input type="text" id="longitudeDisplay" class="form-control" placeholder="Longitude will appear here">
               <!--    <input type="text" id="longitudeDisplay" class="form-control" readonly placeholder="Longitude will appear here"> -->
                  <input type="hidden" name="longitude" id="longitudeInput">
                </div>

                <!-- Hidden Day -->
                <input type="hidden" name="disday" value="<%=dayOfWeek%>">

                <!-- Urgency Notice -->
                <div class="urgency-notice">
                    <i class="fas fa-exclamation-circle"></i>
                    <p>This form is for reporting emergency disaster situations. Please ensure all information is accurate to facilitate a quick response from emergency services.</p>
                </div>

                <!-- Submit Button -->
                <div class="button-container">
                    <button type="submit" class="submit-btn">
                        <i class="fas fa-paper-plane"></i> SUBMIT REPORT
                    </button>
                </div>

                <div class="emergency-contact">
                    For immediate assistance, call emergency services at <a href="tel:108">108</a> or <a href="tel:102">102</a>
                </div>
            </div>
        </form>
    </div>
</div>

<script>
// ------------------- JS LOGIC -------------------

// Set Lat/Lon in form
function setCoords(lat, lon) {
    document.getElementById('latitudeDisplay').value = lat;
    document.getElementById('longitudeDisplay').value = lon;
    document.getElementById('latitudeInput').value = lat;
    document.getElementById('longitudeInput').value = lon;
    document.getElementById('mapLink').value = `https://www.google.com/maps?q=${lat},${lon}`;
}

// Use Browser Location
document.getElementById('useMyLocationBtn').addEventListener('click', function() {
    if (!navigator.geolocation) { alert("Geolocation not supported"); return; }
    navigator.geolocation.getCurrentPosition(function(pos) {
        const lat = pos.coords.latitude.toFixed(6);
        const lon = pos.coords.longitude.toFixed(6);
        setCoords(lat, lon);
        alert("Location captured!");
    }, function(err) { alert("Error: " + err.message); }, {enableHighAccuracy:true, timeout:10000});
});

// Parse Lat/Lon from Google Maps URL
function parseLatLonFromURL(url) {
    try {
        const match = url.match(/@(-?\d+\.\d+),(-?\d+\.\d+)/);
        if (match) return {lat: parseFloat(match[1]).toFixed(6), lon: parseFloat(match[2]).toFixed(6)};
        else return null;
    } catch(e) { return null; }
}

// Validate Form
function validateForm() {
    const form = document.getElementById('disasterForm');
    const inputs = form.querySelectorAll('input, select, textarea');
    let isValid = true;

    inputs.forEach(input => {
        if (input.hasAttribute('required') && !input.value) { isValid = false; input.style.borderColor = '#dc2626'; }
        else input.style.borderColor = 'rgba(255, 255, 255, 0.1)';
    });

    // Email Validation
    const email = document.getElementById('email');
    const emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    if (!emailPattern.test(email.value)) { alert('Enter a valid email'); email.style.borderColor = '#dc2626'; return false; }

    // Phone Validation
    const phone = document.getElementById('contactNumber');
    if (!/^\d{10}$/.test(phone.value)) { alert('Enter a valid 10-digit phone number'); phone.style.borderColor = '#dc2626'; return false; }

    // Affected People Validation
    const affectedPeople = document.getElementById('numPeople');
    if (affectedPeople.value < 1) { alert('Number of affected people must be at least 1'); affectedPeople.style.borderColor = '#dc2626'; return false; }

    // Lat/Lon check
    let lat = document.getElementById('latitudeInput').value;
    let lon = document.getElementById('longitudeInput').value;
    if (!lat || !lon) {
        const coords = parseLatLonFromURL(document.getElementById('mapLink').value);
        if (coords) setCoords(coords.lat, coords.lon);
        else { alert("Provide location via 'Use My Location' or Google Maps URL"); return false; }
    }

    return true;
}

// Add submit validation
document.getElementById('disasterForm').addEventListener('submit', function(e){
    if (!validateForm()) e.preventDefault();
});

window.addEventListener('load', function() {
    if (navigator.geolocation) {
        navigator.geolocation.getCurrentPosition(
            function(position) {
                const lat = position.coords.latitude.toFixed(6);
                const lon = position.coords.longitude.toFixed(6);
                
                // Set hidden inputs
                document.getElementById('latitudeInput').value = lat;
                document.getElementById('longitudeInput').value = lon;
                
                // Display fields (optional)
                document.getElementById('latitudeDisplay').value = lat;
                document.getElementById('longitudeDisplay').value = lon;
                
                // Auto-fill Google Maps link
                document.getElementById('mapLink').value = `https://www.google.com/maps?q=${lat},${lon}`;
            },
            function(error) {
                alert('Error fetching location: ' + error.message);
            },
            { enableHighAccuracy: true, timeout: 10000 }
        );
    } else {
        alert('Geolocation is not supported by your browser.');
    }
});

function parseLatLonFromURL(url) {
    try {
        const match = url.match(/@(-?\d+\.\d+),(-?\d+\.\d+)/);
        if (match) return {lat: parseFloat(match[1]).toFixed(6), lon: parseFloat(match[2]).toFixed(6)};
        else return null;
    } catch(e) { return null; }
}

// Add this to auto-update lat/lon when user pastes a Google Maps URL
document.getElementById('mapLink').addEventListener('input', function() {
    const coords = parseLatLonFromURL(this.value);
    if (coords) {
        document.getElementById('latitudeDisplay').value = coords.lat;
        document.getElementById('longitudeDisplay').value = coords.lon;
        document.getElementById('latitudeInput').value = coords.lat;
        document.getElementById('longitudeInput').value = coords.lon;
    }
});

function validateAadhaar(input) {
    let value = input.value;

    // Remove non-digits
    value = value.replace(/\D/g, '');
    input.value = value;

    // Error message element
    const error = document.getElementById("aadharError");

    // Check conditions
    if (value.length !== 12 || !/^[2-9]\d{11}$/.test(value)) {
        error.style.display = "block";
        input.setCustomValidity("Invalid Aadhaar number");
    } else {
        error.style.display = "none";
        input.setCustomValidity("");
    }
}
</script>
</body>
</html>