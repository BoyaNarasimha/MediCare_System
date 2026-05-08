<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="com.hospital.dao.*,com.hospital.model.*,java.util.List" %>
<%
    if(!"admin".equals(session.getAttribute("role"))){
        response.sendRedirect("../login.jsp");return;
    }
    AppointmentDAO adao = new AppointmentDAO();
    List<Appointment> appointments = adao.getAllAppointments();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Generate Bill - MediCare</title>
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
            <li><a href="generateBill.jsp" class="active">💳 Generate Bill</a></li>
            <li><a href="viewBills.jsp">📋 View Bills</a></li>
        </ul>
    </aside>
    <main class="admin-main">
        <h2>💳 Generate Bill</h2>
        <div class="form-card">
            <form action="../BillServlet" method="post">
                <div class="form-group">
                    <label>Select Appointment</label>
                    <select name="appointmentId" id="appointmentSelect"
                            onchange="fillDetails(this)" required>
                        <option value="">-- Select Appointment --</option>
                        <% for(Appointment a : appointments) { %>
                        <option value="<%= a.getAppointmentId() %>"
                                data-patient="<%= a.getPatientId() %>"
                                data-pname="<%= a.getPatientName() %>"
                                data-dname="<%= a.getDoctorName() %>">
                            <%= a.getPatientName() %> →
                            <%= a.getDoctorName() %> |
                            <%= a.getAppointmentDate() %>
                        </option>
                        <% } %>
                    </select>
                </div>
                <input type="hidden" name="patientId" id="patientId"/>
                <input type="hidden" name="patientName" id="patientName"/>
                <input type="hidden" name="doctorName" id="doctorName"/>
                <div class="form-row">
                    <div class="form-group">
                        <label>Consultation Fee (₹)</label>
                        <input type="number" name="consultationFee"
                               placeholder="0.00" min="0" step="0.01" required/>
                    </div>
                    <div class="form-group">
                        <label>Medicine Charge (₹)</label>
                        <input type="number" name="medicineCharge"
                               placeholder="0.00" min="0" step="0.01"
                               value="0" required/>
                    </div>
                </div>
                <div class="form-group">
                    <label>Test Charge (₹)</label>
                    <input type="number" name="testCharge"
                           placeholder="0.00" min="0" step="0.01"
                           value="0" required/>
                </div>
                <button type="submit" class="btn btn-primary">
                    Generate Bill 💳
                </button>
            </form>
        </div>
    </main>
</div>
<script>
function fillDetails(select) {
    const opt = select.options[select.selectedIndex];
    document.getElementById("patientId").value = opt.dataset.patient;
    document.getElementById("patientName").value = opt.dataset.pname;
    document.getElementById("doctorName").value = opt.dataset.dname;
}
</script>
</body>
</html>