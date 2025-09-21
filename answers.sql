-- SQL Schema for a clinic book
-- DATABASE  CREATION

DROP DATABASE IF EXISTS clinic_booking_sytem;
CREATE DATABASE clinic_booking_sytem;
USE clinic_booking_sytem;


-- TABLE DEFINITIONS

-- TABLE :Patients
-- Stores personal information for each patient.COMMENT

CREATE TABLE Patients(
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    date_of_birth DATE NOT NULL,
    phone_number VARCHAR(20) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    address TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);



-- Table:Specialties
--Stores the different medical specialties.

CREATE TABLE Specialties(
    specialty_id INT AUTO_INCREMENT PRIMARY KEY,
    specialty_name VARCHAR(100) UNIQUE NOT NULL
);





-- Table:Doctors
-- Stores information about the doctors.

CREATE TABLE Doctors(
 doctor_id INT AUTO_INCREMENT PRIMARY KEY,
 first_name VARCHAR(50) NOT NULL,
 last_name VARCHAR(50) NOT NULL,
 email VARCHAR(100) UNIQUE NOT NULL,
 phone_number VARCHAR(20) UNIQUE NOT NULL,
 hire_date DATE NOT NULL
);



-- Table:DoctorSpecialties(Junction Table)
-- Creates a Many-to-Many relationship between Doctors and Specialties.
--A doctor can have multiple specialties, and a specialty can have multiple doctors.C

CREATE TABLE DoctorSpecialties(
doctor_id INT NOT NULL,
specialty_id INT NOT NULL,
PRIMARY KEY( doctor_id, specialty_id), --composite Primary key
FOREIGN KEY(doctor_id) REFERENCES Doctors(doctor_id) ON DELETE CASCADE,
FOREIGN KEY(specialty_id) REFERENCES Specialties(specialty_id) ON DELETE CASCADE

);


-- TABLE Appointments
-- Links Patients and Doctors for scheduled visits.
-- This table has two One-to-Many relationships;
            -- one patient can have Many Appointments.
            -- one doctor can have many Appointments

CREATE TABLE Appointments(
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    appointment_dateTime Datetime NOT NULL,
    reason_for_visit TEXT,
    status ENUM('Scheduled', 'Completed', 'Cancelled','NO-show') NOT NULL DEFAULT 'Scheduled',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id) ON DELETE CASCADE,
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id) ON DELETE CASCADE


);


-- Table:MedicalNotes()
-- Stores notes for a specific appointment
-- This creates a One-to-One relationship with the Appointments table
--Each appointment can have only one set of corresponding medical notes


CREATE TABLE MedicalNotes(
    note_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_id INT UNIQUE NOT NULL, -- UNIQUE constraint enforces  the 1-to-1 relationship
    diagnosis TEXT NOT NULL,
    prescription TEXT,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    -- Foreign Key Constraint
    FOREIGN KEY (appointment_id) REFERENCES  Appointments(appointment_id) ON DELETE CASCADE
);

