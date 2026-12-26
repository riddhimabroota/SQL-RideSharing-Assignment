USE RideSharing


-- Payment Reconciliation Analysis

EXPLAIN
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

-- Optimized Version
EXPLAIN
SELECT
    r.RideID,
    r.Fare AS ExpectedFare,
    NULL AS RecordedPayment,
    NULL AS PaymentStatus,
    'Missing Payment' AS ReconciliationStatus,
    ROUND(r.Fare, 2) AS PaymentDifference
FROM Ride AS r
LEFT JOIN Payment AS p
    ON r.RideID = p.RideID
WHERE p.PaymentID IS NULL

UNION ALL

SELECT
    r.RideID,
    r.Fare AS ExpectedFare,
    p.Amount AS RecordedPayment,
    p.PaymentStatus,
    'Payment Mismatch' AS ReconciliationStatus,
    ROUND(r.Fare - p.Amount, 2) AS PaymentDifference
FROM Ride AS r
INNER JOIN Payment AS p
    ON r.RideID = p.RideID
WHERE ABS(r.Fare - p.Amount) > 0.01;

-- Monthly Revenue Growth Analysis 

EXPLAIN
WITH MonthlyRevenue AS
(
    SELECT
        DATE_FORMAT(PaymentDate, '%Y-%m') AS RevenueMonth,
        SUM(Amount) AS TotalRevenue
    FROM Payment
    WHERE PaymentStatus = 'Paid'
    GROUP BY DATE_FORMAT(PaymentDate, '%Y-%m')
)
SELECT
    RevenueMonth,
    TotalRevenue,
    LAG(TotalRevenue) OVER (
        ORDER BY RevenueMonth
    ) AS PreviousMonthRevenue,
    ROUND(
        (
            (TotalRevenue - LAG(TotalRevenue) OVER (
                ORDER BY RevenueMonth
            ))
            /
            NULLIF(
                LAG(TotalRevenue) OVER (
                    ORDER BY RevenueMonth
                ), 0
            )
        ) * 100,
        2
    ) AS RevenueGrowthPercentage
FROM MonthlyRevenue
ORDER BY RevenueMonth;

-- Optimized Version
EXPLAIN
WITH MonthlyRevenue AS
(
    SELECT
        DATE_FORMAT(PaymentDate, '%Y-%m') AS RevenueMonth,
        SUM(Amount) AS TotalRevenue
    FROM Payment
    WHERE PaymentStatus = 'Paid'
    GROUP BY DATE_FORMAT(PaymentDate, '%Y-%m')
),
RevenueComparison AS
(
    SELECT
        RevenueMonth,
        TotalRevenue,
        LAG(TotalRevenue) OVER (
            ORDER BY RevenueMonth
        ) AS PreviousMonthRevenue
    FROM MonthlyRevenue
)
SELECT
    RevenueMonth,
    TotalRevenue,
    PreviousMonthRevenue,
    ROUND(
        (
            (TotalRevenue - PreviousMonthRevenue)
            / NULLIF(PreviousMonthRevenue, 0)
        ) * 100,
        2
    ) AS RevenueGrowthPercentage
FROM RevenueComparison
ORDER BY RevenueMonth;

-- Promotion Revenue Analysis 

EXPLAIN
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

-- Optimized Version 
EXPLAIN
SELECT
    Promotion.PromotionCode,
    COUNT(Ride.RideID) AS TotalRides,
    SUM(Payment.Amount) AS TotalRevenue
FROM Promotion
INNER JOIN Ride
    ON Promotion.PromotionID = Ride.PromotionID
LEFT JOIN Payment
    ON Ride.RideID = Payment.RideID
GROUP BY
    Promotion.PromotionID,
    Promotion.PromotionCode;
