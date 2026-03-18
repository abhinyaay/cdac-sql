CREATE TABLE Branch (
    BranchID INT PRIMARY KEY,
    BranchName VARCHAR(100),
    BranchLocation VARCHAR(100),
    BranchManagerName VARCHAR(100)
);

CREATE TABLE Customer (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    CustomerEmail VARCHAR(100) UNIQUE,
    CustomerMobile VARCHAR(15),
    CustomerAddress VARCHAR(200)
);

CREATE TABLE Account (
    AccountNumber INT PRIMARY KEY,
    CustomerID INT,
    AccountType VARCHAR(50),
    AccountBalance DECIMAL(12,2) DEFAULT 0,
    AccountOpenDate DATE,
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);

CREATE TABLE Employee (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(100),
    EmployeePhone VARCHAR(15),
    BranchID INT,
    FOREIGN KEY (BranchID) REFERENCES Branch(BranchID)
);

CREATE TABLE Loan (
    LoanID INT PRIMARY KEY,
    CustomerID INT,
    LoanType VARCHAR(50),
    LoanAmount DECIMAL(12,2),
    LoanInterestRate DECIMAL(5,2),
    LoanStartDate DATE,
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);