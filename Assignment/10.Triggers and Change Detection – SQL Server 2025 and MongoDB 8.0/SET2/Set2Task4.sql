USE BankBalanceDB;
GO

-- 1. Create test table
IF OBJECT_ID('TriggerTest', 'U') IS NULL
BEGIN
    CREATE TABLE TriggerTest
    (
        ID INT PRIMARY KEY,
        CounterValue INT
    );
END;
GO

-- 2. Insert initial record if it does not exist
IF NOT EXISTS (SELECT 1 FROM TriggerTest WHERE ID = 1)
BEGIN
    INSERT INTO TriggerTest VALUES (1, 0);
END;
GO

-- 3. Create recursive trigger
CREATE OR ALTER TRIGGER trg_RecursiveTest
ON TriggerTest
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF TRIGGER_NESTLEVEL() > 5
        RETURN;

    UPDATE t
    SET t.CounterValue = t.CounterValue + 1
    FROM TriggerTest AS t
    INNER JOIN inserted AS i
        ON t.ID = i.ID
    WHERE t.CounterValue < 5;
END;
GO

-- 4. Enable recursive triggers
ALTER DATABASE BankBalanceDB
SET RECURSIVE_TRIGGERS ON;
GO

-- 5. Reset counter and test recursion
UPDATE TriggerTest
SET CounterValue = 1
WHERE ID = 1;
GO

-- 6. Verify result
SELECT * FROM TriggerTest;
GO

-- 7. Disable recursive triggers
ALTER DATABASE BankBalanceDB
SET RECURSIVE_TRIGGERS OFF;
GO