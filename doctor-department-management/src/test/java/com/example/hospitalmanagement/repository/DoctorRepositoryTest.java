package com.example.hospitalmanagement.repository;

import com.example.hospitalmanagement.entity.Department;
import com.example.hospitalmanagement.entity.Doctor;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.orm.jpa.DataJpaTest;

import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

@DataJpaTest
public class DoctorRepositoryTest {

    @Autowired
    private DoctorRepository doctorRepository;

    @Autowired
    private DepartmentRepository departmentRepository;

    @Test
    public void testSaveDoctor() {
        Department dept = departmentRepository.save(new Department(null, "Test Dept", "Test Head", "Test Loc", null));
        Doctor doc = new Doctor(null, "Test Doc", "Spec", 1000.0, 5, dept);
        Doctor savedDoc = doctorRepository.save(doc);
        
        assertNotNull(savedDoc.getDoctorId());
        assertEquals("Test Doc", savedDoc.getDoctorName());
    }

    @Test
    public void testFetchDoctorsWithDepartment() {
        Department dept = departmentRepository.save(new Department(null, "Test Dept", "Test Head", "Test Loc", null));
        doctorRepository.save(new Doctor(null, "Test Doc", "Spec", 1000.0, 5, dept));
        
        List<Doctor> doctors = doctorRepository.fetchDoctorsWithDepartment();
        assertFalse(doctors.isEmpty());
        assertNotNull(doctors.get(0).getDepartment());
    }
}
