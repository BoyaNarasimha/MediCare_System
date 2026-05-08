package com.hospital.dao;

import com.hospital.model.Bill;
import com.hospital.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class BillDAO {

    public boolean generateBill(Bill b) {
        String sql = "INSERT INTO bills(patient_id,appointment_id,patient_name,doctor_name,consultation_fee,medicine_charge,test_charge,total_amount) VALUES(?,?,?,?,?,?,?,?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, b.getPatientId());
            ps.setInt(2, b.getAppointmentId());
            ps.setString(3, b.getPatientName());
            ps.setString(4, b.getDoctorName());
            ps.setDouble(5, b.getConsultationFee());
            ps.setDouble(6, b.getMedicineCharge());
            ps.setDouble(7, b.getTestCharge());
            ps.setDouble(8, b.getTotalAmount());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public List<Bill> getBillsByPatient(int patientId) {
        List<Bill> list = new ArrayList<>();
        String sql = "SELECT * FROM bills WHERE patient_id=? ORDER BY bill_date DESC";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, patientId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapBill(rs));
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Bill> getAllBills() {
        List<Bill> list = new ArrayList<>();
        String sql = "SELECT * FROM bills ORDER BY bill_date DESC";
        try (Connection con = DBConnection.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) list.add(mapBill(rs));
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public boolean updateBillStatus(int billId, String status) {
        String sql = "UPDATE bills SET status=? WHERE bill_id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, billId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    private Bill mapBill(ResultSet rs) throws SQLException {
        Bill b = new Bill();
        b.setBillId(rs.getInt("bill_id"));
        b.setPatientId(rs.getInt("patient_id"));
        b.setAppointmentId(rs.getInt("appointment_id"));
        b.setPatientName(rs.getString("patient_name"));
        b.setDoctorName(rs.getString("doctor_name"));
        b.setConsultationFee(rs.getDouble("consultation_fee"));
        b.setMedicineCharge(rs.getDouble("medicine_charge"));
        b.setTestCharge(rs.getDouble("test_charge"));
        b.setTotalAmount(rs.getDouble("total_amount"));
        b.setStatus(rs.getString("status"));
        b.setBillDate(rs.getString("bill_date"));
        return b;
    }
}