-- ============================================================
-- SQL Assignment – Day 2
-- Student Name: Abhinay Kumar
-- Roll No: 260240120005
-- Course: CDAC
-- Subject: SQL
-- Submission Date: 12/3/2026
-- ============================================================

-- ============================================================
-- SECTION A: EMP TABLE SETUP (Standard EMP Table)
-- ============================================================

DROP TABLE IF EXISTS emp;
DROP TABLE IF EXISTS dept;

CREATE TABLE dept (
    deptno INT PRIMARY KEY,
    dname VARCHAR(20),
    loc VARCHAR(20)
);

INSERT INTO dept VALUES (10, 'ACCOUNTING', 'NEW YORK');
INSERT INTO dept VALUES (20, 'RESEARCH', 'DALLAS');
INSERT INTO dept VALUES (30, 'SALES', 'CHICAGO');
INSERT INTO dept VALUES (40, 'OPERATIONS', 'BOSTON');

CREATE TABLE emp (
    empno INT PRIMARY KEY,
    ename VARCHAR(20),
    job VARCHAR(20),
    mgr INT,
    hiredate DATE,
    sal DECIMAL(10,2),
    comm DECIMAL(10,2),
    deptno INT,
    FOREIGN KEY (deptno) REFERENCES dept(deptno)
);

INSERT INTO emp VALUES (7369, 'SMITH', 'CLERK', 7902, '1980-12-17', 800, NULL, 20);
INSERT INTO emp VALUES (7499, 'ALLEN', 'SALESMAN', 7698, '1981-02-20', 1600, 300, 30);
INSERT INTO emp VALUES (7521, 'WARD', 'SALESMAN', 7698, '1981-02-22', 1250, 500, 30);
INSERT INTO emp VALUES (7566, 'JONES', 'MANAGER', 7839, '1981-04-02', 2975, NULL, 20);
INSERT INTO emp VALUES (7654, 'MARTIN', 'SALESMAN', 7698, '1981-09-28', 1250, 1400, 30);
INSERT INTO emp VALUES (7698, 'BLAKE', 'MANAGER', 7839, '1981-05-01', 2850, NULL, 30);
INSERT INTO emp VALUES (7782, 'CLARK', 'MANAGER', 7839, '1981-06-09', 2450, NULL, 10);
INSERT INTO emp VALUES (7788, 'SCOTT', 'ANALYST', 7566, '1987-04-19', 3000, NULL, 20);
INSERT INTO emp VALUES (7839, 'KING', 'PRESIDENT', NULL, '1981-11-17', 5000, NULL, 10);
INSERT INTO emp VALUES (7844, 'TURNER', 'SALESMAN', 7698, '1981-09-08', 1500, 0, 30);
INSERT INTO emp VALUES (7876, 'ADAMS', 'CLERK', 7788, '1987-05-23', 1100, NULL, 20);
INSERT INTO emp VALUES (7900, 'JAMES', 'CLERK', 7698, '1981-12-03', 950, NULL, 30);
INSERT INTO emp VALUES (7902, 'FORD', 'ANALYST', 7566, '1981-12-03', 3000, NULL, 20);
INSERT INTO emp VALUES (7934, 'MILLER', 'CLERK', 7782, '1982-01-23', 1300, NULL, 10);


-- ============================================================
-- SECTION A: EMP TABLE QUERIES (Q1 - Q13)
-- ============================================================

-- ----------------------------------------------------------
-- Q1. Display the records of job clerk and manager for deptno 20.
-- ----------------------------------------------------------
SELECT * FROM emp
WHERE deptno = 20 AND job IN ('CLERK', 'MANAGER');


-- ----------------------------------------------------------
-- Q2. Display the records for the employees, which have the
--     last character as R or H in their name.
-- ----------------------------------------------------------
SELECT * FROM emp
WHERE ename LIKE '%R' OR ename LIKE '%H';


-- ----------------------------------------------------------
-- Q3. Display the records of the employees earning sal less
--     than 1000 and there is no comm provided.
-- ----------------------------------------------------------
SELECT * FROM emp
WHERE sal < 1000 AND comm IS NULL;


-- ----------------------------------------------------------
-- Q4. Produce the following output:
--     Details
--     SMITH is from the deptno 20, earns salary 800
-- ----------------------------------------------------------
SELECT CONCAT(ename, ' is from the deptno ', deptno, ', earns salary ', CAST(sal AS SIGNED)) AS Details
FROM emp;


-- ----------------------------------------------------------
-- Q5. Display the ename, sal, comm, sal+comm. For the null
--     value of commission, 10% of sal should be used.
-- ----------------------------------------------------------
SELECT ename, sal, comm,
       sal + IFNULL(comm, sal * 0.10) AS `sal+comm`
FROM emp;


-- ----------------------------------------------------------
-- Q6. Display the names, sal, job, deptno and raise in salary.
--     Raise rules:
--     a) Deptno 20, Clerk  -> 30% raise
--     b) Deptno 20, Analyst -> 50% raise
--     c) Deptno 30, Manager -> 60% raise
--     d) Deptno 30, Salesman -> 70% raise
--     e) Deptno 10, Clerk -> 10% raise
--     f) Others -> raise of 500
-- ----------------------------------------------------------
SELECT ename, sal, job, deptno,
    CASE
        WHEN deptno = 20 AND job = 'CLERK' THEN sal * 0.30
        WHEN deptno = 20 AND job = 'ANALYST' THEN sal * 0.50
        WHEN deptno = 30 AND job = 'MANAGER' THEN sal * 0.60
        WHEN deptno = 30 AND job = 'SALESMAN' THEN sal * 0.70
        WHEN deptno = 10 AND job = 'CLERK' THEN sal * 0.10
        ELSE 500
    END AS raise_in_salary
