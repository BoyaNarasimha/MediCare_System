<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="com.hospital.dao.*,com.hospital.model.*,java.util.List" %>
<%
    if(session.getAttribute("user")==null){response.sendRedirect("../login.jsp");return;}
    Doctor doctor = (Doctor)session.getAttribute("doctor");
    int doctorId = doctor.getDoctorId();
    AppointmentDAO adao = new AppointmentDAO();
    List<Appointment> appointments = adao.getAppointmentsByDoctor(doctorId);
    String fullName = (String)session.getAttribute("fullName");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Doctor Dashboard - MediCare</title>
    <link rel="stylesheet" href="../css/style.css">
</head>
<body>
<nav class="navbar">
    <div class="nav-brand">🏥 MediCare Hospital</div>
    <div class="nav-right">
        <span>👨‍⚕️ <%= fullName %></span>
        <a href="../LogoutServlet" class="btn btn-logout">Logout</a>
    </div>
</nav>
<div class="dashboard-container">
    <div class="welcome-banner">
        <h2>Welcome, <%= fullName %>! 👨‍⚕️</h2>
        <p>Specialization: <%= doctor.getSpecialization() %></p>
    </div>
    <div class="cards-grid">
        <div class="card">
            <div class="card-icon">📅</div>
            <h3>Total Appointments</h3>
            <p style="font-size:32px;font-weight:800;color:#4f46e5;">
                <%= appointments.size() %>
            </p>
        </div>
        <div class="card">
            <div class="card-icon">✅</div>
            <h3>Confirmed</h3>
            <p style="font-size:32px;font-weight:800;color:#22c55e;">
                <% int c=0; for(Appointment a:appointments)
                   if("Confirmed".equals(a.getStatus()))c++; %><%= c %>
            </p>
        </div>
        <div class="card">
            <div class="card-icon">⏳</div>
            <h3>Pending</h3>
            <p style="font-size:32px;font-weight:800;color:#f59e0b;">
                <% int p=0; for(Appointment a:appointments)
                   if("Pending".equals(a.getStatus()))p++; %><%= p %>
            </p>
        </div>
    </div>

    <div class="section-title">📋 My Appointments</div>
    <div class="table-container">
        <table class="data-table">
            <thead>
                <tr><th>#</th><th>Patient</th><th>Date</th>
                    <th>Time</th><th>Symptoms</th><th>Status</th>
                </tr>
            </thead>
            <tbody>
                <% int i=1; for(Appointment a : appointments) { %>
                <tr>
                    <td><%= i++ %></td>
                    <td><%= a.getPatientName() %></td>
                    <td><%= a.getAppointmentDate() %></td>
                    <td><%= a.getAppointmentTime() %></td>
                    <td><%= a.getSymptoms() %></td>
                    <td><span class="badge
                        <%= a.getStatus().equals("Confirmed")?"badge-pass":
                           a.getStatus().equals("Cancelled")?"badge-fail":
                           "badge-pending" %>">
                        <%= a.getStatus() %>
                    </span></td>
                </tr>
                <% } %>
            </tbody>
        </table>
    </div>
</div>
</body>
</html>