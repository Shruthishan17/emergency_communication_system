<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Weather Details</title>
<script src="https://maps.googleapis.com/maps/api/js?key=YOUR_GOOGLE_MAPS_API_KEY"></script>
<style>
#map { height: 400px; width: 100%; margin-bottom: 20px; }
</style>
</head>
<body>

<%
    double lat = Double.parseDouble(request.getParameter("lat"));
    double lng = Double.parseDouble(request.getParameter("lng"));
    String desc = request.getParameter("desc");
    int cloud = Integer.parseInt(request.getParameter("cloud"));
    double temp = Double.parseDouble(request.getParameter("temp"));
%>

<h2>Weather Details</h2>
<p>Description: <%= desc %></p>
<p>Clouds: <%= cloud %>%</p>
<p>Temperature: <%= temp %> °C</p>

<div id="map"></div>

<script>
function initMap() {
    var location = {lat: <%= lat %>, lng: <%= lng %>};
    var map = new google.maps.Map(document.getElementById('map'), {
        zoom: 12,
        center: location,
        mapTypeId: 'satellite'
    });
    var marker = new google.maps.Marker({
        position: location,
        map: map,
        title: 'Complaint Location'
    });
}
google.maps.event.addDomListener(window, 'load', initMap);
</script>

</body>
</html>
