-- SET 3, TASK 4
USE TelecomDB;
GO

CREATE PROCEDURE usp_LowBalanceNotification_Cursor
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @SubscriberID INT;
    DECLARE @SubscriberName VARCHAR(100);
    DECLARE @Balance DECIMAL(10,2);

    DECLARE LowBalanceCursor CURSOR FOR
        SELECT SubscriberID, SubscriberName, Balance
        FROM Subscribers
        WHERE Balance < 50;

    OPEN LowBalanceCursor;

    FETCH NEXT FROM LowBalanceCursor
    INTO @SubscriberID, @SubscriberName, @Balance;

    WHILE @@FETCH_STATUS = 0
    BEGIN
        INSERT INTO NotificationLog
        (
            SubscriberID,
            NotificationMessage
        )
        VALUES
        (
            @SubscriberID,
            'Dear ' + @SubscriberName +
            ', your prepaid balance is below Rs. 50. Please recharge.'
        );

        FETCH NEXT FROM LowBalanceCursor
        INTO @SubscriberID, @SubscriberName, @Balance;
    END;

    CLOSE LowBalanceCursor;
    DEALLOCATE LowBalanceCursor;
END;
GO

EXEC usp_LowBalanceNotification_Cursor;
SELECT * FROM NotificationLog;
GO

INSERT INTO NotificationLog
(
    SubscriberID,
    NotificationMessage
)
SELECT
    SubscriberID,
    'Dear ' + SubscriberName +
    ', your prepaid balance is below Rs. 50. Please recharge.'
FROM Subscribers
WHERE Balance < 50;
SELECT * FROM NotificationLog;

-- cursor based execution 
DELETE FROM NotificationLog;
GO

SET STATISTICS TIME ON;

INSERT INTO NotificationLog
(
    SubscriberID,
    NotificationMessage
)
SELECT
    SubscriberID,
    'Dear ' + SubscriberName +
    ', your prepaid balance is below Rs. 50. Please recharge.'
FROM Subscribers
WHERE Balance < 50;

SET STATISTICS TIME OFF;
GO

-- set based exec time
DELETE FROM NotificationLog;
GO

SET STATISTICS TIME ON;

INSERT INTO NotificationLog
(
    SubscriberID,
    NotificationMessage
)
SELECT
    SubscriberID,
    'Dear ' + SubscriberName +
    ', your prepaid balance is below Rs. 50. Please recharge.'
FROM Subscribers
WHERE Balance < 50;

SET STATISTICS TIME OFF;
GO