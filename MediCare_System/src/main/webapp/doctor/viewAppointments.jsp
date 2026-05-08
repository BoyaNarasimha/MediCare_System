<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="com.hospital.dao.AppointmentDAO,
                 com.hospital.model.Appointment,
                 com.hospital.model.Doctor,
                 java.util.List" %>
<%
    if(session.getAttribute("user")==null){
        response.sendRedirect("../login.jsp");return;
    }
    Doctor doctor = (Doctor)session.getAttribute("doctor");
    int doctorId = doctor.getDoctorId();
    AppointmentDAO dao = new AppointmentDAO();
    List<Appointment> appointments = dao.getAppointmentsByDoctor(doctorId);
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
        <a href="doctorDashboard.jsp" class="btn btn-logout">← Dashboard</a>
        <a href="../LogoutServlet" class="btn btn-logout">Logout</a>
    </div>
</nav>

<div class="dashboard-container">
    <h2 style="margin-bottom:8px;">📅 My Appointments</h2>
    <p style="color:#64748b; margin-bottom:20px;">
        Total: <strong><%= appointments.size() %></strong>
    </p>

    <!-- Summary Cards -->
    <div class="cards-grid" style="margin-bottom:28px;">
        <%
            int pending=0, confirmed=0, completed=0, cancelled=0;
            for(Appointment a : appointments) {
                if("Pending".equals(a.getStatus())) pending++;
                else if("Confirmed".equals(a.getStatus())) confirmed++;
                else if("Completed".equals(a.getStatus())) completed++;
                else if("Cancelled".equals(a.getStatus())) cancelled++;
            }
        %>
        <div class="card">
            <div class="card-icon">⏳</div>
            <h3>Pending</h3>
            <p style="font-size:28px;font-weight:800;
                      color:#f59e0b;"><%= pending %></p>
        </div>
        <div class="card">
            <div class="card-icon">✅</div>
            <h3>Confirmed</h3>
            <p style="font-size:28px;font-weight:800;
                      color:#22c55e;"><%= confirmed %></p>
        </div>
        <div class="card">
            <div class="card-icon">🏁</div>
            <h3>Completed</h3>
            <p style="font-size:28px;font-weight:800;
                      color:#0f766e;"><%= completed %></p>
        </div>
        <div class="card">
            <div class="card-icon">❌</div>
            <h3>Cancelled</h3>
            <p style="font-size:28px;font-weight:800;
                      color:#ef4444;"><%= cancelled %></p>
        </div>
    </div>

    <% if(appointments.isEmpty()) { %>
        <div class="empty-state">
            No appointments assigned yet. 📅
        </div>
    <% } else { %>
    <div class="table-container">
        <table class="data-table">
            <thead>
                <tr>
                    <th>#</th>
                    <th>Patient Name</th>
                    <th>Date</th>
                    <th>Time</th>
                    <th>Symptoms</th>
                    <th>Booked On</th>
                    <th>Status</th>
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
                    <td><%= a.getBookedDate() %></td>
                    <td>
                        <span class="badge
                            <%= a.getStatus().equals("Confirmed") ?
                                "badge-pass" :
                                a.getStatus().equals("Cancelled") ?
                                "badge-fail" :
                                a.getStatus().equals("Completed") ?
                                "badge-pass" : "badge-pending" %>">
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