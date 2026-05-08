<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="com.hospital.dao.BillDAO,com.hospital.model.Bill,java.util.List" %>
<%
    if(session.getAttribute("user")==null){response.sendRedirect("../login.jsp");return;}
    int patientId = (Integer)session.getAttribute("patientId");
    BillDAO dao = new BillDAO();
    List<Bill> bills = dao.getBillsByPatient(patientId);
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Bills - MediCare</title>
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
    <h2 style="margin-bottom:20px;">💳 My Bills</h2>
    <% if(bills.isEmpty()) { %>
        <div class="empty-state">No bills generated yet. 🎉</div>
    <% } else { %>
    <div class="table-container">
        <table class="data-table">
            <thead>
                <tr><th>#</th><th>Doctor</th><th>Consultation</th>
                    <th>Medicine</th><th>Tests</th>
                    <th>Total</th><th>Status</th><th>Date</th>
                </tr>
            </thead>
            <tbody>
                <% int i=1; for(Bill b : bills) { %>
                <tr>
                    <td><%= i++ %></td>
                    <td><%= b.getDoctorName() %></td>
                    <td>₹<%= b.getConsultationFee() %></td>
                    <td>₹<%= b.getMedicineCharge() %></td>
                    <td>₹<%= b.getTestCharge() %></td>
                    <td><strong>₹<%= b.getTotalAmount() %></strong></td>
                    <td><span class="badge
                        <%= b.getStatus().equals("Paid")?"badge-pass":"badge-fail" %>">
                        <%= b.getStatus() %>
                    </span></td>
                    <td><%= b.getBillDate() %></td>
                </tr>
                <% } %>
            </tbody>
        </table>
    </div>
    <% } %>
</div>
</body>
</html>