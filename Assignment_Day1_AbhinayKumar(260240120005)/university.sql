CREATE TABLE Department (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100) NOT NULL UNIQUE,
    DepartmentLocation VARCHAR(100)
);

CREATE TABLE Faculty (
    FacultyID INT PRIMARY KEY,
    FacultyNames VARCHAR(100) NOT NULL,
    FacultySpecialization VARCHAR(100),
    FacultyPhones VARCHAR(15),
    DepartmentID INT,
    FOREIGN KEY (DepartmentID) REFERENCES Department(DepartmentID)
);

CREATE TABLE Course (
    CourseIDs INT PRIMARY KEY,
    CourseNames VARCHAR(100) NOT NULL,
    CourseCredits INT CHECK (CourseCredits > 0),
    CourseDuration INT,
    CourseFee DECIMAL(10,2),
    DepartmentID INT,
    FOREIGN KEY (DepartmentID) REFERENCES Department(DepartmentID)
);

CREATE TABLE Student (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100) NOT NULL,
    StudentEmail VARCHAR(100) UNIQUE,
    StudentMobile VARCHAR(15) UNIQUE,
    StudentAddress VARCHAR(200)
);

CREATE TABLE Enrollment (
    StudentID INT,
    CourseIDs INT,
    Semester VARCHAR(20),
    EnrollmentDate DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (StudentID, CourseIDs),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseIDs) REFERENCES Course(CourseIDs)
);