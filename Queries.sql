USE RideSharing


-- Query 1: Ride details - this shows who took each ride, 
-- who drove them, the fare, and the ride status
SELECT
    R.RideID,
    CONCAT(P.FirstName, ' ', P.LastName) AS PassengerName,
    CONCAT(D.FirstName, ' ', D.LastName) AS DriverName,
    R.Fare,
    R.RideStatus
FROM Ride R
INNER JOIN Passenger P
    ON R.PassengerID = P.PassengerID
LEFT JOIN Driver D
    ON R.DriverID = D.DriverID
ORDER BY R.RideID;

-- Query 2: Completed rides and earnings per driver - compares how many completed 
 -- rides each driver has and the total fares associated with those rides.
SELECT
    D.DriverID,
    CONCAT(D.FirstName, ' ', D.LastName) AS DriverName,
    COUNT(R.RideID) AS CompletedRides,
    COALESCE(SUM(R.Fare), 0) AS TotalEarnings
FROM Driver D
LEFT JOIN Ride R
    ON D.DriverID = R.DriverID
    AND R.RideStatus = 'Completed'
GROUP BY D.DriverID, D.FirstName, D.LastName
ORDER BY TotalEarnings DESC;


-- Query 3: Average customer ratings - finds each driver's average customer rating.
SELECT
    D.DriverID,
    CONCAT(D.FirstName, ' ', D.LastName) AS DriverName,
    COUNT(DR.RatingID) AS NumberOfRatings,
    ROUND(AVG(DR.RatingValue), 2) AS AverageRating
FROM Driver D
LEFT JOIN DriverRating DR
    ON D.DriverID = DR.DriverID
GROUP BY D.DriverID, D.FirstName, D.LastName
ORDER BY AverageRating DESC;


-- Query 4: Passengers with no rides - identify registered passengers who don't have any ride records.
SELECT
    P.PassengerID,
    CONCAT(P.FirstName, ' ', P.LastName) AS PassengerName,
    P.Email
FROM Passenger P
LEFT JOIN Ride R
    ON P.PassengerID = R.PassengerID
WHERE R.RideID IS NULL
ORDER BY PassengerName;


-- Query 5: Rides above the average fare - identify rides that cost more than the average fare across all rides.
SELECT
    RideID,
    PassengerID,
    Fare,
    RideStatus
FROM Ride
WHERE Fare > (
    SELECT AVG(Fare)
    FROM Ride
)
ORDER BY Fare DESC;


-- Query 6: Rides that used promotions - compare promoted rides with the promotions that were applied.
SELECT
    R.RideID,
    P.PromotionCode,
    P.Description AS PromotionDescription,
    R.Fare
FROM Ride R
INNER JOIN Promotion P
    ON R.PromotionID = P.PromotionID
WHERE R.PromotionID IN (
    SELECT PromotionID
    FROM Promotion
    WHERE PromotionStatus = 'Active'
)
ORDER BY R.Fare DESC;


-- Query 7: Passengers with above-average ride counts - Identify passengers who use the 
-- service more frequently than the average passenger.
SELECT
    P.PassengerID,
    CONCAT(P.FirstName, ' ', P.LastName) AS PassengerName,
    COUNT(R.RideID) AS TotalRides
FROM Passenger P
INNER JOIN Ride R
    ON P.PassengerID = R.PassengerID
GROUP BY P.PassengerID, P.FirstName, P.LastName
HAVING COUNT(R.RideID) > (
    SELECT AVG(RideCount)
    FROM (
        SELECT COUNT(*) AS RideCount
        FROM Ride
        GROUP BY PassengerID
    ) AS PassengerRideCounts
)
ORDER BY TotalRides DESC;


-- Query 8: Ratings above each driver's personal average - identify individual ratings that 
-- are higher than the average rating received by that same driver.
SELECT
    D.DriverID,
    CONCAT(D.FirstName, ' ', D.LastName) AS DriverName,
    DR.RatingValue,
    DR.RatingDate
FROM DriverRating DR
INNER JOIN Driver D
    ON DR.DriverID = D.DriverID
WHERE DR.RatingValue > (
    SELECT AVG(DR2.RatingValue)
    FROM DriverRating DR2
    WHERE DR2.DriverID = DR.DriverID
)
ORDER BY D.DriverID, DR.RatingValue DESC;



-- Query 9: Rides above their pickup location's average fare

SELECT
    R.RideID,
    L.Address AS PickupAddress,
    PCI.City,
    R.Fare
FROM Ride AS R
INNER JOIN Location AS L
    ON R.PickupLocationID = L.LocationID
INNER JOIN PostalCodeInfo AS PCI
    ON L.PostalCode = PCI.PostalCode
WHERE R.Fare > (
    SELECT AVG(R2.Fare)
    FROM Ride AS R2
    WHERE R2.PickupLocationID = R.PickupLocationID
)
ORDER BY PCI.City, R.Fare DESC;


-- Query 10: Cancellation report - review cancellations, who initiated them, and the fees associated with them.
SELECT
    RC.CancellationID,
    RC.RideID,
    RC.CancelledBy,
    RC.CancellationReason,
    RC.CancellationFee,
    RC.CancellationStatus
FROM RideCancellation RC
INNER JOIN Ride R
    ON RC.RideID = R.RideID
WHERE R.RideStatus = 'Cancelled'
ORDER BY RC.CancellationTime DESC;
