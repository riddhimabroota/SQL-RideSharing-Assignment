
USE RideSharing;

-- 1. PASSENGER
INSERT INTO Passenger
(PassengerID, FirstName, LastName, Email, PhoneNumber, RegistrationDate)
VALUES
(1, 'Emma', 'Wilson', 'emma.wilson@example.com', '5195550101', '2025-01-10'),
(2, 'Liam', 'Brown', 'liam.brown@example.com', '5195550102', '2025-02-15'),
(3, 'Olivia', 'Martin', 'olivia.martin@example.com', '5195550103', '2025-03-20'),
(4, 'Noah', 'Taylor', 'noah.taylor@example.com', '5195550104', '2025-04-05'),
(5, 'Ava', 'Anderson', 'ava.anderson@example.com', '5195550105', '2025-04-18'),
(6, 'Ethan', 'Thomas', 'ethan.thomas@example.com', '5195550106', '2025-05-12'),
(7, 'Sophia', 'Jackson', 'sophia.jackson@example.com', '5195550107', '2025-06-01'),
(8, 'Lucas', 'White', 'lucas.white@example.com', '5195550108', '2025-06-22'),
(9, 'Mia', 'Harris', 'mia.harris@example.com', '5195550109', '2025-07-14'),
(10, 'Mason', 'Clark', 'mason.clark@example.com', '5195550110', '2025-08-09'),
(11, 'Isabella', 'Moore', 'isabella.moore@example.com', '5195550111', '2026-08-15');

INSERT INTO Passenger
(PassengerID, FirstName, LastName, Email, PhoneNumber, RegistrationDate)
VALUES
(11, 'Isabella', 'Moore', 'isabella.moore@example.com', '5195550111', '2026-08-15'),
(12, 'Benjamin', 'Lee', 'benjamin.lee@example.com', '5195550112', '2026-08-20'),
(13, 'Amelia', 'King', 'amelia.king@example.com', '5195550113', '2026-08-25');



-- 2. DRIVER
INSERT INTO Driver
(DriverID, FirstName, LastName, Email, PhoneNumber, LicenseNumber,
 DateOfBirth, DriverRating, RegistrationDate, DriverStatus)
VALUES
(1, 'Daniel', 'Scott', 'daniel.scott@example.com', '5195550201', 'LIC10001',
 '1990-05-12', 4.8, '2024-11-01', 'Active'),
(2, 'Chloe', 'Adams', 'chloe.adams@example.com', '5195550202', 'LIC10002',
 '1988-09-23', 4.6, '2024-12-10', 'Active'),
(3, 'Ryan', 'Baker', 'ryan.baker@example.com', '5195550203', 'LIC10003',
 '1995-02-17', 4.9, '2025-01-15', 'Active'),
(4, 'Grace', 'Nelson', 'grace.nelson@example.com', '5195550204', 'LIC10004',
 '1992-07-30', 4.3, '2025-02-20', 'Active'),
(5, 'Jacob', 'Hill', 'jacob.hill@example.com', '5195550205', 'LIC10005',
 '1987-12-08', 4.1, '2025-03-10', 'Inactive');

-- 3. LOCATION
INSERT INTO Location
(LocationID, Address, City, Province, PostalCode, Latitude, Longitude)
VALUES
(1, '75 University Avenue W', 'Waterloo', 'Ontario', 'N2L3C5', 43.472300, -80.544900),
(2, '200 University Avenue W', 'Waterloo', 'Ontario', 'N2L3G1', 43.471900, -80.547200),
(3, '1 King Street N', 'Waterloo', 'Ontario', 'N2J2W6', 43.465800, -80.522000),
(4, '50 Westmount Road N', 'Waterloo', 'Ontario', 'N2L2R5', 43.479000, -80.530000),
(5, '10 Fairway Road S', 'Kitchener', 'Ontario', 'N2A2N2', 43.425000, -80.438000),
(6, '2960 Kingsway Drive', 'Kitchener', 'Ontario', 'N2C1X1', 43.413000, -80.436000),
(7, '140 University Avenue', 'Waterloo', 'Ontario', 'N2J2W2', 43.464000, -80.520000),
(8, '75 King Street S', 'Waterloo', 'Ontario', 'N2J1P2', 43.463000, -80.522500);

