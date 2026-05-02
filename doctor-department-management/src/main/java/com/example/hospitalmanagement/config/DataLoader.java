package com.example.hospitalmanagement.config;

import com.example.hospitalmanagement.entity.Department;
import com.example.hospitalmanagement.entity.Doctor;
import com.example.hospitalmanagement.repository.DepartmentRepository;
import com.example.hospitalmanagement.repository.DoctorRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

import java.util.Arrays;
import java.util.List;

@Component
@RequiredArgsConstructor
public class DataLoader implements CommandLineRunner {

    private final DepartmentRepository departmentRepository;
    private final DoctorRepository doctorRepository;

    @Override
    public void run(String... args) throws Exception {
        if (departmentRepository.count() == 0) {
            Department d1 = new Department(null, "Cardiology", "Dr. Heart", "Building A", null);
            Department d2 = new Department(null, "Neurology", "Dr. Brain", "Building B", null);
            Department d3 = new Department(null, "Pediatrics", "Dr. Child", "Building C", null);
            Department d4 = new Department(null, "Oncology", "Dr. Cancer", "Building D", null);
            Department d5 = new Department(null, "Orthopedics", "Dr. Bone", "Building E", null);
            Department d6 = new Department(null, "ENT", "Dr. Ear", "Building F", null);
            Department d7 = new Department(null, "Dermatology", "Dr. Skin", "Building G", null);
            Department d8 = new Department(null, "Radiology", "Dr. Ray", "Building H", null);
            Department d9 = new Department(null, "Emergency", "Dr. Fast", "Building I", null);
            Department d10 = new Department(null, "Surgery", "Dr. Cut", "Building J", null);

            List<Department> departments = Arrays.asList(d1, d2, d3, d4, d5, d6, d7, d8, d9, d10);
            departmentRepository.saveAll(departments);

            Doctor doc1 = new Doctor(null, "Dr. Alice", "Cardiologist", 120000.0, 10, d1);
            Doctor doc2 = new Doctor(null, "Dr. Bob", "Neurologist", 130000.0, 12, d2);
            Doctor doc3 = new Doctor(null, "Dr. Charlie", "Pediatrician", 110000.0, 8, d3);
            Doctor doc4 = new Doctor(null, "Dr. David", "Oncologist", 140000.0, 15, d4);
            Doctor doc5 = new Doctor(null, "Dr. Eve", "Orthopedic", 125000.0, 11, d5);
            Doctor doc6 = new Doctor(null, "Dr. Frank", "ENT Specialist", 115000.0, 9, d6);
            Doctor doc7 = new Doctor(null, "Dr. Grace", "Dermatologist", 135000.0, 14, d7);
            Doctor doc8 = new Doctor(null, "Dr. Heidi", "Radiologist", 145000.0, 16, d8);
            Doctor doc9 = new Doctor(null, "Dr. Ivan", "ER Doctor", 110000.0, 7, d9);
            Doctor doc10 = new Doctor(null, "Dr. Judy", "Surgeon", 150000.0, 20, d10);

            doctorRepository.saveAll(Arrays.asList(doc1, doc2, doc3, doc4, doc5, doc6, doc7, doc8, doc9, doc10));
        }
    }
}
