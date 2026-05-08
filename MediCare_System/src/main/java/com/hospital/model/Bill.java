package com.hospital.model;

public class Bill {
    private int billId;
    private int patientId;
    private int appointmentId;
    private String patientName;
    private String doctorName;
    private double consultationFee;
    private double medicineCharge;
    private double testCharge;
    private double totalAmount;
    private String status;
    private String billDate;

    public Bill() {}

    public int getBillId() { return billId; }
    public void setBillId(int billId) { this.billId = billId; }

    public int getPatientId() { return patientId; }
    public void setPatientId(int patientId) { this.patientId = patientId; }

    public int getAppointmentId() { return appointmentId; }
    public void setAppointmentId(int appointmentId) { this.appointmentId = appointmentId; }

    public String getPatientName() { return patientName; }
    public void setPatientName(String patientName) { this.patientName = patientName; }

    public String getDoctorName() { return doctorName; }
    public void setDoctorName(String doctorName) { this.doctorName = doctorName; }

    public double getConsultationFee() { return consultationFee; }
    public void setConsultationFee(double consultationFee) { this.consultationFee = consultationFee; }

    public double getMedicineCharge() { return medicineCharge; }
    public void setMedicineCharge(double medicineCharge) { this.medicineCharge = medicineCharge; }

    public double getTestCharge() { return testCharge; }
    public void setTestCharge(double testCharge) { this.testCharge = testCharge; }

    public double getTotalAmount() { return totalAmount; }
    public void setTotalAmount(double totalAmount) { this.totalAmount = totalAmount; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public String getBillDate() { return billDate; }
    public void setBillDate(String billDate) { this.billDate = billDate; }
}