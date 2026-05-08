<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="com.hospital.dao.*,
                 com.hospital.model.*,
                 java.util.List,
                 java.util.ArrayList" %>
<%
    if(session.getAttribute("user")==null){
        response.sendRedirect("../login.jsp");return;
    }
    Doctor doctor = (Doctor)session.getAttribute("doctor");
    int doctorId = doctor.getDoctorId();

    // Get unique patients from appointments
    AppointmentDAO adao = new AppointmentDAO();
    List<Appointment> appointments = adao.getAppointmentsByDoctor(doctorId);

    // Collect unique patient names and ids
    List<Integer> seenIds = new ArrayList<>();
    List<Appointment> uniquePatients = new ArrayList<>();
    for(Appointment a : appointments) {
        if(!seenIds.contains(a.getPatientId())) {
            seenIds.add(a.getPatientId());
            uniquePatients.add(a);
        }
    }

    PatientDAO pdao = new PatientDAO();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Patients - MediCare</title>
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
    <h2 style="margin-bottom:8px;">👥 My Patients</h2>
    <p style="color:#64748b; margin-bottom:20px;">
        Total Unique Patients:
        <strong><%= uniquePatients.size() %></strong>
    </p>

    <% if(uniquePatients.isEmpty()) { %>
        <div class="empty-state">
            No patients yet. Appointments will show patients here. 🏥
        </div>
    <% } else { %>
    <div class="table-container">
        <table class="data-table">
            <thead>
                <tr>
                    <th>#</th>
                    <th>Patient Name</th>
                    <th>Age</th>
                    <th>Gender</th>
                    <th>Blood Group</th>
                    <th>Phone</th>
                    <th>Total Visits</th>
                </tr>
            </thead>
            <tbody>
                <%
                int i=1;
                for(Appointment a : uniquePatients) {
                    Patient p = pdao.getPatientById(a.getPatientId());

                    // Count visits for this patient
                    int visits = 0;
                    for(Appointment ap : appointments) {
                        if(ap.getPatientId() == a.getPatientId()) visits++;
                    }

                    if(p != null) {
                %>
                <tr>
                    <td><%= i++ %></td>
                    <td><%= p.getFullName() %></td>
                    <td><%= p.getAge() %></td>
                    <td><%= p.getGender() %></td>
                    <td>
                        <span class="badge badge-pending">
                            <%= p.getBloodGroup() %>
                        </span>
                    </td>
                    <td><%= p.getPhone() %></td>
                    <td>
                        <span class="badge badge-pass">
                            <%= visits %> visit<%= visits>1?"s":"" %>
                        </span>
                    </td>
                </tr>
                <%  } } %>
            </tbody>
        </table>
    </div>
    <% } %>
</div>
</body>
</html>