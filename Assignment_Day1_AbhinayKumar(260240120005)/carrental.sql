CREATE TABLE Branch (
    BranchID INT PRIMARY KEY,
    BranchName VARCHAR(100),
    BranchLocation VARCHAR(100)
);

CREATE TABLE Customer (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    CustomerEmail VARCHAR(100),
    CustomerPhone VARCHAR(15),
    CustomerAddress VARCHAR(200)
);

CREATE TABLE Car (
    CarRegistrationNumber VARCHAR(20) PRIMARY KEY,
    CarModel VARCHAR(100),
    CarCategory VARCHAR(50),
    CarDailyRate DECIMAL(10,2),
    CarStatus VARCHAR(50)
);

CREATE TABLE Rental (
    RentalID INT PRIMARY KEY,
    CustomerID INT,
    CarRegistrationNumber VARCHAR(20),
    BranchID INT,
    RentalStartDate DATE,
    ReturnDate DATE,
    RentalAmount DECIMAL(10,2),
    InsuranceProvider VARCHAR(100),
    InsurancePolicyNumber VARCHAR(50),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID),
    FOREIGN KEY (CarRegistrationNumber) REFERENCES Car(CarRegistrationNumber),
    FOREIGN KEY (BranchID) REFERENCES Branch(BranchID)
);