CREATE TABLE Department (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100) UNIQUE NOT NULL,
    DepartmentLocation VARCHAR(100)
);

CREATE TABLE Doctor (
    DoctorID INT PRIMARY KEY,
    DoctorName VARCHAR(100),
    DoctorPhone VARCHAR(15),
    DoctorSpecialization VARCHAR(100),
    DoctorRoomNumber INT,
    DepartmentID INT,
    FOREIGN KEY (DepartmentID) REFERENCES Department(DepartmentID)
);

CREATE TABLE Patient (
    PatientID INT PRIMARY KEY,
    PatientName VARCHAR(100),
    PatientEmail VARCHAR(100) UNIQUE,
    PatientMobile VARCHAR(15),
    PatientAddress VARCHAR(200),
    InsuranceProvider VARCHAR(100),
    InsurancePolicyNumber VARCHAR(50) UNIQUE
);

CREATE TABLE Treatment (
    TreatmentName VARCHAR(100),
    TreatmentCost DECIMAL(10,2),
    TreatmentDuration INT
);

CREATE TABLE Appointment (
    AppointmentID INT PRIMARY KEY,
    PatientID INT,
    DoctorID INT,
    AppointmentDate DATE,
    PrescriptionDetails VARCHAR(200),
    FOREIGN KEY (PatientID) REFERENCES Patient(PatientID),
    FOREIGN KEY (DoctorID) REFERENCES Doctor(DoctorID)
);