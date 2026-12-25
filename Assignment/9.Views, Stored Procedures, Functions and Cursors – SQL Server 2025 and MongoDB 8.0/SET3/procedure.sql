-- SET 3, TASK 2
USE TelecomDB;
GO

CREATE PROCEDURE usp_Recharge
    @SubscriberID INT,
    @PlanID INT,
    @RechargeAmount DECIMAL(10,2),
    @NewBalance DECIMAL(10,2) OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        BEGIN TRANSACTION;

        -- 1. Validate subscriber
        IF NOT EXISTS
        (
            SELECT 1
            FROM Subscribers
            WHERE SubscriberID = @SubscriberID
        )
        BEGIN
            THROW 50001, 'Invalid Subscriber ID.', 1;
        END;

        -- 2. Validate recharge amount
        IF @RechargeAmount <= 0
        BEGIN
            THROW 50002, 'Recharge amount must be greater than zero.', 1;
        END;

        -- 3. Validate recharge plan
        IF NOT EXISTS
        (
            SELECT 1
            FROM RechargePlans
            WHERE PlanID = @PlanID
              AND RechargeAmount = @RechargeAmount
        )
        BEGIN
            THROW 50003, 'Invalid Plan ID or recharge amount.', 1;
        END;

        -- 4. Check subscriber type
        IF NOT EXISTS
        (
            SELECT 1
            FROM Subscribers
            WHERE SubscriberID = @SubscriberID
              AND SubscriberType = 'Prepaid'
        )
        BEGIN
            THROW 50004, 'Recharge is allowed only for prepaid subscribers.', 1;
        END;

        -- 5. Update subscriber balance and validity
        UPDATE Subscribers
        SET
            Balance = Balance + @RechargeAmount,
            ValidityExpiryDate =
                DATEADD
                (
                    DAY,
                    (SELECT ValidityDays
                     FROM RechargePlans
                     WHERE PlanID = @PlanID),
                    CASE
                        WHEN ValidityExpiryDate < CAST(GETDATE() AS DATE)
                        THEN CAST(GETDATE() AS DATE)
                        ELSE ValidityExpiryDate
                    END
                )
        WHERE SubscriberID = @SubscriberID;

        -- 6. Insert recharge history
        INSERT INTO RechargeHistory
        (
            SubscriberID,
            PlanID,
            RechargeAmount
        )
        VALUES
        (
            @SubscriberID,
            @PlanID,
            @RechargeAmount
        );

        -- 7. Return updated balance
        SELECT @NewBalance = Balance
        FROM Subscribers
        WHERE SubscriberID = @SubscriberID;

        COMMIT TRANSACTION;
    END TRY

    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        THROW;
    END CATCH;
END;
GO

DECLARE @Balance DECIMAL(10,2);
EXEC usp_Recharge
    @SubscriberID = 1,
    @PlanID = 1,
    @RechargeAmount = 99.00,
    @NewBalance = @Balance OUTPUT;

SELECT @Balance AS NewBalance;

SELECT
    SubscriberID,
    SubscriberName,
    Balance,
    ValidityExpiryDate
FROM Subscribers
WHERE SubscriberID = 1;

SELECT *
FROM RechargeHistory
WHERE SubscriberID = 1;

DECLARE @Balance DECIMAL(10,2); -- Gives error message
EXEC usp_Recharge
    @SubscriberID = 1,
    @PlanID = 1,
    @RechargeAmount = -50,
    @NewBalance = @Balance OUTPUT;


----------------------------------------------------------------------------------------------

-- SET 3, TASK 3
USE TelecomDB;
GO

CREATE FUNCTION fn_ValidityDaysLeft
(
    @SubscriberID INT
)
RETURNS INT
AS
BEGIN
    DECLARE @DaysLeft INT;

    SELECT @DaysLeft =
        DATEDIFF(DAY, CAST(GETDATE() AS DATE), ValidityExpiryDate)
    FROM Subscribers
    WHERE SubscriberID = @SubscriberID;

    RETURN ISNULL(@DaysLeft, 0);
END;
GO

SELECT
    SubscriberID,
    SubscriberName,
    ValidityExpiryDate,
    dbo.fn_ValidityDaysLeft(SubscriberID) AS ValidityDaysLeft
FROM Subscribers;

CREATE FUNCTION fn_LastFiveRecharges
(
    @SubscriberID INT
)
RETURNS TABLE
AS
RETURN
(
    SELECT TOP 5
        r.RechargeID,
        r.SubscriberID,
        s.SubscriberName,
        p.PlanName,
        r.RechargeAmount,
        r.RechargeDate
    FROM RechargeHistory r
    INNER JOIN Subscribers s
        ON r.SubscriberID = s.SubscriberID
    INNER JOIN RechargePlans p
        ON r.PlanID = p.PlanID
    WHERE r.SubscriberID = @SubscriberID
    ORDER BY r.RechargeDate DESC, r.RechargeID DESC
);
GO
SELECT * FROM dbo.fn_LastFiveRecharges(1);
SELECT * FROM dbo.fn_LastFiveRecharges(4);
-- Scalar function
SELECT
    SubscriberName,
    dbo.fn_ValidityDaysLeft(SubscriberID) AS DaysLeft
FROM Subscribers;

-- Table-valued function
SELECT *
FROM dbo.fn_LastFiveRecharges(1);
