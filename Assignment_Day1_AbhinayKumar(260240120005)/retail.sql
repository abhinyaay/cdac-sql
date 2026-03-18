CREATE TABLE Supplier (
    SupplierID INT PRIMARY KEY,
    SupplierName VARCHAR(100),
    SupplierEmail VARCHAR(100),
    SupplierPhone VARCHAR(15),
    SupplierAddress VARCHAR(200)
);

CREATE TABLE Warehouse (
    WarehouseID INT PRIMARY KEY,
    WarehouseName VARCHAR(100),
    WarehouseLocation VARCHAR(100)
);

CREATE TABLE Category (
    ProductCategory VARCHAR(100) PRIMARY KEY,
    CategoryDescription VARCHAR(200)
);

CREATE TABLE Product (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    ProductCategory VARCHAR(100),
    ProductPrice DECIMAL(10,2),
    ProductStock INT,
    ReorderLevel INT,
    FOREIGN KEY (ProductCategory) REFERENCES Category(ProductCategory)
);

CREATE TABLE Purchase (
    PurchaseID INT PRIMARY KEY,
    SupplierID INT,
    ProductID INT,
    QuantityPurchased INT,
    PurchaseDate DATE,
    FOREIGN KEY (SupplierID) REFERENCES Supplier(SupplierID),
    FOREIGN KEY (ProductID) REFERENCES Product(ProductID)
);