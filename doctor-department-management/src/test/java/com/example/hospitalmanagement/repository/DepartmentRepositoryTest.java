package com.example.hospitalmanagement.repository;

import com.example.hospitalmanagement.entity.Department;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.orm.jpa.DataJpaTest;

import static org.junit.jupiter.api.Assertions.*;

@DataJpaTest
public class DepartmentRepositoryTest {

    @Autowired
    private DepartmentRepository departmentRepository;

    @Test
    public void testSaveDepartment() {
        Department department = new Department(null, "Test Dept", "Test Head", "Test Location", null);
        Department savedDept = departmentRepository.save(department);
        assertNotNull(savedDept.getDepartmentId());
        assertEquals("Test Dept", savedDept.getDepartmentName());
    }

    @Test
    public void testFindAllDepartments() {
        departmentRepository.save(new Department(null, "Test Dept 1", "Head 1", "Loc 1", null));
        departmentRepository.save(new Department(null, "Test Dept 2", "Head 2", "Loc 2", null));
        assertTrue(departmentRepository.findAll().size() >= 2);
    }
}
