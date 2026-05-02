DROP DATABASE IF EXISTS hospital_db;
CREATE DATABASE hospital_db;
USE hospital_db;

CREATE TABLE departments (
    department_id BIGINT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    department_head VARCHAR(100) NOT NULL,
    location VARCHAR(100) NOT NULL
);

CREATE TABLE doctors (
    doctor_id BIGINT PRIMARY KEY AUTO_INCREMENT,
    doctor_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100) NOT NULL,
    salary DOUBLE NOT NULL,
    experience_years INT NOT NULL,
    department_id BIGINT,
    CONSTRAINT fk_department
        FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
        ON DELETE CASCADE
);

INSERT INTO departments (department_name, department_head, location) VALUES 
('Cardiology', 'Dr. Heart', 'Building A'),
('Neurology', 'Dr. Brain', 'Building B'),
('Pediatrics', 'Dr. Child', 'Building C'),
('Oncology', 'Dr. Cancer', 'Building D'),
('Orthopedics', 'Dr. Bone', 'Building E'),
('ENT', 'Dr. Ear', 'Building F'),
('Dermatology', 'Dr. Skin', 'Building G'),
('Radiology', 'Dr. Ray', 'Building H'),
('Emergency', 'Dr. Fast', 'Building I'),
('Surgery', 'Dr. Cut', 'Building J');

INSERT INTO doctors (doctor_name, specialization, salary, experience_years, department_id) VALUES 
('Dr. Alice', 'Cardiologist', 120000.0, 10, 1),
('Dr. Bob', 'Neurologist', 130000.0, 12, 2),
('Dr. Charlie', 'Pediatrician', 110000.0, 8, 3),
('Dr. David', 'Oncologist', 140000.0, 15, 4),
('Dr. Eve', 'Orthopedic', 125000.0, 11, 5),
('Dr. Frank', 'ENT Specialist', 115000.0, 9, 6),
('Dr. Grace', 'Dermatologist', 135000.0, 14, 7),
('Dr. Heidi', 'Radiologist', 145000.0, 16, 8),
('Dr. Ivan', 'ER Doctor', 110000.0, 7, 9),
('Dr. Judy', 'Surgeon', 150000.0, 20, 10);


