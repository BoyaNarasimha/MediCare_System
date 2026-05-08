<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="com.hospital.dao.PatientDAO,
                 com.hospital.model.Patient,
                 java.util.List" %>
<%
    if(!"admin".equals(session.getAttribute("role"))){
        response.sendRedirect("../login.jsp");return;
    }
    PatientDAO dao = new PatientDAO();
    List<Patient> patients = dao.getAllPatients();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Manage Patients - MediCare</title>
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
            <li><a href="managePatients.jsp" class="active">👥 Patients</a></li>
            <li><a href="viewAppointments.jsp">📅 Appointments</a></li>
            <li><a href="generateBill.jsp">💳 Generate Bill</a></li>
            <li><a href="viewBills.jsp">📋 View Bills</a></li>
        </ul>
    </aside>

    <main class="admin-main">
        <h2>👥 Manage Patients</h2>
        <p>Total Registered: <strong><%= patients.size() %></strong></p>

        <% if(patients.isEmpty()) { %>
            <div class="empty-state">
                No patients registered yet. 🏥
            </div>
        <% } else { %>
        <div class="table-container">
            <table class="data-table">
                <thead>
                    <tr>
                        <th>#</th>
                        <th>ID</th>
                        <th>Full Name</th>
                        <th>Age</th>
                        <th>Gender</th>
                        <th>Blood Group</th>
                        <th>Phone</th>
                        <th>Email</th>
                        <th>Address</th>
                        <th>Registered</th>
                    </tr>
                </thead>
                <tbody>
                    <% int i=1; for(Patient p : patients) { %>
                    <tr>
                        <td><%= i++ %></td>
                        <td><%= p.getPatientId() %></td>
                        <td><%= p.getFullName() %></td>
                        <td><%= p.getAge() %></td>
                        <td><%= p.getGender() %></td>
                        <td>
                            <span class="badge badge-pending">
                                <%= p.getBloodGroup() %>
                            </span>
                        </td>
                        <td><%= p.getPhone() %></td>
                        <td><%= p.getEmail() %></td>
                        <td><%= p.getAddress() %></td>
                        <td><%= p.getRegisteredDate() %></td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
        <% } %>
    </main>
</div>
</body>
</html>