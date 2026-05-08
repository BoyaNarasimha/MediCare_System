package com.hospital.servlet;

import com.hospital.dao.*;
import com.hospital.model.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String username = req.getParameter("username");
        String password = req.getParameter("password");

        UserDAO dao = new UserDAO();
        User user = dao.login(username, password);

        if (user != null) {
            HttpSession session = req.getSession();
            session.setAttribute("user", user);
            session.setAttribute("userId", user.getUserId());
            session.setAttribute("fullName", user.getFullName());
            session.setAttribute("role", user.getRole());

            if (user.getRole().equals("admin")) {
                res.sendRedirect("admin/adminDashboard.jsp");

            } else if (user.getRole().equals("doctor")) {
                DoctorDAO ddao = new DoctorDAO();
                Doctor doctor = ddao.getDoctorByUserId(user.getUserId());
                session.setAttribute("doctor", doctor);
                session.setAttribute("doctorId", doctor.getDoctorId());
                res.sendRedirect("doctor/doctorDashboard.jsp");

            } else {
                PatientDAO pdao = new PatientDAO();
                Patient patient = pdao.getPatientByUserId(user.getUserId());
                if (patient != null) {
                    session.setAttribute("patient", patient);
                    session.setAttribute("patientId", patient.getPatientId());
                }
                res.sendRedirect("patient/patientDashboard.jsp");
            }
        } else {
            res.sendRedirect("login.jsp?error=invalid");
        }
    }
}