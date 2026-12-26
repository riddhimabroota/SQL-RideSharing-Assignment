USE RideSharing

-- View 1: Driver Performance Report

CREATE OR REPLACE VIEW DriverPerformance AS
SELECT
    D.DriverID,
    CONCAT(D.FirstName, ' ', D.LastName) AS DriverName,
    COUNT(R.RideID) AS CompletedRides,
    COALESCE(SUM(R.Fare), 0) AS TotalFares,
    COALESCE(ROUND(AVG(R.Fare), 2), 0) AS AverageFare
FROM Driver D
LEFT JOIN Ride R
    ON D.DriverID = R.DriverID
    AND R.RideStatus = 'Completed'
GROUP BY D.DriverID, D.FirstName, D.LastName
ORDER BY TotalFares DESC;

-- Run first view:
 
SELECT *
FROM RideSharing.DriverPerformance
ORDER BY TotalFares DESC;

-- View 2: Payment Method Summary

CREATE OR REPLACE VIEW PaymentMethodSummary AS
SELECT
    PaymentMethod,
    COUNT(PaymentID) AS TotalTransactions,
    SUM(Amount) AS TotalCollected,
    ROUND(AVG(Amount), 2) AS AveragePayment
FROM Payment
WHERE PaymentStatus = 'Paid'
GROUP BY PaymentMethod
ORDER BY TotalCollected DESC;

-- Run: 

SELECT *
FROM PaymentMethodSummary
ORDER BY TotalCollected DESC;

-- View 3: Pickup Location Report

CREATE OR REPLACE VIEW PickupLocationSummary AS
SELECT
    L.LocationID,
    L.Address AS PickupAddress,
    L.City,
    COUNT(R.RideID) AS CompletedRides,
    COALESCE(ROUND(AVG(R.Fare), 2), 0) AS AverageFare
FROM Location L
LEFT JOIN Ride R
    ON L.LocationID = R.PickupLocationID
    AND R.RideStatus = 'Completed'
GROUP BY L.LocationID, L.Address, L.City
ORDER BY CompletedRides DESC;

-- Run: 

SELECT *
FROM PickupLocationSummary
ORDER BY CompletedRides DESC;

-- Fixed/New Pickup Location Summary 
CREATE OR REPLACE VIEW pickuplocationsummary AS
SELECT
    L.LocationID,
    L.Address,
    P.City,
    P.Province,
    COUNT(R.RideID) AS TotalRides
FROM Location L
JOIN PostalCodeInfo P
    ON L.PostalCode = P.PostalCode
LEFT JOIN Ride R
    ON L.LocationID = R.PickupLocationID
GROUP BY
    L.LocationID,
    L.Address,
    P.City,
    P.Province;