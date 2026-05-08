package com.hospital.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.hospital.dao.DoctorDAO;
import com.hospital.model.Doctor;

public class AdminServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || !"admin".equals(session.getAttribute("role"))) {
            res.sendRedirect("login.jsp");
            return;
        }

        String action = req.getParameter("action");

        if ("addDoctor".equals(action)) {
            Doctor d = new Doctor();
            d.setFullName(req.getParameter("fullName"));
            d.setSpecialization(req.getParameter("specialization"));
            d.setPhone(req.getParameter("phone"));
            d.setEmail(req.getParameter("email"));
            d.setExperience(Integer.parseInt(req.getParameter("experience")));
            d.setFee(Double.parseDouble(req.getParameter("fee")));

            String username = req.getParameter("username");
            String password = req.getParameter("password");

            DoctorDAO dao = new DoctorDAO();
            boolean success = dao.addDoctor(d, username, password);

            if (success) {
                res.sendRedirect("admin/manageDoctors.jsp?success=added");
            } else {
                res.sendRedirect("admin/addDoctor.jsp?error=failed");
            }
        }

        if ("deleteDoctor".equals(action)) {
            int doctorId = Integer.parseInt(req.getParameter("doctorId"));
            DoctorDAO dao = new DoctorDAO();
            dao.deleteDoctor(doctorId);
            res.sendRedirect("admin/manageDoctors.jsp?success=deleted");
        }
    }
}