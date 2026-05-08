<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="com.hospital.dao.DoctorDAO,com.hospital.model.Doctor,java.util.List" %>
<%
    if(!"admin".equals(session.getAttribute("role"))){
        response.sendRedirect("../login.jsp");return;
    }
    DoctorDAO dao = new DoctorDAO();
    List<Doctor> doctors = dao.getAllDoctors();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Manage Doctors - MediCare</title>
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
            <li><a href="manageDoctors.jsp" class="active">👨‍⚕️ Doctors</a></li>
            <li><a href="managePatients.jsp">👥 Patients</a></li>
            <li><a href="viewAppointments.jsp">📅 Appointments</a></li>
            <li><a href="generateBill.jsp">💳 Generate Bill</a></li>
            <li><a href="viewBills.jsp">📋 View Bills</a></li>
        </ul>
    </aside>
    <main class="admin-main">
        <h2>👨‍⚕️ Manage Doctors</h2>
        <% if("added".equals(request.getParameter("success"))) { %>
            <div class="alert alert-success">✅ Doctor added!</div>
        <% } %>
        <% if("deleted".equals(request.getParameter("success"))) { %>
            <div class="alert alert-info">🗑️ Doctor removed!</div>
        <% } %>
        <div class="table-container">
            <table class="data-table">
                <thead>
                    <tr><th>#</th><th>Name</th><th>Specialization</th>
                        <th>Phone</th><th>Experience</th>
                        <th>Fee</th><th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <% int i=1; for(Doctor d : doctors) { %>
                    <tr>
                        <td><%= i++ %></td>
                        <td><%= d.getFullName() %></td>
                        <td><%= d.getSpecialization() %></td>
                        <td><%= d.getPhone() %></td>
                        <td><%= d.getExperience() %> yrs</td>
                        <td>₹<%= d.getFee() %></td>
                        <td>
                            <form action="../AdminServlet" method="post"
                                  onsubmit="return confirm('Delete this doctor?')">
                                <input type="hidden" name="action" value="deleteDoctor"/>
                                <input type="hidden" name="doctorId"
                                       value="<%= d.getDoctorId() %>"/>
                                <button type="submit"
                                        class="btn btn-danger">Delete</button>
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