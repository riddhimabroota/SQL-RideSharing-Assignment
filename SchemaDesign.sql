USE RideSharing;

CREATE TABLE Passenger (
    PassengerID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    PhoneNumber VARCHAR(20) NOT NULL UNIQUE,
    RegistrationDate DATE NOT NULL
);

CREATE TABLE Driver (
    DriverID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    PhoneNumber VARCHAR(20) NOT NULL UNIQUE,
    LicenseNumber VARCHAR(30) NOT NULL UNIQUE,
    DateOfBirth DATE NOT NULL,
    DriverRating DECIMAL(2,1),
    RegistrationDate DATE NOT NULL,
    DriverStatus VARCHAR(20) NOT NULL DEFAULT 'Active',
    CHECK (DriverRating BETWEEN 1.0 AND 5.0)
);
 

CREATE TABLE Location (
    LocationID INT PRIMARY KEY,
    Address VARCHAR(150) NOT NULL,
    City VARCHAR(50) NOT NULL,
    Province VARCHAR(50) NOT NULL,
    PostalCode VARCHAR(10) NOT NULL,
    Latitude DECIMAL(9,6),
    Longitude DECIMAL(9,6),
    CHECK (Latitude BETWEEN -90 AND 90),
    CHECK (Longitude BETWEEN -180 AND 180)
);

-- UPDATED after BCNF
ALTER TABLE Location
DROP COLUMN City,
DROP COLUMN Province,
ADD CONSTRAINT FK_Location_PostalCode
FOREIGN KEY (PostalCode)
REFERENCES PostalCodeInfo(PostalCode);

CREATE TABLE Promotion (
    PromotionID INT PRIMARY KEY,
    PromotionCode VARCHAR(30) NOT NULL UNIQUE,
    Description VARCHAR(225) NOT NULL,
    DiscountAmount DECIMAL(10,2),
    DiscountPercentage DECIMAL(5,2),
    StartDate DATE NOT NULL,
    EndDate DATE NOT NULL,
    PromotionStatus VARCHAR(20) NOT NULL,
    CHECK (DiscountAmount >= 0),
    CHECK (DiscountPercentage BETWEEN 0 AND 100),
    CHECK (EndDate >= StartDate)
);

CREATE TABLE RideRequest (
    RideRequestID INT PRIMARY KEY,
    PassengerID INT NOT NULL,
    RequestedVehicleType VARCHAR(50),
    PickupLocationID INT NOT NULL,
    DropoffLocationID INT NOT NULL,
    RequestTime DATETIME NOT NULL,
    RequestStatus VARCHAR(20) NOT NULL DEFAULT 'Requested',
    EstimatedFare DECIMAL(10,2),
    CHECK (EstimatedFare >= 0),
    FOREIGN KEY (PassengerID) 
    	REFERENCES Passenger(PassengerID),
    FOREIGN KEY (PickupLocationID) 
    	REFERENCES Location(LocationID), 
    FOREIGN KEY (DropoffLocationID) 
    	REFERENCES Location(LocationID)
    
);

CREATE TABLE Ride (
    RideID INT PRIMARY KEY,
    RideRequestID INT NOT NULL UNIQUE,
    DriverID INT,
    PassengerID INT NOT NULL,
    PickupLocationID INT NOT NULL,
    DropoffLocationID INT NOT NULL,
    PromotionID INT,
    RequestTime DATETIME NOT NULL,
    Fare DECIMAL(10,2) NOT NULL,
    RideStatus VARCHAR(20) NOT NULL,
    CHECK (Fare >= 0),
    
    FOREIGN KEY (RideRequestID) 
    	REFERENCES RideRequest(RideRequestID), 
    FOREIGN KEY (DriverID) 
    		REFERENCES Driver(DriverID), 
    FOREIGN KEY (PassengerID) 
    	REFERENCES Passenger(PassengerID), 
    FOREIGN KEY (PickupLocationID) 
    	REFERENCES Location(LocationID), 
    FOREIGN KEY (DropoffLocationID) 
    	REFERENCES Location(LocationID), 
    FOREIGN KEY (PromotionID) 
    	REFERENCES Promotion(PromotionID)
    );

CREATE TABLE Vehicle (
    VehicleID INT PRIMARY KEY,
    DriverID INT NOT NULL,
    LicensePlate VARCHAR(20) NOT NULL UNIQUE,
    Make VARCHAR(50) NOT NULL,
    Model VARCHAR(50) NOT NULL,
    Year YEAR NOT NULL,
    Colour VARCHAR(30),
    VehicleStatus VARCHAR(20) NOT NULL DEFAULT 'Active',
    
    FOREIGN KEY (DriverID) 
    	REFERENCES Driver(DriverID)
    );

CREATE TABLE Payment (
    PaymentID INT PRIMARY KEY,
    RideID INT NOT NULL UNIQUE,
    Amount DECIMAL(10,2) NOT NULL,
    TransactionNumber VARCHAR(50) NOT NULL UNIQUE,
    PaymentStatus VARCHAR(20) NOT NULL,
    PaymentDate DATETIME NOT NULL,
    PaymentMethod VARCHAR(30) NOT NULL,
    CHECK (Amount >= 0),
    
    FOREIGN KEY (RideID) 
    	REFERENCES Ride(RideID)
    );

CREATE TABLE DriverRating (
    RideID INT NOT NULL,
    RatingID INT NOT NULL,
    DriverID INT NOT NULL,
    PassengerID INT NOT NULL,
    RatingValue DECIMAL(2,1) NOT NULL,
    RatingDate DATETIME NOT NULL,
    PRIMARY KEY (RideID, RatingID),
    UNIQUE (RideID),
    CHECK (RatingValue BETWEEN 1.0 AND 5.0),
    
    FOREIGN KEY (RideID) 
    	REFERENCES Ride(RideID), 
    FOREIGN KEY (DriverID) 
    	REFERENCES Driver(DriverID), 
    FOREIGN KEY (PassengerID) 
    	REFERENCES Passenger(PassengerID)
    );

CREATE TABLE RideCancellation (
    CancellationID INT PRIMARY KEY,
    RideID INT NOT NULL UNIQUE,
    CancelledBy VARCHAR(20) NOT NULL,
    CancellationReason VARCHAR(255) NOT NULL,
    CancellationTime DATETIME NOT NULL,
    CancellationFee DECIMAL(10,2) DEFAULT 0.00,
    CancellationStatus VARCHAR(20) NOT NULL,
    CHECK (CancellationFee >= 0),
    FOREIGN KEY (RideID) 
    	REFERENCES Ride(RideID)
);

-- New Table after BCNF 
CREATE TABLE PostalCodeInfo (
    PostalCode VARCHAR(10) PRIMARY KEY,
    City VARCHAR(50) NOT NULL,
    Province VARCHAR(50) NOT NULL
);



