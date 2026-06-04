 -- Create Database
CREATE DATABASE DoctorAppointmentDB;

USE DoctorAppointmentDB;

-- Patients Table
CREATE TABLE Patients (
    PatientId INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Age INT NOT NULL,
    BloodGroup VARCHAR(5) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Phone VARCHAR(15) NOT NULL,
    Password VARCHAR(255) NOT NULL
);
-- Doctors Table
CREATE TABLE Doctors (
    DoctorId INT AUTO_INCREMENT PRIMARY KEY,
    DoctorName VARCHAR(100) NOT NULL,
    Speciality VARCHAR(100) NOT NULL,
    Mode ENUM('Online','Offline') NOT NULL,
    Fee DECIMAL(10,2) NOT NULL,
    Experience INT NOT NULL,
    Rating DECIMAL(2,1) DEFAULT 0.0,
    Description TEXT,
    VideoLink VARCHAR(255),
    ClinicAddress VARCHAR(255)
);
-- TimeSlots Table
CREATE TABLE TimeSlots (
    SlotId INT AUTO_INCREMENT PRIMARY KEY,
    DoctorId INT NOT NULL,
    SlotDate DATE NOT NULL,
    StartTime TIME NOT NULL,
    EndTime TIME NOT NULL,
    IsBooked BOOLEAN DEFAULT FALSE,

    FOREIGN KEY (DoctorId)
    REFERENCES Doctors(DoctorId)
    ON DELETE CASCADE
);

-- Appointments Table
CREATE TABLE Appointments (
    AppointmentId INT AUTO_INCREMENT PRIMARY KEY,
    PatientId INT NOT NULL,
    DoctorId INT NOT NULL,
    SlotId INT NOT NULL,

    Mode ENUM('Online','Offline') NOT NULL,

    Status ENUM(
        'Confirmed',
        'Completed',
        'Cancelled',
        'No Show'
    ) DEFAULT 'Confirmed',

    AppointmentDate DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (PatientId)
    REFERENCES Patients(PatientId)
    ON DELETE CASCADE,

    FOREIGN KEY (DoctorId)
    REFERENCES Doctors(DoctorId)
    ON DELETE CASCADE,

    FOREIGN KEY (SlotId)
    REFERENCES TimeSlots(SlotId)
    ON DELETE CASCADE
);
CREATE TABLE Prescriptions (
    PrescriptionId INT AUTO_INCREMENT PRIMARY KEY,
    AppointmentId INT NOT NULL,
    MedicineName VARCHAR(100) NOT NULL,
    Dosage VARCHAR(50) NOT NULL,
    Duration VARCHAR(50) NOT NULL,

    FOREIGN KEY (AppointmentId)
    REFERENCES Appointments(AppointmentId)
    ON DELETE CASCADE
);

