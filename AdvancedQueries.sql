USE RideSharing;

DESCRIBE Ride;
DESCRIBE RideRequest;
DESCRIBE Payment;
DESCRIBE Promotion;
DESCRIBE Driver;
DESCRIBE Vehicle;
DESCRIBE Location;
DESCRIBE PostalCodeInfo;

-- Advanced Query 1: Peak Booking Hours Analysis

SELECT
    HOUR(RequestTime) AS BookingHour,
    COUNT(RideRequestID) AS TotalRequests,
    RANK() OVER (
        ORDER BY COUNT(RideRequestID) DESC
    ) AS HourRank
FROM RideRequest
GROUP BY HOUR(RequestTime)
ORDER BY TotalRequests DESC;

-- Advanced Query 2: Monthly Revenue Growth Analysis

WITH MonthlyRevenue AS (
    SELECT
        DATE_FORMAT(PaymentDate, '%Y-%m') AS RevenueMonth,
        SUM(Amount) AS TotalRevenue
    FROM Payment
    GROUP BY DATE_FORMAT(PaymentDate, '%Y-%m')
)
SELECT
    RevenueMonth,
    TotalRevenue,
    LAG(TotalRevenue) OVER (
        ORDER BY RevenueMonth
    ) AS PreviousMonthRevenue,
    TotalRevenue - LAG(TotalRevenue) OVER (
        ORDER BY RevenueMonth
    ) AS RevenueChange
FROM MonthlyRevenue
ORDER BY RevenueMonth;

-- Advacned Query 3: Payment Reconciliation Analysis

SELECT
    r.RideID,
    r.Fare AS ExpectedFare,
    p.Amount AS RecordedPayment,
    p.PaymentStatus,
    CASE
        WHEN p.PaymentID IS NULL THEN 'Missing Payment'
        WHEN ABS(r.Fare - p.Amount) > 0.01 THEN 'Payment Mismatch'
        ELSE 'Matched'
    END AS ReconciliationStatus,
    ROUND(r.Fare - COALESCE(p.Amount, 0), 2) AS PaymentDifference
FROM Ride AS r
LEFT JOIN Payment AS p
    ON r.RideID = p.RideID
WHERE p.PaymentID IS NULL
   OR ABS(r.Fare - p.Amount) > 0.01;

-- Advanced Query 4: Promotion Revenue Analysis

SELECT
    PromotionCode,
    COUNT(RideID) AS TotalRides,
    SUM(PaymentAmount) AS TotalRevenue
FROM
(
    SELECT
        Ride.RideID,
        Promotion.PromotionCode,
        (
            SELECT Payment.Amount
            FROM Payment
            WHERE Payment.RideID = Ride.RideID
        ) AS PaymentAmount
    FROM Ride, Promotion
    WHERE Ride.PromotionID = Promotion.PromotionID
) AS PromotionData
GROUP BY PromotionCode;