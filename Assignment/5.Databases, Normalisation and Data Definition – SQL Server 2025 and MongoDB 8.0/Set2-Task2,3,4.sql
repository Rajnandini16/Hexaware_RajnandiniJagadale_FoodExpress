-- Set2, Task2
CREATE DATABASE BankBranchDB;
USE BankBranchDB;
CREATE TABLE Customer (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerName VARCHAR(100) NOT NULL,
    Address VARCHAR(200) NOT NULL,
    Phone VARCHAR(15) UNIQUE
);
CREATE TABLE Branch (
    BranchID INT PRIMARY KEY AUTO_INCREMENT,
    BranchName VARCHAR(100) NOT NULL,
    BranchAddress VARCHAR(200) NOT NULL
);
CREATE TABLE RelationshipManager (
    ManagerID INT PRIMARY KEY AUTO_INCREMENT,
    ManagerName VARCHAR(100) NOT NULL,
    BranchID INT,
    FOREIGN KEY (BranchID) REFERENCES Branch(BranchID)
    ON UPDATE CASCADE
    ON DELETE SET NULL
);
CREATE TABLE AccountType (
    AccountTypeID INT PRIMARY KEY AUTO_INCREMENT,
    AccountTypeName VARCHAR(50) NOT NULL UNIQUE
);
CREATE TABLE Account (
    AccountID INT PRIMARY KEY AUTO_INCREMENT,
    AccountNumber VARCHAR(20) NOT NULL UNIQUE,
    AccountTypeID INT NOT NULL,
    BranchID INT NOT NULL,
    ManagerID INT,
    Balance DECIMAL(12,2) NOT NULL DEFAULT 0,
    OpenedDate DATE NOT NULL,
    CHECK (Balance >= 0),
    FOREIGN KEY (AccountTypeID) REFERENCES AccountType(AccountTypeID)
    ON UPDATE CASCADE
    ON DELETE RESTRICT,
    FOREIGN KEY (BranchID) REFERENCES Branch(BranchID)
    ON UPDATE CASCADE
    ON DELETE RESTRICT,
    FOREIGN KEY (ManagerID) REFERENCES RelationshipManager(ManagerID)
    ON UPDATE CASCADE
    ON DELETE SET NULL
);
CREATE TABLE AccountHolder (
    AccountID INT,
    CustomerID INT,
    PRIMARY KEY (AccountID, CustomerID),
    FOREIGN KEY (AccountID) REFERENCES Account(AccountID)
    ON UPDATE CASCADE
    ON DELETE CASCADE,
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
);
SHOW TABLES;


-- Set2, Task3
USE BankBranchDB;
CREATE TABLE TestAccounts (
    ID INT PRIMARY KEY AUTO_INCREMENT,
    AccountName VARCHAR(50)
);
INSERT INTO TestAccounts (AccountName)
VALUES
('Savings'),
('Current'),
('Fixed Deposit');
SELECT * FROM TestAccounts;
DELETE FROM TestAccounts WHERE ID = 2;
SELECT * FROM TestAccounts;
INSERT INTO TestAccounts (AccountName)
VALUES ('Salary');
SELECT * FROM TestAccounts;
TRUNCATE TABLE TestAccounts;
SELECT * FROM TestAccounts;
INSERT INTO TestAccounts (AccountName)
VALUES ('New Savings');
SELECT * FROM TestAccounts;
DROP TABLE TestAccounts;
SHOW TABLES;

-- Set2, Task4
USE BankBranchDB;
INSERT INTO Customer (CustomerName, Address, Phone) VALUES
('Raj', 'Kolhapur', '9876500001'),
('Priya', 'Pune', '9876500002'),
('Amit', 'Mumbai', '9876500003'),
('Sneha', 'Sangli', '9876500004'),
('Rahul', 'Satara', '9876500005');

INSERT INTO Branch (BranchName, BranchAddress) VALUES
('Main Branch', 'Kolhapur'),
('City Branch', 'Pune'),
('Central Branch', 'Mumbai');
INSERT INTO RelationshipManager (ManagerName, BranchID) VALUES
('Anita', 1),
('Vikram', 2),
('Neha', 3);
INSERT INTO AccountType (AccountTypeName) VALUES
('Savings'),
('Current'),
('Fixed Deposit');
INSERT INTO Account
(AccountNumber, AccountTypeID, BranchID, ManagerID, Balance, OpenedDate)
VALUES
('ACC101', 1, 1, 1, 50000, '2026-10-05'),
('ACC102', 2, 2, 2, 75000, '2026-10-12'),
('ACC103', 1, 1, 1, 30000, '2026-11-08'),
('ACC104', 3, 3, 3, 100000, '2026-11-15'),
('ACC105', 1, 2, 2, 45000, '2026-12-01');
INSERT INTO AccountHolder (AccountID, CustomerID) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5);
SELECT * FROM Customer;
SELECT * FROM Account;

UPDATE Account
SET Balance = 60000
WHERE AccountNumber = 'ACC101';
SELECT * FROM Account
WHERE AccountNumber = 'ACC101';

DELETE FROM AccountHolder
WHERE AccountID = 5;
DELETE FROM Account
WHERE AccountNumber = 'ACC105';
SELECT * FROM Account;

SELECT *
FROM Account
WHERE Balance > 40000
AND OpenedDate >= '2026-10-01';
SELECT *
FROM Account
WHERE BranchID = 1
OR BranchID = 2;
SELECT *
FROM Account
WHERE AccountTypeID IN (1, 3);
SELECT *
FROM Account
WHERE Balance BETWEEN 30000 AND 80000;
SELECT *
FROM Account
WHERE OpenedDate BETWEEN '2026-10-01' AND '2026-12-31'
AND Balance > 40000;