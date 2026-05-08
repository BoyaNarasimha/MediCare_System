<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="com.hospital.dao.*,com.hospital.model.*,java.util.List" %>
<%
    if(!"admin".equals(session.getAttribute("role"))){
        response.sendRedirect("../login.jsp");return;
    }
    DoctorDAO ddao = new DoctorDAO();
    PatientDAO pdao = new PatientDAO();
    AppointmentDAO adao = new AppointmentDAO();
    BillDAO bdao = new BillDAO();
    List<Doctor> doctors = ddao.getAllDoctors();
    List<Patient> patients = pdao.getAllPatients();
    List<Appointment> appointments = adao.getAllAppointments();
    List<Bill> bills = bdao.getAllBills();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard - MediCare</title>
    <link rel="stylesheet" href="../css/style.css">
    <link rel="stylesheet" href="../css/admin.css">
</head>
<body>
<nav class="navbar">
    <div class="nav-brand">🏥 MediCare Admin</div>
    <div class="nav-right">
        <span>🔑 Admin</span>
        <a href="../LogoutServlet" class="btn btn-logout">Logout</a>
    </div>
</nav>
<div class="admin-layout">
    <aside class="sidebar">
        <ul>
            <li><a href="adminDashboard.jsp" class="active">🏠 Dashboard</a></li>
            <li><a href="addDoctor.jsp">➕ Add Doctor</a></li>
            <li><a href="manageDoctors.jsp">👨‍⚕️ Doctors</a></li>
            <li><a href="managePatients.jsp">👥 Patients</a></li>
            <li><a href="viewAppointments.jsp">📅 Appointments</a></li>
            <li><a href="generateBill.jsp">💳 Generate Bill</a></li>
            <li><a href="viewBills.jsp">📋 View Bills</a></li>
        </ul>
    </aside>
    <main class="admin-main">
        <h2>Dashboard Overview</h2>
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-icon">👨‍⚕️</div>
                <div class="stat-info">
                    <div class="stat-number"><%= doctors.size() %></div>
                    <div class="stat-title">Doctors</div>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon">👥</div>
                <div class="stat-info">
                    <div class="stat-number"><%= patients.size() %></div>
                    <div class="stat-title">Patients</div>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon">📅</div>
                <div class="stat-info">
                    <div class="stat-number"><%= appointments.size() %></div>
                    <div class="stat-title">Appointments</div>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon">💳</div>
                <div class="stat-info">
                    <div class="stat-number"><%= bills.size() %></div>
                    <div class="stat-title">Bills</div>
                </div>
            </div>
        </div>

        <div class="section-title">📅 Recent Appointments</div>
        <div class="table-container">
            <table class="data-table">
                <thead>
                    <tr><th>#</th><th>Patient</th><th>Doctor</th>
                        <th>Date</th><th>Status</th><th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <% int i=1; for(Appointment a : appointments) { %>
                    <tr>
                        <td><%= i++ %></td>
                        <td><%= a.getPatientName() %></td>
                        <td><%= a.getDoctorName() %></td>
                        <td><%= a.getAppointmentDate() %></td>
                        <td><span class="badge
                            <%= a.getStatus().equals("Confirmed")?"badge-pass":
                               a.getStatus().equals("Cancelled")?"badge-fail":
                               "badge-pending" %>">
                            <%= a.getStatus() %>
                        </span></td>
                        <td>
                            <form action="../AppointmentServlet" method="post"
                                  style="display:inline;">
                                <input type="hidden" name="action"
                                       value="updateStatus"/>
                                <input type="hidden" name="appointmentId"
                                       value="<%= a.getAppointmentId() %>"/>
                                <select name="status"
                                        onchange="this.form.submit()"
                                        style="padding:4px;border-radius:6px;
                                               border:1px solid #e2e8f0;">
                                    <option value="Pending"
                                        <%= "Pending".equals(a.getStatus())?"selected":"" %>>
                                        Pending</option>
                                    <option value="Confirmed"
                                        <%= "Confirmed".equals(a.getStatus())?"selected":"" %>>
                                        Confirmed</option>
                                    <option value="Cancelled"
                                        <%= "Cancelled".equals(a.getStatus())?"selected":"" %>>
                                        Cancelled</option>
                                    <option value="Completed"
                                        <%= "Completed".equals(a.getStatus())?"selected":"" %>>
                                        Completed</option>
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