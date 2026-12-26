
USE RideSharing;

-- RideRequest relationships
ALTER TABLE RideRequest
ADD CONSTRAINT fk_RideRequest_Passenger
    FOREIGN KEY (PassengerID) REFERENCES Passenger(PassengerID),
ADD CONSTRAINT fk_RideRequest_PickupLocation
    FOREIGN KEY (PickupLocationID) REFERENCES Location(LocationID),
ADD CONSTRAINT fk_RideRequest_DropoffLocation
    FOREIGN KEY (DropoffLocationID) REFERENCES Location(LocationID);

-- Ride relationships
ALTER TABLE Ride
ADD CONSTRAINT fk_Ride_RideRequest
    FOREIGN KEY (RideRequestID) REFERENCES RideRequest(RideRequestID),
ADD CONSTRAINT fk_Ride_Driver
    FOREIGN KEY (DriverID) REFERENCES Driver(DriverID),
ADD CONSTRAINT fk_Ride_Passenger
    FOREIGN KEY (PassengerID) REFERENCES Passenger(PassengerID),
ADD CONSTRAINT fk_Ride_PickupLocation
    FOREIGN KEY (PickupLocationID) REFERENCES Location(LocationID),
ADD CONSTRAINT fk_Ride_DropoffLocation
    FOREIGN KEY (DropoffLocationID) REFERENCES Location(LocationID),
ADD CONSTRAINT fk_Ride_Promotion
    FOREIGN KEY (PromotionID) REFERENCES Promotion(PromotionID);

-- Vehicle relationship
ALTER TABLE Vehicle
ADD CONSTRAINT fk_Vehicle_Driver
    FOREIGN KEY (DriverID) REFERENCES Driver(DriverID);

-- Payment relationship
ALTER TABLE Payment
ADD CONSTRAINT fk_Payment_Ride
    FOREIGN KEY (RideID) REFERENCES Ride(RideID);

-- DriverRating relationships
ALTER TABLE DriverRating
ADD CONSTRAINT fk_DriverRating_Ride
    FOREIGN KEY (RideID) REFERENCES Ride(RideID),
ADD CONSTRAINT fk_DriverRating_Driver
    FOREIGN KEY (DriverID) REFERENCES Driver(DriverID),
ADD CONSTRAINT fk_DriverRating_Passenger
    FOREIGN KEY (PassengerID) REFERENCES Passenger(PassengerID);


SELECT
    TABLE_NAME,
    COLUMN_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'RideSharing'
AND REFERENCED_TABLE_NAME IS NOT NULL
ORDER BY TABLE_NAME, COLUMN_NAME;

