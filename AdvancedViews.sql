USE RideSharing; 

-- Advanced View 1:
 
CREATE OR REPLACE VIEW DriverFinancialPerformanceView AS
SELECT
    Driver.DriverID,
    Driver.FirstName,
    Driver.LastName,

    (SELECT COUNT(Ride.RideID)
     FROM Ride
     WHERE Ride.DriverID = Driver.DriverID
    ) AS TotalRides,

    (SELECT SUM(Payment.Amount)
     FROM Payment
     WHERE Payment.RideID IN
         (SELECT Ride.RideID
          FROM Ride
          WHERE Ride.DriverID = Driver.DriverID)
    ) AS TotalRevenue

FROM Driver;

SELECT *
FROM DriverFinancialPerformanceView;