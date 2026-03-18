CREATE TABLE Customer (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    CustomerEmail VARCHAR(100) UNIQUE,
    CustomerMobile VARCHAR(15),
    CustomerAddress VARCHAR(200)
);

CREATE TABLE Category (
    ProductCategory VARCHAR(100) PRIMARY KEY,
    CategoryDescription VARCHAR(200)
);

CREATE TABLE Product (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    ProductPrice DECIMAL(10,2),
    ProductCategory VARCHAR(100),
    FOREIGN KEY (ProductCategory) REFERENCES Category(ProductCategory)
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    OrderStatus VARCHAR(50),
    PaymentMethod VARCHAR(50),
    ShippingCity VARCHAR(100),
    ShippingPincode VARCHAR(10),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);

CREATE TABLE OrderItems (
    OrderID INT,
    ProductID INT,
    Quantity INT CHECK (Quantity > 0),
    PRIMARY KEY (OrderID, ProductID),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Product(ProductID)
);