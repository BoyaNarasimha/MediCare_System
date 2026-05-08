package com.hospital.servlet;

import com.hospital.dao.*;
import com.hospital.model.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class BillServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || !"admin".equals(session.getAttribute("role"))) {
            res.sendRedirect("login.jsp");
            return;
        }

        int patientId = Integer.parseInt(req.getParameter("patientId"));
        int appointmentId = Integer.parseInt(req.getParameter("appointmentId"));
        String patientName = req.getParameter("patientName");
        String doctorName = req.getParameter("doctorName");
        double consultationFee = Double.parseDouble(req.getParameter("consultationFee"));
        double medicineCharge = Double.parseDouble(req.getParameter("medicineCharge"));
        double testCharge = Double.parseDouble(req.getParameter("testCharge"));
        double totalAmount = consultationFee + medicineCharge + testCharge;

        Bill bill = new Bill();
        bill.setPatientId(patientId);
        bill.setAppointmentId(appointmentId);
        bill.setPatientName(patientName);
        bill.setDoctorName(doctorName);
        bill.setConsultationFee(consultationFee);
        bill.setMedicineCharge(medicineCharge);
        bill.setTestCharge(testCharge);
        bill.setTotalAmount(totalAmount);

        BillDAO dao = new BillDAO();
        boolean success = dao.generateBill(bill);

        if (success) {
            res.sendRedirect("admin/viewBills.jsp?success=generated");
        } else {
            res.sendRedirect("admin/generateBill.jsp?error=failed");
        }
    }
}