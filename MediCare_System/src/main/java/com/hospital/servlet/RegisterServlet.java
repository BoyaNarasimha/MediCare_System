package com.hospital.servlet;

import com.hospital.dao.*;
import com.hospital.model.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class RegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String fullName = req.getParameter("fullName");
        String email = req.getParameter("email");
        String username = req.getParameter("username");
        String password = req.getParameter("password");
        int age = Integer.parseInt(req.getParameter("age"));
        String gender = req.getParameter("gender");
        String bloodGroup = req.getParameter("bloodGroup");
        String phone = req.getParameter("phone");
        String address = req.getParameter("address");

        UserDAO udao = new UserDAO();
        if (udao.isUsernameExists(username)) {
            res.sendRedirect("register.jsp?error=exists");
            return;
        }

        User user = new User();
        user.setFullName(fullName);
        user.setEmail(email);
        user.setUsername(username);
        user.setPassword(password);

        boolean userCreated = udao.register(user);

        if (userCreated) {
            int newUserId = udao.getLastInsertedUserId();
            Patient patient = new Patient();
            patient.setUserId(newUserId);
            patient.setFullName(fullName);
            patient.setAge(age);
            patient.setGender(gender);
            patient.setBloodGroup(bloodGroup);
            patient.setPhone(phone);
            patient.setEmail(email);
            patient.setAddress(address);

            PatientDAO pdao = new PatientDAO();
            pdao.addPatient(patient);

            res.sendRedirect("login.jsp?success=registered");
        } else {
            res.sendRedirect("register.jsp?error=failed");
        }
    }
}