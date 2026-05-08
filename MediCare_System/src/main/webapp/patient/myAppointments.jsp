<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="com.hospital.dao.AppointmentDAO,com.hospital.model.Appointment,java.util.List" %>
<%
    if(session.getAttribute("user")==null){response.sendRedirect("../login.jsp");return;}
    int patientId = (Integer)session.getAttribute("patientId");
    AppointmentDAO dao = new AppointmentDAO();
    List<Appointment> list = dao.getAppointmentsByPatient(patientId);
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Appointments - MediCare</title>
    <link rel="stylesheet" href="../css/style.css">
</head>
<body>
<nav class="navbar">
    <div class="nav-brand">🏥 MediCare Hospital</div>
    <div class="nav-right">
        <a href="patientDashboard.jsp" class="btn btn-logout">← Dashboard</a>
        <a href="../LogoutServlet" class="btn btn-logout">Logout</a>
    </div>
</nav>
<div class="dashboard-container">
    <h2 style="margin-bottom:20px;">🗒️ My Appointments</h2>
    <% if(list.isEmpty()) { %>
        <div class="empty-state">No appointments found.
            <a href="bookAppointment.jsp">Book one now!</a>
        </div>
    <% } else { %>
    <div class="table-container">
        <table class="data-table">
            <thead>
                <tr><th>#</th><th>Doctor</th><th>Specialization</th>
                    <th>Date</th><th>Time</th><th>Symptoms</th><th>Status</th>
                </tr>
            </thead>
            <tbody>
                <% int i=1; for(Appointment a : list) { %>
                <tr>
                    <td><%= i++ %></td>
                    <td><%= a.getDoctorName() %></td>
                    <td><%= a.getSpecialization() %></td>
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
    <% } %>
</div>
</body>
</html>