FROM emp;


-- ----------------------------------------------------------
-- Q7. Display the records of employees from the job Clerk
--     earning salary above 1000 as well as all Managers
--     earning salary above 2900.
-- ----------------------------------------------------------
SELECT * FROM emp
WHERE (job = 'CLERK' AND sal > 1000)
   OR (job = 'MANAGER' AND sal > 2900);


-- ----------------------------------------------------------
-- Q8. Display the records sorted as per the job. Within each
--     job the records are sorted as per the highest to lowest
--     commissions.
-- ----------------------------------------------------------
SELECT * FROM emp
ORDER BY job ASC, comm DESC;


-- ----------------------------------------------------------
-- Q9. Display name, salary, 30% of salary as tax and
--     salary – tax as take home salary for employees
--     working in deptno 20.
-- ----------------------------------------------------------
SELECT ename AS Name,
       sal AS Salary,
       sal * 0.30 AS Tax,
       sal - (sal * 0.30) AS `Take_Home_Salary`
FROM emp
WHERE deptno = 20;


-- ----------------------------------------------------------
-- Q10. Display records from emp table of all Salesman from
--      deptno 20 only.
-- ----------------------------------------------------------
SELECT * FROM emp
WHERE job = 'SALESMAN' AND deptno = 20;


-- ----------------------------------------------------------
-- Q11. Display records from emp table of all those employees
--      who are not reporting to anyone.
-- ----------------------------------------------------------
SELECT * FROM emp
WHERE mgr IS NULL;


-- ----------------------------------------------------------
-- Q12. Display records from emp table of those employees who
--      are earning salary less than or equal to 2000. Records
--      should be sorted as per deptno, and within deptno as
--      per their salaries highest to lowest.
-- ----------------------------------------------------------
SELECT * FROM emp
WHERE sal <= 2000
ORDER BY deptno ASC, sal DESC;


-- ----------------------------------------------------------
-- Q13. Display Name, Salary, Commission and Total as
--      Salary + 30% of Commission for all those employees
--      whose difference between Salary and Commission is
--      less than or equal to 1200.
-- ----------------------------------------------------------
SELECT ename AS Name,
       sal AS Salary,
       comm AS Commission,
       sal + (comm * 0.30) AS Total
FROM emp
WHERE ABS(sal - comm) <= 1200;


-- ============================================================
-- SECTION B: CREATE TABLE QUESTIONS (1 - 6)
-- ============================================================

-- ----------------------------------------------------------
-- Table 1: student_master
-- ----------------------------------------------------------
DROP TABLE IF EXISTS student_master;

CREATE TABLE student_master (
    Rollno INT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    City VARCHAR(30) DEFAULT 'Mumbai',
    Marks INT CHECK (Marks >= 0 AND Marks <= 100),
    Invoice_No VARCHAR(20) UNIQUE
);

INSERT INTO student_master VALUES (1, 'Abhinay Kumar', 'Pune', 85, 'INV001');
INSERT INTO student_master VALUES (2, 'Rahul Sharma', 'Mumbai', 72, 'INV002');
INSERT INTO student_master VALUES (3, 'Priya Singh', 'Delhi', 91, 'INV003');
INSERT INTO student_master VALUES (4, 'Sneha Patel', 'Mumbai', 68, NULL);
INSERT INTO student_master VALUES (5, 'Amit Joshi', 'Nagpur', 55, 'INV005');

SELECT * FROM student_master;


-- ----------------------------------------------------------
-- Table 2: certificate_details
-- (Rollno references student_master)
-- ----------------------------------------------------------
DROP TABLE IF EXISTS certificate_details;

CREATE TABLE certificate_details (
    Rollno INT,
    Date_Of_Certificate DATE NOT NULL,
    Course VARCHAR(30) CHECK (Course IN ('Oracle', 'Power BI', 'Azure Data Factory')),
    FOREIGN KEY (Rollno) REFERENCES student_master(Rollno)
);

INSERT INTO certificate_details VALUES (1, '2025-06-15', 'Oracle');
INSERT INTO certificate_details VALUES (2, '2025-07-20', 'Power BI');
INSERT INTO certificate_details VALUES (3, '2025-08-10', 'Azure Data Factory');
INSERT INTO certificate_details VALUES (4, '2025-09-05', 'Oracle');
INSERT INTO certificate_details VALUES (5, '2025-10-12', 'Power BI');

SELECT * FROM certificate_details;


-- ----------------------------------------------------------
-- Table 3: First_Attempt_Marks
-- (Composite Primary Key: Rollno + Subject)
-- ----------------------------------------------------------
DROP TABLE IF EXISTS First_Attempt_Grades;
DROP TABLE IF EXISTS First_Attempt_Marks;

