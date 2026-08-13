package servlet;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.json.JSONObject;

import Bean.AES2;
import Bean.publiccomp;
import Imple.Imple;
import Inter.Inter;
import dbcon.dbconn;

import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/publiccompl")
public class publiccompl extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public publiccompl() {
        super();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // --- Fetch parameters with null checks ---
        String name = request.getParameter("name") != null ? request.getParameter("name") : "";
        String commail = request.getParameter("compemail") != null ? request.getParameter("compemail") : "";
        String comnumber = request.getParameter("number") != null ? request.getParameter("number") : "";
        String disasterdate = request.getParameter("disdate") != null ? request.getParameter("disdate") : "";
        String disasterday = request.getParameter("disday") != null ? request.getParameter("disday") : "";
        String type = request.getParameter("disastertype") != null ? request.getParameter("disastertype") : "";
        String noofpeople = request.getParameter("noofpeople") != null ? request.getParameter("noofpeople") : "";
        String victmpeople = request.getParameter("victpeople") != null ? request.getParameter("victpeople") : "";
        String zone = request.getParameter("zone") != null ? request.getParameter("zone") : "";
        String aboutdisaster = request.getParameter("aboutdis") != null ? request.getParameter("aboutdis") : "";
        String complaineraddress = request.getParameter("compaddress") != null ? request.getParameter("compaddress") : "";
        String maplink = request.getParameter("maplink") != null ? request.getParameter("maplink") : "";
        String latitude = request.getParameter("latitude") != null ? request.getParameter("latitude") : "";
        String longitude = request.getParameter("longitude") != null ? request.getParameter("longitude") : "";
        String aadhar = request.getParameter("aadhar") != null ? request.getParameter("aadhar") : "";
        String disastertime = request.getParameter("disastime") != null ? request.getParameter("disastime") : "";

        // --- Prepare publiccomp bean ---
        publiccomp ob = new publiccomp();
        ob.setName(name);
        ob.setCompemail(commail);
        ob.setNumber(comnumber);
        ob.setDisdate(disasterdate);
        ob.setDisday(disasterday);
        ob.setDisastertype(type);
        ob.setNoofpeople(noofpeople);
        ob.setVictpeople(victmpeople);
        ob.setZone(zone);
        ob.setAboutdis(aboutdisaster);
        ob.setCompaddress(complaineraddress);
        ob.setMaplink(maplink);
        ob.setLatitude(latitude);
        ob.setLongitude(longitude);
        ob.setAadhar(aadhar);
        ob.setDisastime(disastertime);

        // --- Fetch weather from OpenWeatherMap ---
        String API_KEY = "66d0f057cc48980eb13fae45cbe5f7c8";
        String urlString = "https://api.openweathermap.org/data/2.5/weather?lat=" 
                            + latitude + "&lon=" + longitude + "&appid=" + API_KEY + "&units=metric";

        try {
            URL url = new URL(urlString);
            HttpURLConnection conn = (HttpURLConnection) url.openConnection();
            conn.setRequestMethod("GET");
            conn.connect();

            BufferedReader br = new BufferedReader(new InputStreamReader(conn.getInputStream()));
            StringBuilder sb = new StringBuilder();
            String line;
            while ((line = br.readLine()) != null) {
                sb.append(line);
            }
            br.close();

            JSONObject json = new JSONObject(sb.toString());

            String weatherDesc = json.getJSONArray("weather").getJSONObject(0).getString("description");
            int cloudPercent = json.getJSONObject("clouds").getInt("all");
            double temp = json.getJSONObject("main").getDouble("temp");

            ob.setWeatherDesc(weatherDesc);
            ob.setCloudPercent(cloudPercent);
            ob.setTemp(temp);

        } catch (Exception e) {
            e.printStackTrace();
            System.out.println("Weather API unreachable, using defaults");
            ob.setWeatherDesc("Unknown");
            ob.setCloudPercent(0);
            ob.setTemp(0.0);
        }

        // --- Insert complaint and blockchain ---
        Inter sd = new Imple();
        int inserted = sd.disastercomplaint(ob);

        if (inserted == 1) {
            try (Connection con = dbconn.create()) {
                AES2 aes = new AES2();
                aes.init(); // Initialize once

                PreparedStatement ps = con.prepareStatement(
                        "INSERT INTO disastermanagement.encryptcomplaint VALUES(id,?,?,?,?,?,?,?,?,?,?,?,?,?)");

                ps.setString(1, aes.encrypt(name));
                ps.setString(2, aes.encrypt(commail));
                ps.setString(3, aes.encrypt(comnumber));
                ps.setString(4, aes.encrypt(disasterdate));
                ps.setString(5, aes.encrypt(disasterday));
                ps.setString(6, aes.encrypt(type));
                ps.setString(7, aes.encrypt(noofpeople));
                ps.setString(8, aes.encrypt(victmpeople));
                ps.setString(9, aes.encrypt(zone));
                ps.setString(10, aes.encrypt(aboutdisaster));
                ps.setString(11, aes.encrypt(complaineraddress));
                ps.setString(12, aes.encrypt(maplink));
                ps.setString(13, aes.encrypt(disastertime));

                ps.executeUpdate();
            } catch (Exception e) {
                e.printStackTrace();
            }
            response.sendRedirect("success.jsp");
        } else {
            response.sendRedirect("error.jsp");
        }
    }
}


















