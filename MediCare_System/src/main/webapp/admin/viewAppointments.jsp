<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="com.hospital.dao.AppointmentDAO,
                 com.hospital.model.Appointment,
                 java.util.List" %>
<%
    if(!"admin".equals(session.getAttribute("role"))){
        response.sendRedirect("../login.jsp");return;
    }
    AppointmentDAO dao = new AppointmentDAO();
    List<Appointment> appointments = dao.getAllAppointments();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>View Appointments - MediCare</title>
    <link rel="stylesheet" href="../css/style.css">
    <link rel="stylesheet" href="../css/admin.css">
</head>
<body>
<nav class="navbar">
    <div class="nav-brand">🏥 MediCare Admin</div>
    <div class="nav-right">
        <a href="../LogoutServlet" class="btn btn-logout">Logout</a>
    </div>
</nav>

<div class="admin-layout">
    <aside class="sidebar">
        <ul>
            <li><a href="adminDashboard.jsp">🏠 Dashboard</a></li>
            <li><a href="addDoctor.jsp">➕ Add Doctor</a></li>
            <li><a href="manageDoctors.jsp">👨‍⚕️ Doctors</a></li>
            <li><a href="managePatients.jsp">👥 Patients</a></li>
            <li><a href="viewAppointments.jsp" class="active">
                📅 Appointments</a></li>
            <li><a href="generateBill.jsp">💳 Generate Bill</a></li>
            <li><a href="viewBills.jsp">📋 View Bills</a></li>
        </ul>
    </aside>

    <main class="admin-main">
        <h2>📅 All Appointments</h2>
        <p>Total: <strong><%= appointments.size() %></strong></p>

        <% if("updated".equals(request.getParameter("success"))) { %>
            <div class="alert alert-success">✅ Status updated successfully!</div>
        <% } %>

        <div class="table-container">
            <table class="data-table">
                <thead>
                    <tr>
                        <th>#</th>
                        <th>Patient</th>
                        <th>Doctor</th>
                        <th>Specialization</th>
                        <th>Date</th>
                        <th>Time</th>
                        <th>Symptoms</th>
                        <th>Status</th>
                        <th>Update</th>
                    </tr>
                </thead>
                <tbody>
                    <% int i=1; for(Appointment a : appointments) { %>
                    <tr>
                        <td><%= i++ %></td>
                        <td><%= a.getPatientName() %></td>
                        <td><%= a.getDoctorName() %></td>
                        <td><%= a.getSpecialization() %></td>
                        <td><%= a.getAppointmentDate() %></td>
                        <td><%= a.getAppointmentTime() %></td>
                        <td><%= a.getSymptoms() %></td>
                        <td>
                            <span class="badge
                                <%= a.getStatus().equals("Confirmed") ?
                                    "badge-pass" :
                                    a.getStatus().equals("Cancelled") ?
                                    "badge-fail" : "badge-pending" %>">
                                <%= a.getStatus() %>
                            </span>
                        </td>
                        <td>
                            <form action="../AppointmentServlet"
                                  method="post" style="display:inline;">
                                <input type="hidden" name="action"
                                       value="updateStatus"/>
                                <input type="hidden" name="appointmentId"
                                       value="<%= a.getAppointmentId() %>"/>
                                <select name="status"
                                        onchange="this.form.submit()"
                                        style="padding:4px 8px;
                                               border-radius:6px;
                                               border:1px solid #e2e8f0;
                                               font-size:13px;">
                                    <option value="Pending"
                                        <%= "Pending".equals(a.getStatus()) ?
                                            "selected" : "" %>>
                                        Pending
                                    </option>
                                    <option value="Confirmed"
                                        <%= "Confirmed".equals(a.getStatus()) ?
                                            "selected" : "" %>>
                                        Confirmed
                                    </option>
                                    <option value="Completed"
                                        <%= "Completed".equals(a.getStatus()) ?
                                            "selected" : "" %>>
                                        Completed
                                    </option>
                                    <option value="Cancelled"
                                        <%= "Cancelled".equals(a.getStatus()) ?
                                            "selected" : "" %>>
                                        Cancelled
                                    </option>
                                </select>
                            </form>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </main>
</div>
</body>
</html>