CREATE TABLE First_Attempt_Marks (
    Rollno INT,
    Subject VARCHAR(30),
    Marks INT NOT NULL,
    PRIMARY KEY (Rollno, Subject)
);

INSERT INTO First_Attempt_Marks VALUES (1, 'Mathematics', 78);
INSERT INTO First_Attempt_Marks VALUES (1, 'Science', 85);
INSERT INTO First_Attempt_Marks VALUES (2, 'Mathematics', 62);
INSERT INTO First_Attempt_Marks VALUES (2, 'Science', 70);
INSERT INTO First_Attempt_Marks VALUES (3, 'Mathematics', 90);

SELECT * FROM First_Attempt_Marks;


-- ----------------------------------------------------------
-- Table 4: First_Attempt_Grades
-- (FK: Rollno, Subject -> First_Attempt_Marks)
-- ----------------------------------------------------------
CREATE TABLE First_Attempt_Grades (
    Rollno INT,
    Subject VARCHAR(30),
    Grade CHAR(1) CHECK (Grade IN ('A', 'B')),
    FOREIGN KEY (Rollno, Subject) REFERENCES First_Attempt_Marks(Rollno, Subject)
);

INSERT INTO First_Attempt_Grades VALUES (1, 'Mathematics', 'A');
INSERT INTO First_Attempt_Grades VALUES (1, 'Science', 'A');
INSERT INTO First_Attempt_Grades VALUES (2, 'Mathematics', 'B');
INSERT INTO First_Attempt_Grades VALUES (2, 'Science', 'B');
INSERT INTO First_Attempt_Grades VALUES (3, 'Mathematics', 'A');

SELECT * FROM First_Attempt_Grades;


-- ----------------------------------------------------------
-- Table 5: cost_analysis
-- (Import_Cost >= 40% of Export_Cost)
-- ----------------------------------------------------------
DROP TABLE IF EXISTS cost_analysis;

CREATE TABLE cost_analysis (
    Company_ID INT PRIMARY KEY,
    Company_Name VARCHAR(50) NOT NULL,
    Export_Cost DECIMAL(12,2),
    Import_Cost DECIMAL(12,2),
    CHECK (Import_Cost >= 0.40 * Export_Cost)
);

INSERT INTO cost_analysis VALUES (1, 'TCS', 500000, 250000);
INSERT INTO cost_analysis VALUES (2, 'Infosys', 800000, 400000);
INSERT INTO cost_analysis VALUES (3, 'Wipro', 600000, 300000);
INSERT INTO cost_analysis VALUES (4, 'HCL', 700000, 350000);
INSERT INTO cost_analysis VALUES (5, 'Tech Mahindra', 450000, 200000);

SELECT * FROM cost_analysis;


-- ----------------------------------------------------------
-- Table 6: Salesman_Data
-- (Sales_Amt > 5000 OR Profit_Amt > 700)
-- ----------------------------------------------------------
DROP TABLE IF EXISTS Salesman_Data;

CREATE TABLE Salesman_Data (
    Salesman_ID INT PRIMARY KEY,
    Salesman_Name VARCHAR(50) NOT NULL,
    Area_Code INT UNIQUE,
    Sales_Amt DECIMAL(12,2),
    Profit_Amt DECIMAL(12,2),
    CHECK (Sales_Amt > 5000 OR Profit_Amt > 700)
);

INSERT INTO Salesman_Data VALUES (1, 'Rajesh', 101, 8000, 900);
INSERT INTO Salesman_Data VALUES (2, 'Suresh', 102, 4500, 800);
INSERT INTO Salesman_Data VALUES (3, 'Mahesh', 103, 12000, 1500);
INSERT INTO Salesman_Data VALUES (4, 'Dinesh', 104, 6000, 600);
INSERT INTO Salesman_Data VALUES (5, 'Ramesh', 105, 3000, 750);

SELECT * FROM Salesman_Data;


