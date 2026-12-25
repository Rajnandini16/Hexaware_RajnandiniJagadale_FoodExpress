-- SET 2, TASK 3
USE BankBalanceDB;
GO

SELECT AccountID, AccountHolder, AccountType, Balance
FROM Accounts
ORDER BY AccountID;
GO

UPDATE vw_AccountBalances
SET Balance =
    CASE AccountID
        WHEN 1 THEN 13000
        WHEN 2 THEN 16000
        WHEN 3 THEN 22000
        WHEN 4 THEN -1000
        WHEN 5 THEN 14000
    END
WHERE AccountID BETWEEN 1 AND 5; -- gives error, invalid update
GO

SELECT AccountID, AccountHolder, AccountType, Balance
FROM Accounts
ORDER BY AccountID;
GO

UPDATE vw_AccountBalances
SET Balance =
    CASE AccountID
        WHEN 1 THEN 13000
        WHEN 2 THEN 16000
        WHEN 3 THEN 22000
        WHEN 4 THEN 6000
        WHEN 5 THEN 14000
    END
WHERE AccountID BETWEEN 1 AND 5;
GO

SELECT AccountID, AccountHolder, AccountType, Balance
FROM Accounts
ORDER BY AccountID;
GO
