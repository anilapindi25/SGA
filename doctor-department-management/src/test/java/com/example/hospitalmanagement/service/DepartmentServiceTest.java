package com.example.hospitalmanagement.service;

import com.example.hospitalmanagement.entity.Department;
import com.example.hospitalmanagement.repository.DepartmentRepository;
import com.example.hospitalmanagement.service.impl.DepartmentServiceImpl;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.MockitoAnnotations;

import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

public class DepartmentServiceTest {

    @Mock
    private DepartmentRepository departmentRepository;

    @InjectMocks
    private DepartmentServiceImpl departmentService;

    @BeforeEach
    public void setup() {
        MockitoAnnotations.openMocks(this);
    }

    @Test
    public void testSaveDepartment() {
        Department dept = new Department(1L, "Dept", "Head", "Loc", null);
        when(departmentRepository.save(any(Department.class))).thenReturn(dept);
        
        Department saved = departmentService.saveDepartment(dept);
        assertNotNull(saved);
        assertEquals("Dept", saved.getDepartmentName());
    }

    @Test
    public void testGetDepartmentById() {
        Department dept = new Department(1L, "Dept", "Head", "Loc", null);
        when(departmentRepository.findById(1L)).thenReturn(Optional.of(dept));
        
        Department found = departmentService.getDepartmentById(1L);
        assertNotNull(found);
        assertEquals(1L, found.getDepartmentId());
    }
}