-- ============================================================
-- Q14. Produce the exact same output as shown below:
--      Smith's salary is 800
-- ============================================================
SELECT CONCAT(CONCAT(UPPER(SUBSTRING(ename,1,1)), LOWER(SUBSTRING(ename,2))), '''s salary is ', CAST(sal AS SIGNED)) AS `Salary Details`
FROM emp;


-- ============================================================
-- Q15. Asia Table and Query
-- ============================================================
DROP TABLE IF EXISTS Asia;

CREATE TABLE Asia (
    TrID INT NOT NULL,
    Country VARCHAR(20) NOT NULL,
    PName VARCHAR(40),
    Amount INT NOT NULL,
    DOT DATE
);

INSERT INTO Asia VALUES (1, 'India', 'Laptop', 25000, '2017-03-17');
INSERT INTO Asia VALUES (2, 'India', 'Mobile', 10000, '2018-02-21');
INSERT INTO Asia VALUES (3, 'China', 'Laptop', 15000, '2017-10-04');
INSERT INTO Asia VALUES (4, 'China', 'Mobile', 80000, '2018-01-10');
INSERT INTO Asia VALUES (5, 'Singapore', 'Laptop', 90000, '2017-07-11');
INSERT INTO Asia VALUES (6, 'Singapore', 'Mobile', 18000, '2018-02-25');
INSERT INTO Asia VALUES (7, 'Malaysia', 'Laptop', 12000, '2017-05-29');
INSERT INTO Asia VALUES (8, 'Malaysia', 'Mobile', 28000, '2018-03-19');
INSERT INTO Asia VALUES (9, 'India', 'Laptop', 14000, '2017-04-11');
INSERT INTO Asia VALUES (10, 'India', 'Mobile', 70000, '2018-03-24');
INSERT INTO Asia VALUES (11, 'China', 'Laptop', 25000, '2017-10-06');
INSERT INTO Asia VALUES (12, 'China', 'Mobile', 19000, '2018-01-15');
INSERT INTO Asia VALUES (13, 'Singapore', 'Laptop', 100000, '2017-06-14');
INSERT INTO Asia VALUES (14, 'Singapore', 'Mobile', 35000, '2018-02-27');
INSERT INTO Asia VALUES (15, 'Malaysia', 'Laptop', 43000, '2017-08-21');
INSERT INTO Asia VALUES (16, 'Malaysia', 'Mobile', 45000, '2018-03-19');

-- Question: Display India records of year 2018 of Amount > 15000,
-- China records of year 2018 of Amount < 20000,
-- and Singapore records of year 2018 of Amount > 40000.
SELECT * FROM Asia
WHERE (Country = 'India' AND YEAR(DOT) = 2018 AND Amount > 15000)
   OR (Country = 'China' AND YEAR(DOT) = 2018 AND Amount < 20000)
   OR (Country = 'Singapore' AND YEAR(DOT) = 2018 AND Amount > 40000);


-- ============================================================
-- SECTION C: CREATE TABLE QUESTIONS (7 - 12)
-- (Same structure as tables 1-6 with different names)
-- ============================================================

-- ----------------------------------------------------------
-- Table 7: student_master_2
-- ----------------------------------------------------------
DROP TABLE IF EXISTS student_master_2;

CREATE TABLE student_master_2 (
    Rollno INT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    City VARCHAR(30) DEFAULT 'Mumbai',
    Marks INT CHECK (Marks >= 0 AND Marks <= 100),
    Invoice_No VARCHAR(20) UNIQUE
);

INSERT INTO student_master_2 VALUES (1, 'Ravi Kumar', 'Chennai', 88, 'INV101');
INSERT INTO student_master_2 VALUES (2, 'Sita Devi', 'Mumbai', 76, 'INV102');
INSERT INTO student_master_2 VALUES (3, 'Kiran Rao', 'Hyderabad', 93, 'INV103');
INSERT INTO student_master_2 VALUES (4, 'Neha Gupta', 'Mumbai', 60, NULL);
INSERT INTO student_master_2 VALUES (5, 'Vikram Singh', 'Jaipur', 45, 'INV105');

SELECT * FROM student_master_2;


-- ----------------------------------------------------------
-- Table 8: certificate_details_2
-- (Rollno references student_master_2 -- since student_details
--  is referenced in pdf, we use student_master_2 as parent)
-- ----------------------------------------------------------
DROP TABLE IF EXISTS certificate_details_2;

CREATE TABLE certificate_details_2 (
    Rollno INT,
    Date_Of_Certificate DATE NOT NULL,
    Course VARCHAR(30) CHECK (Course IN ('Oracle', 'Power BI', 'Azure Data Factory')),
    FOREIGN KEY (Rollno) REFERENCES student_master_2(Rollno)
);

INSERT INTO certificate_details_2 VALUES (1, '2025-05-10', 'Oracle');
INSERT INTO certificate_details_2 VALUES (2, '2025-06-22', 'Power BI');
INSERT INTO certificate_details_2 VALUES (3, '2025-07-18', 'Azure Data Factory');
INSERT INTO certificate_details_2 VALUES (4, '2025-08-01', 'Oracle');
INSERT INTO certificate_details_2 VALUES (5, '2025-09-15', 'Power BI');

SELECT * FROM certificate_details_2;


-- ----------------------------------------------------------
-- Table 9: First_Attempt_Marks_2
-- ----------------------------------------------------------
DROP TABLE IF EXISTS First_Attempt_Grades_2;
DROP TABLE IF EXISTS First_Attempt_Marks_2;

CREATE TABLE First_Attempt_Marks_2 (
    Rollno INT,
    Subject VARCHAR(30),
    Marks INT NOT NULL,
    PRIMARY KEY (Rollno, Subject)
);

INSERT INTO First_Attempt_Marks_2 VALUES (1, 'English', 75);
INSERT INTO First_Attempt_Marks_2 VALUES (1, 'History', 82);
INSERT INTO First_Attempt_Marks_2 VALUES (2, 'English', 68);
INSERT INTO First_Attempt_Marks_2 VALUES (2, 'History', 71);
INSERT INTO First_Attempt_Marks_2 VALUES (3, 'English', 88);

SELECT * FROM First_Attempt_Marks_2;


-- ----------------------------------------------------------
-- Table 10: First_Attempt_Grades_2
-- ----------------------------------------------------------
CREATE TABLE First_Attempt_Grades_2 (
    Rollno INT,
    Subject VARCHAR(30),
    Grade CHAR(1) CHECK (Grade IN ('A', 'B')),
    FOREIGN KEY (Rollno, Subject) REFERENCES First_Attempt_Marks_2(Rollno, Subject)
);

INSERT INTO First_Attempt_Grades_2 VALUES (1, 'English', 'A');
INSERT INTO First_Attempt_Grades_2 VALUES (1, 'History', 'A');
INSERT INTO First_Attempt_Grades_2 VALUES (2, 'English', 'B');
INSERT INTO First_Attempt_Grades_2 VALUES (2, 'History', 'B');
INSERT INTO First_Attempt_Grades_2 VALUES (3, 'English', 'A');

SELECT * FROM First_Attempt_Grades_2;


-- ----------------------------------------------------------
-- Table 11: cost_analysis_2
-- ----------------------------------------------------------
DROP TABLE IF EXISTS cost_analysis_2;

CREATE TABLE cost_analysis_2 (
    Company_ID INT PRIMARY KEY,
    Company_Name VARCHAR(50) NOT NULL,
    Export_Cost DECIMAL(12,2),
    Import_Cost DECIMAL(12,2),
    CHECK (Import_Cost >= 0.40 * Export_Cost)
);

INSERT INTO cost_analysis_2 VALUES (1, 'Reliance', 900000, 400000);
INSERT INTO cost_analysis_2 VALUES (2, 'Adani', 750000, 350000);
INSERT INTO cost_analysis_2 VALUES (3, 'Tata Steel', 1000000, 500000);
INSERT INTO cost_analysis_2 VALUES (4, 'JSW', 650000, 300000);
INSERT INTO cost_analysis_2 VALUES (5, 'Vedanta', 550000, 250000);

SELECT * FROM cost_analysis_2;


-- ----------------------------------------------------------
-- Table 12: Salesman_Data_2
-- ----------------------------------------------------------
DROP TABLE IF EXISTS Salesman_Data_2;

CREATE TABLE Salesman_Data_2 (
    Salesman_ID INT PRIMARY KEY,
    Salesman_Name VARCHAR(50) NOT NULL,
    Area_Code INT UNIQUE,
    Sales_Amt DECIMAL(12,2),
    Profit_Amt DECIMAL(12,2),
    CHECK (Sales_Amt > 5000 OR Profit_Amt > 700)
);

INSERT INTO Salesman_Data_2 VALUES (1, 'Anil', 201, 9000, 1100);
INSERT INTO Salesman_Data_2 VALUES (2, 'Vijay', 202, 4800, 850);
INSERT INTO Salesman_Data_2 VALUES (3, 'Sanjay', 203, 15000, 2000);
INSERT INTO Salesman_Data_2 VALUES (4, 'Ajay', 204, 7000, 650);
INSERT INTO Salesman_Data_2 VALUES (5, 'Manoj', 205, 3500, 720);

SELECT * FROM Salesman_Data_2;


-- ============================================================
-- SECTION D: UPDATE/DELETE QUERIES (Q1 - Q13)
-- Using students, instructors, courses, enrollments tables
-- ============================================================

-- First, create the required tables:

DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS instructors;
DROP TABLE IF EXISTS students;

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    first_name VARCHAR(30),
    last_name VARCHAR(30),
    email VARCHAR(50),
    city VARCHAR(30),
    state VARCHAR(30),
    registration_date DATE,
    gpa DECIMAL(3,2),
    status VARCHAR(20)
);

INSERT INTO students VALUES
(1,'Liam','Smith','liam1@email.com','Houston','Texas','2021-01-10',3.20,'ACTIVE'),
(2,'Noah','Johnson','noah2@email.com','Dallas','Texas','2022-03-12',2.80,'ACTIVE'),
(3,'Oliver','Williams','oliver3@email.com','Austin','Texas','2020-05-14',1.90,'ACTIVE'),
(4,'Elijah','Brown','elijah4@email.com','Miami','Florida','2023-02-01',3.70,'ACTIVE'),
(5,'James','Jones','james5@email.com','Orlando','Florida','2021-09-21',2.50,'ACTIVE'),
(6,'William','Garcia','william6@email.com','Phoenix','Arizona','2020-11-11',3.00,'ACTIVE'),
(7,'Benjamin','Miller','ben7@email.com','Denver','Colorado','2022-01-15',3.40,'ACTIVE'),
(8,'Lucas','Davis','lucas8@email.com','Chicago','Illinois','2019-06-18',2.10,'ACTIVE'),
(9,'Henry','Rodriguez','henry9@email.com','Seattle','Washington','2021-07-20',3.80,'ACTIVE'),
(10,'Alexander','Martinez','alex10@email.com','Boston','Massachusetts','2023-04-05',2.90,'ACTIVE'),
(11,'Mason','Hernandez','mason11@email.com','Houston','Texas','2021-02-14',3.60,'ACTIVE'),
(12,'Michael','Lopez','michael12@email.com','Dallas','Texas','2020-08-22',1.80,'ACTIVE'),
(13,'Ethan','Gonzalez','ethan13@email.com','Austin','Texas','2022-05-12',2.70,'ACTIVE'),
(14,'Daniel','Wilson','daniel14@email.com','Chicago','Illinois','2023-03-18',3.50,'ACTIVE'),
(15,'Jacob','Anderson','jacob15@email.com','Denver','Colorado','2021-10-01',2.40,'ACTIVE'),
(16,'Logan','Thomas','logan16@email.com','Phoenix','Arizona','2020-12-09',3.10,'ACTIVE'),
(17,'Jackson','Taylor','jackson17@email.com','Houston','Texas','2019-04-11',3.90,'ACTIVE'),
(18,'Levi','Moore','levi18@email.com','Miami','Florida','2022-06-06',2.30,'ACTIVE'),
(19,'Sebastian','Jackson','seb19@email.com','Seattle','Washington','2023-01-02',3.00,'ACTIVE'),
(20,'Mateo','Martin','mateo20@email.com','Boston','Massachusetts','2021-03-17',2.20,'ACTIVE'),
(21,'Jack','Lee','jack21@email.com','Dallas','Texas','2022-09-14',3.45,'ACTIVE'),
(22,'Owen','Perez','owen22@email.com','Austin','Texas','2021-12-12',2.75,'ACTIVE'),
(23,'Theodore','White','theo23@email.com','Chicago','Illinois','2020-05-05',3.30,'ACTIVE'),
(24,'Aiden','Harris','aiden24@email.com','Denver','Colorado','2023-07-19',2.60,'ACTIVE'),
(25,'Samuel','Sanchez','sam25@email.com','Phoenix','Arizona','2021-04-04',3.15,'ACTIVE'),
(26,'Joseph','Clark','joseph26@email.com','Miami','Florida','2022-02-02',1.95,'ACTIVE'),
(27,'John','Ramirez','john27@email.com','Houston','Texas','2020-06-16',2.85,'ACTIVE'),
(28,'David','Lewis','david28@email.com','Dallas','Texas','2023-08-21',3.75,'ACTIVE'),
(29,'Wyatt','Robinson','wyatt29@email.com','Austin','Texas','2021-01-29',2.10,'ACTIVE'),
(30,'Matthew','Walker','matt30@email.com','Chicago','Illinois','2022-11-10',3.55,'ACTIVE'),
(31,'Luke','Young','luke31@email.com','Denver','Colorado','2020-03-03',2.95,'ACTIVE'),
(32,'Asher','Allen','asher32@email.com','Phoenix','Arizona','2021-05-08',3.20,'ACTIVE'),
(33,'Carter','King','carter33@email.com','Miami','Florida','2023-09-01',2.45,'ACTIVE'),
(34,'Julian','Wright','julian34@email.com','Seattle','Washington','2020-10-15',3.05,'ACTIVE'),
(35,'Grayson','Scott','gray35@email.com','Boston','Massachusetts','2022-12-12',2.80,'ACTIVE'),
(36,'Leo','Torres','leo36@email.com','Houston','Texas','2021-06-06',3.60,'ACTIVE'),
(37,'Jayden','Nguyen','jay37@email.com','Dallas','Texas','2020-09-09',1.70,'ACTIVE'),
(38,'Gabriel','Hill','gab38@email.com','Austin','Texas','2023-02-20',3.25,'ACTIVE'),
(39,'Isaac','Flores','isaac39@email.com','Chicago','Illinois','2021-03-30',2.50,'ACTIVE'),
(40,'Lincoln','Green','lin40@email.com','Denver','Colorado','2022-07-07',3.10,'ACTIVE'),
(41,'Anthony','Adams','anth41@email.com','Phoenix','Arizona','2021-01-01',2.65,'ACTIVE'),
(42,'Hudson','Nelson','hud42@email.com','Miami','Florida','2020-02-02',3.85,'ACTIVE'),
(43,'Dylan','Baker','dylan43@email.com','Houston','Texas','2022-04-04',2.90,'ACTIVE'),
(44,'Ezra','Hall','ezra44@email.com','Dallas','Texas','2023-05-05',3.40,'ACTIVE'),
(45,'Thomas','Rivera','thomas45@email.com','Austin','Texas','2021-08-08',2.20,'ACTIVE'),
(46,'Charles','Campbell','charles46@email.com','Chicago','Illinois','2020-07-07',3.75,'ACTIVE'),
(47,'Christopher','Mitchell','chris47@email.com','Denver','Colorado','2022-03-03',2.55,'ACTIVE'),
(48,'Jaxon','Carter','jaxon48@email.com','Phoenix','Arizona','2021-09-09',3.05,'ACTIVE'),
(49,'Maverick','Roberts','mav49@email.com','Miami','Florida','2023-06-06',2.35,'ACTIVE'),
(50,'Josiah','Gomez','josiah50@email.com','Seattle','Washington','2020-12-12',3.50,'ACTIVE');


CREATE TABLE instructors (
    instructor_id INT PRIMARY KEY,
    first_name VARCHAR(30),
    last_name VARCHAR(30),
    hire_date DATE,
    salary DECIMAL(10,2),
    department VARCHAR(30)
);

INSERT INTO instructors VALUES
(1,'John','Adams','2012-03-15',75000,'Computer Science'),
(2,'Emily','Carter','2016-07-10',68000,'Mathematics'),
(3,'Michael','Brown','2010-01-20',82000,'Computer Science'),
(4,'Sarah','Davis','2018-09-05',60000,'Physics'),
(5,'Daniel','Evans','2014-11-12',72000,'Mathematics'),
(6,'Olivia','Foster','2011-05-22',88000,'Computer Science'),
(7,'Matthew','Garcia','2019-02-14',55000,'Chemistry'),
(8,'Sophia','Harris','2013-06-18',70000,'Physics'),
(9,'James','Irwin','2017-08-30',64000,'Mathematics'),
(10,'Ava','Johnson','2009-12-01',92000,'Computer Science');


CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50),
    department VARCHAR(30),
    credits INT,
    instructor_id INT,
    fee DECIMAL(10,2),
    FOREIGN KEY (instructor_id) REFERENCES instructors(instructor_id)
);

INSERT INTO courses VALUES
(1,'Java Programming','Computer Science',4,1,1200),
(2,'Data Structures','Computer Science',4,3,1300),
(3,'Database Systems','Computer Science',3,6,1100),
(4,'Calculus I','Mathematics',4,2,900),
(5,'Linear Algebra','Mathematics',3,5,950),
(6,'Statistics','Mathematics',3,9,1000),
(7,'Physics I','Physics',4,4,1050),
(8,'Quantum Mechanics','Physics',4,8,1250),
(9,'Organic Chemistry','Chemistry',4,7,1150),
(10,'Operating Systems','Computer Science',4,10,1400),
(11,'Web Development','Computer Science',3,1,1000),
(12,'Algorithms','Computer Science',4,3,1350),
(13,'Discrete Mathematics','Mathematics',3,2,950),
(14,'Thermodynamics','Physics',3,4,980),
(15,'Machine Learning','Computer Science',4,6,1500);


CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    grade VARCHAR(2),
    payment_status VARCHAR(20),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

INSERT INTO enrollments VALUES
(1,1,1,'2022-01-10','A','PAID'),
(2,2,2,'2022-02-11','B','PAID'),
(3,3,3,'2022-03-12',NULL,'UNPAID'),
(4,4,4,'2023-01-15','A','PAID'),
(5,5,5,'2023-02-20','C','PAID'),
(6,6,6,'2021-09-10','B','PAID'),
(7,7,7,'2022-04-14','A','PAID'),
(8,8,8,'2021-11-11','D','UNPAID'),
(9,9,9,'2023-03-03','B','PAID'),
(10,10,10,'2023-05-05',NULL,'UNPAID'),
(11,11,11,'2022-06-06','A','PAID'),
(12,12,12,'2021-07-07','F','UNPAID'),
(13,13,13,'2022-08-08','C','PAID'),
(14,14,14,'2023-09-09','B','PAID'),
(15,15,15,'2021-10-10','A','PAID'),
(16,16,1,'2022-11-11','B','PAID'),
(17,17,2,'2023-01-01','A','PAID'),
(18,18,3,'2021-02-02',NULL,'UNPAID'),
(19,19,4,'2022-03-03','C','PAID'),
(20,20,5,'2023-04-04','B','PAID'),
(21,21,6,'2021-05-05','A','PAID'),
(22,22,7,'2022-06-06','C','PAID'),
(23,23,8,'2023-07-07','B','PAID'),
(24,24,9,'2021-08-08','A','PAID'),
(25,25,10,'2022-09-09','B','PAID'),
(26,26,11,'2023-10-10','D','UNPAID'),
(27,27,12,'2021-11-11','A','PAID'),
(28,28,13,'2022-12-12','B','PAID'),
(29,29,14,'2023-01-15','C','PAID'),
(30,30,15,'2021-02-20','A','PAID'),
(31,31,1,'2022-03-25','B','PAID'),
(32,32,2,'2023-04-30','A','PAID'),
(33,33,3,'2021-05-15','C','UNPAID'),
(34,34,4,'2022-06-20','B','PAID'),
(35,35,5,'2023-07-25','A','PAID'),
(36,36,6,'2021-08-30','B','PAID'),
(37,37,7,'2022-09-10','F','UNPAID'),
(38,38,8,'2023-10-12','A','PAID'),
(39,39,9,'2021-11-14','C','PAID'),
(40,40,10,'2022-12-16','B','PAID'),
(41,41,11,'2023-01-18','A','PAID'),
(42,42,12,'2021-02-20','B','PAID'),
(43,43,13,'2022-03-22','C','PAID'),
(44,44,14,'2023-04-24','A','PAID'),
(45,45,15,'2021-05-26','B','PAID'),
(46,46,1,'2022-06-28','A','PAID'),
(47,47,2,'2023-07-30','C','PAID'),
(48,48,3,'2021-08-15','B','PAID'),
(49,49,4,'2022-09-17','A','PAID'),
(50,50,5,'2023-10-19','B','PAID');


-- ----------------------------------------------------------
-- Q1. Update GPA to 3.00 for all students whose GPA is below 2.00.
-- ----------------------------------------------------------
-- Before Update (affected rows):
SELECT student_id, first_name, last_name, gpa FROM students WHERE gpa < 2.00;

UPDATE students SET gpa = 3.00 WHERE gpa < 2.00;

-- After Update:
SELECT student_id, first_name, last_name, gpa FROM students
WHERE student_id IN (3, 12, 26, 37);


-- ----------------------------------------------------------
-- Q2. Increase salary by 8% for instructors in the 'Mathematics' department.
-- ----------------------------------------------------------
-- Before Update:
SELECT instructor_id, first_name, last_name, salary, department FROM instructors
WHERE department = 'Mathematics';

UPDATE instructors SET salary = salary * 1.08 WHERE department = 'Mathematics';

-- After Update:
SELECT instructor_id, first_name, last_name, salary, department FROM instructors
WHERE department = 'Mathematics';


-- ----------------------------------------------------------
-- Q3. Set student status to 'INACTIVE' for students registered before 2021.
-- ----------------------------------------------------------
-- Before Update:
SELECT student_id, first_name, last_name, registration_date, status FROM students
WHERE registration_date < '2021-01-01';

UPDATE students SET status = 'INACTIVE' WHERE registration_date < '2021-01-01';

-- After Update:
SELECT student_id, first_name, last_name, registration_date, status FROM students
WHERE registration_date < '2021-01-01';


-- ----------------------------------------------------------
-- Q4. Reduce course fee by 10% for courses having credits = 3.
-- ----------------------------------------------------------
-- Before Update:
SELECT course_id, course_name, credits, fee FROM courses WHERE credits = 3;

UPDATE courses SET fee = fee * 0.90 WHERE credits = 3;

-- After Update:
SELECT course_id, course_name, credits, fee FROM courses WHERE credits = 3;


-- ----------------------------------------------------------
-- Q5. Update payment_status to 'PAID' where grade is not blank (not NULL).
-- ----------------------------------------------------------
-- Before Update:
SELECT enrollment_id, student_id, grade, payment_status FROM enrollments
WHERE grade IS NOT NULL AND payment_status = 'UNPAID';

UPDATE enrollments SET payment_status = 'PAID' WHERE grade IS NOT NULL;

-- After Update:
SELECT enrollment_id, student_id, grade, payment_status FROM enrollments
WHERE enrollment_id IN (8, 12, 26, 33, 37);


-- ----------------------------------------------------------
-- Q6. Increase GPA by 0.10 for students from Texas.
-- ----------------------------------------------------------
-- Before Update (sample):
SELECT student_id, first_name, last_name, state, gpa FROM students
WHERE state = 'Texas' LIMIT 5;

UPDATE students SET gpa = gpa + 0.10 WHERE state = 'Texas';

-- After Update (sample):
SELECT student_id, first_name, last_name, state, gpa FROM students
WHERE state = 'Texas' LIMIT 5;


-- ----------------------------------------------------------
-- Q7. Update fee to 1000 for 'Web Development' course.
-- ----------------------------------------------------------
-- Before Update:
SELECT course_id, course_name, fee FROM courses WHERE course_name = 'Web Development';

UPDATE courses SET fee = 1000 WHERE course_name = 'Web Development';

-- After Update:
SELECT course_id, course_name, fee FROM courses WHERE course_name = 'Web Development';


-- ----------------------------------------------------------
-- Q8. Delete enrolments which have grade as 'F'.
-- ----------------------------------------------------------
-- Before Delete:
SELECT * FROM enrollments WHERE grade = 'F';

DELETE FROM enrollments WHERE grade = 'F';

-- After Delete (verify):
SELECT * FROM enrollments WHERE grade = 'F';


-- ----------------------------------------------------------
-- Q9. Increase salary by 5% for instructors whose salary is below 70000.
-- ----------------------------------------------------------
-- Before Update:
SELECT instructor_id, first_name, last_name, salary FROM instructors
WHERE salary < 70000;

UPDATE instructors SET salary = salary * 1.05 WHERE salary < 70000;

-- After Update:
SELECT instructor_id, first_name, last_name, salary FROM instructors
WHERE instructor_id IN (4, 7, 9);


-- ----------------------------------------------------------
-- Q10. Delete records from enrollments table of students who have not paid.
-- ----------------------------------------------------------
-- Before Delete:
SELECT * FROM enrollments WHERE payment_status = 'UNPAID';

DELETE FROM enrollments WHERE payment_status = 'UNPAID';

-- After Delete (verify):
SELECT * FROM enrollments WHERE payment_status = 'UNPAID';


-- ----------------------------------------------------------
-- Q11. Delete those courses who have their fees less than 1000.
-- ----------------------------------------------------------
-- Before Delete:
SELECT * FROM courses WHERE fee < 1000;

-- Note: Need to delete related enrollments first due to FK constraint
DELETE FROM enrollments WHERE course_id IN (SELECT course_id FROM courses WHERE fee < 1000);
DELETE FROM courses WHERE fee < 1000;

-- After Delete (verify):
SELECT * FROM courses WHERE fee < 1000;


-- ----------------------------------------------------------
-- Q12. Delete records of students from students table who have
--      their gpa above 4.00.
-- ----------------------------------------------------------
-- Before Delete:
SELECT * FROM students WHERE gpa > 4.00;

-- Note: Need to delete related enrollments first due to FK constraint
DELETE FROM enrollments WHERE student_id IN (SELECT student_id FROM students WHERE gpa > 4.00);
DELETE FROM students WHERE gpa > 4.00;

-- After Delete (verify):
SELECT * FROM students WHERE gpa > 4.00;


-- ----------------------------------------------------------
-- Q13. Change the instructor Matthew's department from
--      Chemistry to Physics.
-- ----------------------------------------------------------
-- Before Update:
SELECT * FROM instructors WHERE first_name = 'Matthew';

UPDATE instructors SET department = 'Physics' WHERE first_name = 'Matthew' AND department = 'Chemistry';

-- After Update:
SELECT * FROM instructors WHERE first_name = 'Matthew';


-- ============================================================
-- END OF ASSIGNMENT
-- ============================================================
