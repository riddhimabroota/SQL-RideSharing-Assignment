USE RideSharing;

-- Function 1: Caclulate Discounted Fare 

CREATE FUNCTION CalculateDiscountedFare(
    p_Fare DECIMAL(10,2),
    p_DiscountAmount DECIMAL(10,2),
    p_DiscountPercentage DECIMAL(5,2)
)
RETURNS DECIMAL(10,2)
DETERMINISTIC
RETURN ROUND(
    GREATEST(
        0,
        p_Fare - COALESCE(
            p_DiscountAmount,
            p_Fare * COALESCE(p_DiscountPercentage, 0) / 100
        )
    ),
    2
);

-- Test Run: 
SELECT CalculateDiscountedFare(22.50, NULL, 10.00)
AS DiscountedFare;

-- Run using actual RideSharing database 
SELECT
    Ride.RideID,
    Ride.Fare AS OriginalFare,
    Promotion.PromotionCode,
    Promotion.DiscountAmount,
    Promotion.DiscountPercentage,
    CalculateDiscountedFare(
        Ride.Fare,
        Promotion.DiscountAmount,
        Promotion.DiscountPercentage
    ) AS DiscountedFare
FROM Ride
LEFT JOIN Promotion
    ON Ride.PromotionID = Promotion.PromotionID;

-- Function 2: 
CREATE FUNCTION CalculatePaymentDifference(
    p_ExpectedFare DECIMAL(10,2),
    p_ActualPayment DECIMAL(10,2)
)
RETURNS DECIMAL(10,2)
DETERMINISTIC
RETURN ROUND(
    p_ExpectedFare - p_ActualPayment,
    2
);

-- Test Run: 
SELECT CalculatePaymentDifference(25.00, 20.00)
AS PaymentDifference;

-- Testing using RideSharing database 
SELECT
    Ride.RideID,
    Ride.Fare AS ExpectedFare,
    Payment.Amount AS ActualPayment,
    Payment.PaymentStatus,
    CalculatePaymentDifference(
        Ride.Fare,
        COALESCE(Payment.Amount, 0)
    ) AS PaymentDifference
FROM Ride
LEFT JOIN Payment
    ON Ride.RideID = Payment.RideID; 


-- Function 3: 
CREATE FUNCTION ClassifyFare(
    p_Fare DECIMAL(10,2)
)
RETURNS VARCHAR(20)
DETERMINISTIC
NO SQL
RETURN
    CASE
        WHEN p_Fare < 15 THEN 'Low Fare'
        WHEN p_Fare <= 25 THEN 'Moderate Fare'
        ELSE 'High Fare'
    END;

-- Test Run: 
SELECT
    ClassifyFare(12.00) AS Category1,
    ClassifyFare(20.00) AS Category2,
    ClassifyFare(30.00) AS Category3;

-- Test using RideSharing database 
SELECT
    Ride.RideID,
    Ride.Fare,
    ClassifyFare(Ride.Fare) AS FareCategory
FROM Ride;