<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="com.hospital.dao.*,com.hospital.model.*,java.util.List" %>
<%
    if(session.getAttribute("user")==null){response.sendRedirect("../login.jsp");return;}
    String fullName = (String)session.getAttribute("fullName");
    int patientId = (Integer)session.getAttribute("patientId");
    AppointmentDAO adao = new AppointmentDAO();
    List<Appointment> appointments = adao.getAppointmentsByPatient(patientId);
    BillDAO bdao = new BillDAO();
    List<Bill> bills = bdao.getBillsByPatient(patientId);
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Patient Dashboard - MediCare</title>
    <link rel="stylesheet" href="../css/style.css">
</head>
<body>
<nav class="navbar">
    <div class="nav-brand">🏥 MediCare Hospital</div>
    <div class="nav-right">
        <span>👤 <%= fullName %></span>
        <a href="../LogoutServlet" class="btn btn-logout">Logout</a>
    </div>
</nav>

<div class="dashboard-container">
    <div class="welcome-banner">
        <h2>Welcome, <%= fullName %>! 👋</h2>
        <p>Manage your appointments and health records here.</p>
    </div>

    <div class="cards-grid">
        <div class="card">
            <div class="card-icon">📅</div>
            <h3>Book Appointment</h3>
            <p>Schedule a visit with our doctors</p>
            <a href="bookAppointment.jsp" class="btn btn-primary">Book Now</a>
        </div>
        <div class="card">
            <div class="card-icon">🗒️</div>
            <h3>My Appointments</h3>
            <p><%= appointments.size() %> total appointments</p>
            <a href="myAppointments.jsp" class="btn btn-primary">View All</a>
        </div>
        <div class="card">
            <div class="card-icon">💳</div>
            <h3>My Bills</h3>
            <p><%= bills.size() %> total bills</p>
            <a href="myBills.jsp" class="btn btn-primary">View Bills</a>
        </div>
    </div>

    <div class="section-title">📅 Recent Appointments</div>
    <% if(appointments.isEmpty()) { %>
        <div class="empty-state">No appointments yet. Book your first appointment! 🏥</div>
    <% } else { %>
    <div class="table-container">
        <table class="data-table">
            <thead>
                <tr>
                    <th>#</th><th>Doctor</th><th>Specialization</th>
                    <th>Date</th><th>Time</th><th>Status</th>
                </tr>
            </thead>
            <tbody>
                <% int i=1; for(Appointment a : appointments) { %>
                <tr>
                    <td><%= i++ %></td>
                    <td><%= a.getDoctorName() %></td>
                    <td><%= a.getSpecialization() %></td>
                    <td><%= a.getAppointmentDate() %></td>
                    <td><%= a.getAppointmentTime() %></td>
                    <td>
                        <span class="badge
                            <%= a.getStatus().equals("Confirmed") ? "badge-pass" :
                               a.getStatus().equals("Cancelled") ? "badge-fail" :
                               "badge-pending" %>">
                            <%= a.getStatus() %>
                        </span>
                    </td>
                </tr>
                <% } %>
            </tbody>
        </table>
    </div>
    <% } %>
</div>
</body>
</html>