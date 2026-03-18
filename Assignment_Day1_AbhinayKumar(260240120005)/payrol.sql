CREATE TABLE Department (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100),
    DepartmentLocation VARCHAR(100)
);

CREATE TABLE Employee (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(100),
    EmployeeEmail VARCHAR(100),
    EmployeePhone VARCHAR(15),
    EmployeeAddress VARCHAR(200),
    Designation VARCHAR(100),
    BankAccountNumber VARCHAR(30) UNIQUE,
    DepartmentID INT,
    FOREIGN KEY (DepartmentID) REFERENCES Department(DepartmentID)
);

CREATE TABLE Payroll (
    PayrollID INT PRIMARY KEY,
    EmployeeID INT,
    PayrollMonth INT CHECK (PayrollMonth BETWEEN 1 AND 12),
    PayrollYear INT,
    BasicSalary DECIMAL(12,2),
    AllowanceAmount DECIMAL(12,2),
    DeductionAmount DECIMAL(12,2),
    TaxAmount DECIMAL(12,2),
    NetSalary DECIMAL(12,2),
    PayDate DATE,
    FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID)
);