-- 4. PROMOTION
INSERT INTO Promotion
(PromotionID, PromotionCode, Description, DiscountAmount,
 DiscountPercentage, StartDate, EndDate, PromotionStatus)
VALUES
(1, 'WELCOME5', 'Five dollar welcome discount', 5.00, NULL,
 '2025-01-01', '2027-12-31', 'Active'),
(2, 'STUDENT10', 'Ten percent student discount', NULL, 10.00,
 '2025-01-01', '2027-12-31', 'Active'),
(3, 'WEEKEND3', 'Three dollar weekend promotion', 3.00, NULL,
 '2025-01-01', '2027-12-31', 'Active');

-- 5. RIDE REQUEST
INSERT INTO RideRequest
(RideRequestID, PassengerID, RequestedVehicleType, PickupLocationID,
 DropoffLocationID, RequestTime, RequestStatus, EstimatedFare)
VALUES
(1, 1, 'Sedan', 1, 3, '2026-09-01 08:00:00', 'Completed', 18.00),
(2, 2, 'SUV', 2, 5, '2026-09-02 09:15:00', 'Completed', 25.00),
(3, 3, 'Sedan', 3, 4, '2026-09-03 10:30:00', 'Completed', 12.00),
(4, 4, 'Sedan', 4, 6, '2026-09-04 11:00:00', 'Completed', 22.00),
(5, 5, 'SUV', 5, 1, '2026-09-05 12:15:00', 'Completed', 30.00),
(6, 6, 'Sedan', 6, 7, '2026-09-06 13:20:00', 'Completed', 15.00),
(7, 7, 'Sedan', 7, 8, '2026-09-07 14:00:00', 'Cancelled', 10.00),
(8, 8, 'SUV', 8, 2, '2026-09-08 15:30:00', 'Completed', 20.00),
(9, 9, 'Sedan', 1, 6, '2026-09-09 16:45:00', 'Completed', 28.00),
(10, 10, 'Sedan', 4, 3, '2026-09-10 18:00:00', 'Cancelled', 14.00);


INSERT INTO RideRequest
(RideRequestID, PassengerID, RequestedVehicleType,
 PickupLocationID, DropoffLocationID, RequestTime,
 RequestStatus, EstimatedFare)
VALUES
(11, 1, 'Sedan', 1, 4, '2026-09-11 09:00:00', 'Completed', 16.00),
(12, 1, 'Sedan', 3, 5, '2026-09-12 10:00:00', 'Completed', 24.00),
(13, 2, 'SUV', 2, 6, '2026-09-13 11:00:00', 'Completed', 26.00);


-- 6. VEHICLE
INSERT INTO Vehicle
(VehicleID, DriverID, LicensePlate, Make, Model, Year, Colour, VehicleStatus)
VALUES
(1, 1, 'ONAB123', 'Toyota', 'Corolla', 2022, 'Black', 'Active'),
(2, 2, 'ONCD456', 'Honda', 'CR-V', 2023, 'White', 'Active'),
(3, 3, 'ONEF789', 'Hyundai', 'Elantra', 2021, 'Grey', 'Active'),
(4, 4, 'ONGH234', 'Toyota', 'Camry', 2024, 'Blue', 'Active'),
(5, 5, 'ONJK567', 'Mazda', 'CX-5', 2020, 'Red', 'Inactive');

-- 7. RIDE
INSERT INTO Ride
(RideID, RideRequestID, DriverID, PassengerID, PickupLocationID,
 DropoffLocationID, PromotionID, RequestTime, Fare, RideStatus)
VALUES
(1, 1, 1, 1, 1, 3, 1, '2026-09-01 08:00:00', 13.00, 'Completed'),
(2, 2, 2, 2, 2, 5, 2, '2026-09-02 09:15:00', 22.50, 'Completed'),
(3, 3, 3, 3, 3, 4, NULL, '2026-09-03 10:30:00', 12.00, 'Completed'),
(4, 4, 4, 4, 4, 6, 3, '2026-09-04 11:00:00', 19.00, 'Completed'),
(5, 5, 1, 5, 5, 1, NULL, '2026-09-05 12:15:00', 30.00, 'Completed'),
(6, 6, 2, 6, 6, 7, 1, '2026-09-06 13:20:00', 10.00, 'Completed'),
(7, 7, NULL, 7, 7, 8, NULL, '2026-09-07 14:00:00', 0.00, 'Cancelled'),
(8, 8, 3, 8, 8, 2, 2, '2026-09-08 15:30:00', 18.00, 'Completed'),
(9, 9, 4, 9, 1, 6, NULL, '2026-09-09 16:45:00', 28.00, 'Completed'),
(10, 10, NULL, 10, 4, 3, NULL, '2026-09-10 18:00:00', 0.00, 'Cancelled');


