package com.hospital.servlet;

import com.hospital.dao.*;
import com.hospital.model.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class AppointmentServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            res.sendRedirect("login.jsp");
            return;
        }

        String action = req.getParameter("action");

        if ("book".equals(action)) {
            int patientId = (Integer) session.getAttribute("patientId");
            int doctorId = Integer.parseInt(req.getParameter("doctorId"));
            String appointmentDate = req.getParameter("appointmentDate");
            String appointmentTime = req.getParameter("appointmentTime");
            String symptoms = req.getParameter("symptoms");

            DoctorDAO ddao = new DoctorDAO();
            Doctor doctor = ddao.getDoctorById(doctorId);

            Patient patient = (Patient) session.getAttribute("patient");

            Appointment a = new Appointment();
            a.setPatientId(patientId);
            a.setDoctorId(doctorId);
            a.setPatientName(patient.getFullName());
            a.setDoctorName(doctor.getFullName());
            a.setSpecialization(doctor.getSpecialization());
            a.setAppointmentDate(appointmentDate);
            a.setAppointmentTime(appointmentTime);
            a.setSymptoms(symptoms);

            AppointmentDAO adao = new AppointmentDAO();
            boolean success = adao.bookAppointment(a);

            if (success) {
                res.sendRedirect("patient/myAppointments.jsp?success=booked");
            } else {
                res.sendRedirect("patient/bookAppointment.jsp?error=failed");
            }
        }

        if ("updateStatus".equals(action)) {
            int appointmentId = Integer.parseInt(req.getParameter("appointmentId"));
            String status = req.getParameter("status");
            AppointmentDAO adao = new AppointmentDAO();
            adao.updateStatus(appointmentId, status);
            res.sendRedirect("admin/viewAppointments.jsp?success=updated");
        }
    }
}