-- SET 3 , TASK 1
CREATE DATABASE TelecomDB;
GO

USE TelecomDB;
GO
CREATE TABLE Subscribers
(
    SubscriberID INT IDENTITY(1,1) PRIMARY KEY,
    SubscriberName VARCHAR(100),
    MobileNumber VARCHAR(15),
    SubscriberType VARCHAR(20),
    Balance DECIMAL(10,2),
    ValidityExpiryDate DATE
);
CREATE TABLE RechargePlans
(
    PlanID INT IDENTITY(1,1) PRIMARY KEY,
    PlanName VARCHAR(100),
    RechargeAmount DECIMAL(10,2),
    ValidityDays INT
);
CREATE TABLE RechargeHistory
(
    RechargeID INT IDENTITY(1,1) PRIMARY KEY,
    SubscriberID INT,
    PlanID INT,
    RechargeAmount DECIMAL(10,2),
    RechargeDate DATETIME DEFAULT GETDATE(),

    FOREIGN KEY (SubscriberID) REFERENCES Subscribers(SubscriberID),
    FOREIGN KEY (PlanID) REFERENCES RechargePlans(PlanID)
);
CREATE TABLE NotificationLog
(
    NotificationID INT IDENTITY(1,1) PRIMARY KEY,
    SubscriberID INT,
    NotificationMessage VARCHAR(255),
    NotificationDate DATETIME DEFAULT GETDATE(),
    IsRead BIT DEFAULT 0,

    FOREIGN KEY (SubscriberID) REFERENCES Subscribers(SubscriberID)
);
INSERT INTO Subscribers
(SubscriberName, MobileNumber, SubscriberType, Balance, ValidityExpiryDate)
VALUES
('Rahul Sharma', '9876543210', 'Prepaid', 25.00, DATEADD(DAY, 20, GETDATE())),
('Priya Patil', '9876543211', 'Prepaid', 120.00, DATEADD(DAY, 30, GETDATE())),
('Amit Joshi', '9876543212', 'Postpaid', 15.00, DATEADD(DAY, 10, GETDATE())),
('Sneha More', '9876543213', 'Prepaid', 40.00, DATEADD(DAY, 5, GETDATE())),
('Neha Kulkarni', '9876543214', 'Postpaid', 200.00, DATEADD(DAY, 25, GETDATE()));

INSERT INTO RechargePlans
(PlanName, RechargeAmount, ValidityDays)
VALUES
('Basic Plan', 99.00, 28),
('Smart Plan', 199.00, 56),
('Premium Plan', 299.00, 84);

INSERT INTO RechargeHistory
(SubscriberID, PlanID, RechargeAmount)
VALUES
(1, 1, 99.00),
(1, 2, 199.00),
(2, 2, 199.00),
(3, 1, 99.00),
(4, 1, 99.00),
(4, 3, 299.00),
(5, 2, 199.00);
GO

CREATE VIEW vw_prepaid_subscribers
AS
SELECT
    SubscriberID,
    SubscriberName,
    MobileNumber,
    Balance,
    ValidityExpiryDate
FROM Subscribers
WHERE SubscriberType = 'Prepaid';
SELECT * FROM vw_prepaid_subscribers;
GO

CREATE VIEW vw_recharge_summary
AS
SELECT
    s.SubscriberID,
    s.SubscriberName,
    COUNT(r.RechargeID) AS TotalRecharges,
    ISNULL(SUM(r.RechargeAmount), 0) AS TotalRechargeAmount,
    MAX(r.RechargeDate) AS LastRechargeDate
FROM Subscribers s
LEFT JOIN RechargeHistory r
    ON s.SubscriberID = r.SubscriberID
GROUP BY
    s.SubscriberID,
    s.SubscriberName;
SELECT * FROM vw_recharge_summary;
SELECT * FROM vw_prepaid_subscribers;
