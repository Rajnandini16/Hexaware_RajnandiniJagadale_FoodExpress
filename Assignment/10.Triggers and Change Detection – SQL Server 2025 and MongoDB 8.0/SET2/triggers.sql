-- SET 2 , TASK 1
CREATE DATABASE BankBalanceDB;
GO
USE BankBalanceDB;
GO

CREATE TABLE Accounts
(
    AccountID INT IDENTITY(1,1) PRIMARY KEY,
    AccountHolder VARCHAR(100),
    AccountType VARCHAR(20),
    Balance DECIMAL(12,2)
);
GO

CREATE TABLE account_transaction
(
    TransactionID INT IDENTITY(1,1) PRIMARY KEY,
    AccountID INT,
    TransactionType VARCHAR(20),
    Amount DECIMAL(12,2),
    TransactionDate DATETIME DEFAULT GETDATE(),

    FOREIGN KEY (AccountID)
    REFERENCES Accounts(AccountID)
);
GO

CREATE TABLE Transaction_Audit
(
    AuditID INT IDENTITY(1,1) PRIMARY KEY,
    TransactionID INT,
    AccountID INT,
    OldTransactionType VARCHAR(20),
    NewTransactionType VARCHAR(20),
    OldAmount DECIMAL(12,2),
    NewAmount DECIMAL(12,2),
    ActionType VARCHAR(20),
    ChangedBy VARCHAR(100),
    ChangeDate DATETIME DEFAULT GETDATE()
);
GO

INSERT INTO Accounts
(AccountHolder, AccountType, Balance)
VALUES
('Rahul Sharma', 'Savings', 10000),
('Priya Patil', 'Savings', 15000),
('Amit Joshi', 'Current', 20000),
('Sneha More', 'Savings', 5000),
('Neha Kulkarni', 'Savings', 12000);
GO

INSERT INTO account_transaction
(AccountID, TransactionType, Amount)
VALUES
(1, 'Deposit', 5000),
(1, 'Withdrawal', 1000),
(2, 'Deposit', 3000),
(3, 'Withdrawal', 2000),
(4, 'Deposit', 1500),
(5, 'Withdrawal', 500);
GO

SELECT * FROM Accounts;
SELECT * FROM account_transaction;
SELECT * FROM Transaction_Audit;
GO

USE BankBalanceDB;
GO

CREATE TRIGGER trg_AccountTransactionAudit
ON account_transaction
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    SET NOCOUNT ON;

    -- INSERT operation
    INSERT INTO Transaction_Audit
    (
        TransactionID,
        AccountID,
        OldTransactionType,
        NewTransactionType,
        OldAmount,
        NewAmount,
        ActionType,
        ChangedBy,
        ChangeDate
    )
    SELECT
        i.TransactionID,
        i.AccountID,
        NULL,
        i.TransactionType,
        NULL,
        i.Amount,
        'INSERT',
        SUSER_SNAME(),
        GETDATE()
    FROM inserted i
    LEFT JOIN deleted d
        ON i.TransactionID = d.TransactionID
    WHERE d.TransactionID IS NULL;


    -- DELETE operation
    INSERT INTO Transaction_Audit
    (
        TransactionID,
        AccountID,
        OldTransactionType,
        NewTransactionType,
        OldAmount,
        NewAmount,
        ActionType,
        ChangedBy,
        ChangeDate
    )
    SELECT
        d.TransactionID,
        d.AccountID,
        d.TransactionType,
        NULL,
        d.Amount,
        NULL,
        'DELETE',
        SUSER_SNAME(),
        GETDATE()
    FROM deleted d
    LEFT JOIN inserted i
        ON d.TransactionID = i.TransactionID
    WHERE i.TransactionID IS NULL;


    -- UPDATE operation
    INSERT INTO Transaction_Audit
    (
        TransactionID,
        AccountID,
        OldTransactionType,
        NewTransactionType,
        OldAmount,
        NewAmount,
        ActionType,
        ChangedBy,
        ChangeDate
    )
    SELECT
        i.TransactionID,
        i.AccountID,
        d.TransactionType,
        i.TransactionType,
        d.Amount,
        i.Amount,
        'UPDATE',
        SUSER_SNAME(),
        GETDATE()
    FROM inserted i
    INNER JOIN deleted d
        ON i.TransactionID = d.TransactionID;

END;
GO

INSERT INTO account_transaction
(AccountID, TransactionType, Amount)
VALUES
(1, 'Deposit', 2000);
GO
UPDATE account_transaction
SET Amount = 2500
WHERE TransactionID = 1;
GO
DELETE FROM account_transaction
WHERE TransactionID = 2;
GO
SELECT *
FROM Transaction_Audit
ORDER BY AuditID;
GO

--------------------------------------------------------------------------------------

-- SET 2, TASK 2
USE BankBalanceDB;
GO

CREATE VIEW vw_AccountBalances
AS
SELECT
    AccountID,
    AccountHolder,
    AccountType,
    Balance
FROM Accounts;
GO

CREATE TRIGGER trg_PreventNegativeSavingsBalance
ON vw_AccountBalances
INSTEAD OF UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS
    (
        SELECT 1
        FROM inserted i
        INNER JOIN deleted d
            ON i.AccountID = d.AccountID
        WHERE d.AccountType = 'Savings'
          AND i.Balance < 0
    )
    BEGIN
        THROW 50001,
        'Error: Savings account balance cannot be negative.',
        1;
    END;

    -- Apply valid updates

    UPDATE a
    SET
        a.AccountHolder = i.AccountHolder,
        a.AccountType = i.AccountType,
        a.Balance = i.Balance
    FROM Accounts a
    INNER JOIN inserted i
        ON a.AccountID = i.AccountID;

    PRINT 'Account details updated successfully.';
END;
GO

UPDATE vw_AccountBalances
SET Balance = 12000
WHERE AccountID = 1; -- valid update
GO
UPDATE vw_AccountBalances
SET Balance = -500
WHERE AccountID = 2; -- invalid update
GO
SELECT *
FROM vw_AccountBalances
ORDER BY AccountID;
GO

