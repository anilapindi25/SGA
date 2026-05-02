package com.example.hospitalmanagement.service;

import com.example.hospitalmanagement.entity.Doctor;
import java.util.List;

public interface DoctorService {
    Doctor saveDoctor(Doctor doctor);
    List<Doctor> getAllDoctors();
    Doctor getDoctorById(Long id);
    Doctor updateDoctor(Long id, Doctor doctor);
    List<Doctor> getDoctorsWithDepartments();
}
