package com.example.hospitalmanagement.service;

import com.example.hospitalmanagement.entity.Doctor;
import com.example.hospitalmanagement.repository.DoctorRepository;
import com.example.hospitalmanagement.service.impl.DoctorServiceImpl;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.MockitoAnnotations;

import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

public class DoctorServiceTest {

    @Mock
    private DoctorRepository doctorRepository;

    @InjectMocks
    private DoctorServiceImpl doctorService;

    @BeforeEach
    public void setup() {
        MockitoAnnotations.openMocks(this);
    }

    @Test
    public void testSaveDoctor() {
        Doctor doc = new Doctor(1L, "Doc", "Spec", 100.0, 5, null);
        when(doctorRepository.save(any(Doctor.class))).thenReturn(doc);
        
        Doctor saved = doctorService.saveDoctor(doc);
        assertNotNull(saved);
        assertEquals("Doc", saved.getDoctorName());
    }

    @Test
    public void testGetDoctorById() {
        Doctor doc = new Doctor(1L, "Doc", "Spec", 100.0, 5, null);
        when(doctorRepository.findById(1L)).thenReturn(Optional.of(doc));
        
        Doctor found = doctorService.getDoctorById(1L);
        assertNotNull(found);
        assertEquals(1L, found.getDoctorId());
    }
}
