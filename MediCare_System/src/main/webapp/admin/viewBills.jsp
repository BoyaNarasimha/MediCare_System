<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="com.hospital.dao.BillDAO,com.hospital.model.Bill,java.util.List" %>
<%
    if(!"admin".equals(session.getAttribute("role"))){
        response.sendRedirect("../login.jsp");return;
    }
    BillDAO dao = new BillDAO();
    List<Bill> bills = dao.getAllBills();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>View Bills - MediCare</title>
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
            <li><a href="viewAppointments.jsp">📅 Appointments</a></li>
            <li><a href="generateBill.jsp">💳 Generate Bill</a></li>
            <li><a href="viewBills.jsp" class="active">📋 View Bills</a></li>
        </ul>
    </aside>
    <main class="admin-main">
        <h2>📋 All Bills</h2>
        <p>Total: <strong><%= bills.size() %></strong></p>
        <div class="table-container">
            <table class="data-table">
                <thead>
                    <tr><th>#</th><th>Patient</th><th>Doctor</th>
                        <th>Consultation</th><th>Medicine</th>
                        <th>Tests</th><th>Total</th>
                        <th>Status</th><th>Date</th>
                    </tr>
                </thead>
                <tbody>
                    <% int i=1; for(Bill b : bills) { %>
                    <tr>
                        <td><%= i++ %></td>
                        <td><%= b.getPatientName() %></td>
                        <td><%= b.getDoctorName() %></td>
                        <td>₹<%= b.getConsultationFee() %></td>
                        <td>₹<%= b.getMedicineCharge() %></td>
                        <td>₹<%= b.getTestCharge() %></td>
                        <td><strong>₹<%= b.getTotalAmount() %></strong></td>
                        <td><span class="badge
                            <%= b.getStatus().equals("Paid")?"badge-pass":"badge-fail"%>">
                            <%= b.getStatus() %>
                        </span></td>
                        <td><%= b.getBillDate() %></td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </main>
</div>
</body>
</html>