CREATE TABLE Hotel (
    HotelID INT PRIMARY KEY,
    HotelName VARCHAR(100),
    HotelCity VARCHAR(100),
    HotelAddress VARCHAR(200)
);

CREATE TABLE Room (
    RoomNumber INT,
    HotelID INT,
    RoomType VARCHAR(50),
    RoomRate DECIMAL(10,2),
    RoomCapacity INT,
    RoomStatus VARCHAR(50),
    PRIMARY KEY (RoomNumber, HotelID),
    FOREIGN KEY (HotelID) REFERENCES Hotel(HotelID)
);

CREATE TABLE Guest (
    GuestID INT PRIMARY KEY,
    GuestName VARCHAR(100),
    GuestEmail VARCHAR(100),
    GuestMobile VARCHAR(15),
    GuestAddress VARCHAR(200)
);

CREATE TABLE Booking (
    BookingID INT PRIMARY KEY,
    GuestID INT,
    RoomNumber INT,
    HotelID INT,
    BookingDate DATE,
    CheckInDate DATE,
    CheckOutDate DATE,
    PaymentMethod VARCHAR(50),
    FOREIGN KEY (GuestID) REFERENCES Guest(GuestID),
    FOREIGN KEY (RoomNumber, HotelID) REFERENCES Room(RoomNumber, HotelID)
);