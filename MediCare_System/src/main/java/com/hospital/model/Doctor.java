package com.hospital.model;

public class Doctor {
    private int doctorId;
    private int userId;
    private String fullName;
    private String specialization;
    private String phone;
    private String email;
    private int experience;
    private double fee;
    private String available;

    public Doctor() {}

    public int getDoctorId() { return doctorId; }
    public void setDoctorId(int doctorId) { this.doctorId = doctorId; }

    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }

    public String getFullName() { return fullName; }
    public void setFullName(String fullName) { this.fullName = fullName; }

    public String getSpecialization() { return specialization; }
    public void setSpecialization(String specialization) { this.specialization = specialization; }

    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public int getExperience() { return experience; }
    public void setExperience(int experience) { this.experience = experience; }

    public double getFee() { return fee; }
    public void setFee(double fee) { this.fee = fee; }

    public String getAvailable() { return available; }
    public void setAvailable(String available) { this.available = available; }
}