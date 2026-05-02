package com.example.hospitalmanagement.entity;

import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(name = "doctors")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class Doctor {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long doctorId;

    @Column(nullable = false)
    private String doctorName;

    private String specialization;

    private Double salary;

    private Integer experienceYears;

    @ManyToOne
    @JoinColumn(name = "department_id")
    private Department department;
}
