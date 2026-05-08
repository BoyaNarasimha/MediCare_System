<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="com.hospital.dao.DoctorDAO,com.hospital.model.Doctor,java.util.List" %>
<%
    if(session.getAttribute("user")==null){response.sendRedirect("../login.jsp");return;}
    DoctorDAO dao = new DoctorDAO();
    List<Doctor> doctors = dao.getAllDoctors();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Book Appointment - MediCare</title>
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
    <h2 style="margin-bottom:20px;">📅 Book Appointment</h2>

    <% if("booked".equals(request.getParameter("success"))) { %>
        <div class="alert alert-success">✅ Appointment booked successfully!</div>
    <% } %>

    <div class="doctor-grid">
        <% for(Doctor d : doctors) { %>
        <div class="doctor-card">
            <div class="doctor-avatar">👨‍⚕️</div>
            <h3><%= d.getFullName() %></h3>
            <span class="specialization-badge"><%= d.getSpecialization() %></span>
            <div class="doctor-info">
                <p>⏱️ Experience: <%= d.getExperience() %> years</p>
                <p>💰 Fee: ₹<%= d.getFee() %></p>
                <p>📞 <%= d.getPhone() %></p>
            </div>
            <button class="btn btn-primary"
                    onclick="openBookingForm(<%= d.getDoctorId() %>,
                    '<%= d.getFullName() %>','<%= d.getSpecialization() %>')">
                Book Appointment
            </button>
        </div>
        <% } %>
    </div>
</div>

<!-- Booking Modal -->
<div id="bookingModal" class="modal" style="display:none;">
    <div class="modal-content">
        <h3>📅 Book Appointment</h3>
        <p id="doctorInfo" style="color:#4f46e5;font-weight:600;
           margin-bottom:16px;"></p>
        <form action="../AppointmentServlet" method="post">
            <input type="hidden" name="action" value="book" />
            <input type="hidden" name="doctorId" id="doctorId" />
            <div class="form-group">
                <label>Appointment Date</label>
                <input type="date" name="appointmentDate" required
                       min="<%= java.time.LocalDate.now() %>" />
            </div>
            <div class="form-group">
                <label>Preferred Time</label>
                <select name="appointmentTime" required>
                    <option value="">Select Time</option>
                    <option value="09:00 AM">09:00 AM</option>
                    <option value="10:00 AM">10:00 AM</option>
                    <option value="11:00 AM">11:00 AM</option>
                    <option value="12:00 PM">12:00 PM</option>
                    <option value="02:00 PM">02:00 PM</option>
                    <option value="03:00 PM">03:00 PM</option>
                    <option value="04:00 PM">04:00 PM</option>
                </select>
            </div>
            <div class="form-group">
                <label>Symptoms / Reason</label>
                <textarea name="symptoms" rows="3"
                          placeholder="Describe your symptoms..." required></textarea>
            </div>
            <div style="display:flex;gap:10px;">
                <button type="submit" class="btn btn-primary">
                    Confirm Booking ✅
                </button>
                <button type="button" class="btn btn-secondary"
                        onclick="closeModal()">Cancel</button>
            </div>
        </form>
    </div>
</div>

<script>
function openBookingForm(id, name, spec) {
    document.getElementById("doctorId").value = id;
    document.getElementById("doctorInfo").textContent =
        "Doctor: " + name + " | " + spec;
    document.getElementById("bookingModal").style.display = "flex";
}
function closeModal() {
    document.getElementById("bookingModal").style.display = "none";
}
</script>
</body>
</html>