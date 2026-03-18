CREATE TABLE Customer (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    CustomerEmail VARCHAR(100),
    CustomerPhone VARCHAR(15),
    CustomerAddress VARCHAR(200),
    SIMNumber VARCHAR(20) UNIQUE
);

CREATE TABLE Plan (
    PlanID INT PRIMARY KEY,
    PlanName VARCHAR(100),
    PlanType VARCHAR(50),
    PlanMonthlyCharge DECIMAL(10,2)
);

CREATE TABLE Tower (
    TowerID INT PRIMARY KEY,
    TowerLocation VARCHAR(100)
);

CREATE TABLE CallLog (
    CallID INT PRIMARY KEY,
    CustomerID INT,
    TowerID INT,
    CallDate DATE,
    CallDuration INT,
    CallCharge DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID),
    FOREIGN KEY (TowerID) REFERENCES Tower(TowerID)
);

CREATE TABLE Bill (
    BillID INT PRIMARY KEY,
    CustomerID INT,
    BillMonth INT,
    BillYear INT,
    BillAmount DECIMAL(10,2),
    PaymentStatus VARCHAR(50),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);