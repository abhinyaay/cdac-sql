CREATE TABLE student_master(
rollno INT PRIMARY KEY,
name VARCHAR(50) NOT NULL,
city VARCHAR(50) DEFAULT 'Mumbai',
marks INT CHECK (marks BETWEEN 0 AND 100),
invoice_no VARCHAR(20) UNIQUE
);