INSERT INTO Ride
(RideID, RideRequestID, DriverID, PassengerID,
 PickupLocationID, DropoffLocationID, PromotionID,
 RequestTime, Fare, RideStatus)
VALUES
(11, 11, 1, 1, 1, 4, NULL, '2026-09-11 09:00:00', 16.00, 'Completed'),
(12, 12, 3, 1, 3, 5, NULL, '2026-09-12 10:00:00', 24.00, 'Completed'),
(13, 13, 2, 2, 2, 6, NULL, '2026-09-13 11:00:00', 26.00, 'Completed');



-- 8. PAYMENT: completed rides only
INSERT INTO Payment
(PaymentID, RideID, Amount, TransactionNumber, PaymentStatus,
 PaymentDate, PaymentMethod)
VALUES
(1, 1, 13.00, 'TXN10001', 'Paid', '2026-09-01 08:35:00', 'Credit Card'),
(2, 2, 22.50, 'TXN10002', 'Paid', '2026-09-02 09:55:00', 'Debit Card'),
(3, 3, 12.00, 'TXN10003', 'Paid', '2026-09-03 10:55:00', 'Credit Card'),
(4, 4, 19.00, 'TXN10004', 'Paid', '2026-09-04 11:50:00', 'Cash'),
(5, 5, 30.00, 'TXN10005', 'Paid', '2026-09-05 13:10:00', 'Credit Card'),
(6, 6, 10.00, 'TXN10006', 'Paid', '2026-09-06 13:55:00', 'Debit Card'),
(7, 8, 18.00, 'TXN10008', 'Paid', '2026-09-08 16:05:00', 'Credit Card'),
(8, 9, 28.00, 'TXN10009', 'Paid', '2026-09-09 17:30:00', 'Apple Pay');

-- 9. DRIVER RATING
INSERT INTO DriverRating
(RideID, RatingID, DriverID, PassengerID, RatingValue, RatingDate)
VALUES
(1, 1, 1, 1, 5.0, '2026-09-01 08:40:00'),
(2, 2, 2, 2, 4.5, '2026-09-02 10:00:00'),
(3, 3, 3, 3, 5.0, '2026-09-03 11:00:00'),
(4, 4, 4, 4, 4.0, '2026-09-04 11:55:00'),
(5, 5, 1, 5, 4.5, '2026-09-05 13:15:00'),
(6, 6, 2, 6, 4.0, '2026-09-06 14:00:00');

-- 10. RIDE CANCELLATION
INSERT INTO RideCancellation
(CancellationID, RideID, CancelledBy, CancellationReason,
 CancellationTime, CancellationFee, CancellationStatus)
VALUES
(1, 7, 'Passenger', 'Passenger changed travel plans',
 '2026-09-07 14:05:00', 0.00, 'Processed'),
(2, 10, 'Passenger', 'Pickup location entered incorrectly',
 '2026-09-10 18:05:00', 0.00, 'Processed');

-- Checking if data was inserted

SELECT 'Passenger' AS TableName, COUNT(*) AS TotalRows FROM Passenger
UNION ALL
SELECT 'Driver', COUNT(*) FROM Driver
UNION ALL
SELECT 'Location', COUNT(*) FROM Location
UNION ALL
SELECT 'Promotion', COUNT(*) FROM Promotion
UNION ALL
SELECT 'RideRequest', COUNT(*) FROM RideRequest
UNION ALL
SELECT 'Ride', COUNT(*) FROM Ride
UNION ALL
SELECT 'Vehicle', COUNT(*) FROM Vehicle
UNION ALL
SELECT 'Payment', COUNT(*) FROM Payment
UNION ALL
SELECT 'DriverRating', COUNT(*) FROM DriverRating
UNION ALL
SELECT 'RideCancellation', COUNT(*) FROM RideCancellation;



INSERT INTO PostalCodeInfo (PostalCode, City, Province)
SELECT DISTINCT PostalCode, City, Province
FROM Location;
