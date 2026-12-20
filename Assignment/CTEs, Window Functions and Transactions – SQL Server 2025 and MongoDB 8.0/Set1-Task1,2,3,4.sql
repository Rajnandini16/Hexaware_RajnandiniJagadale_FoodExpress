CREATE DATABASE BankTransferDB;
USE BankTransferDB;
CREATE TABLE accounts (
    account_id INT PRIMARY KEY,
    account_holder VARCHAR(100) NOT NULL,
    account_type VARCHAR(30),
    balance DECIMAL(12,2) NOT NULL,
    account_status VARCHAR(20) NOT NULL
);
CREATE TABLE transactions (
    transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    from_account INT,
    to_account INT,
    amount DECIMAL(12,2),
    transaction_date DATETIME,
    transaction_type VARCHAR(30),
    transaction_status VARCHAR(20),
    FOREIGN KEY (from_account) REFERENCES accounts(account_id),
    FOREIGN KEY (to_account) REFERENCES accounts(account_id)
);
CREATE TABLE transaction_fees (
    fee_id INT PRIMARY KEY AUTO_INCREMENT,
    transaction_id INT,
    fee_amount DECIMAL(10,2),
    fee_date DATETIME,
    FOREIGN KEY (transaction_id) REFERENCES transactions(transaction_id)
);
INSERT INTO accounts VALUES
(101,'Aarav Sharma','Savings',50000.00,'Active'),
(102,'Priya Patil','Savings',30000.00,'Active'),
(103,'Rohan Desai','Current',75000.00,'Active'),
(104,'Sneha Joshi','Savings',10000.00,'Active'),
(105,'Neha Kulkarni','Current',60000.00,'Active'),
(106,'Karan Shah','Savings',25000.00,'Inactive'),
(107,'Meera More','Savings',90000.00,'Active'),
(108,'Vivek Patil','Current',40000.00,'Active');
INSERT INTO transactions (from_account,to_account,amount,transaction_date,transaction_type,transaction_status) VALUES
(101,102,5000.00,'2026-11-01 10:00:00','Transfer','Completed'),
(103,104,10000.00,'2026-11-03 11:30:00','Transfer','Completed'),
(105,101,7500.00,'2026-11-05 09:15:00','Transfer','Completed'),
(102,107,3000.00,'2026-11-08 14:20:00','Transfer','Completed'),
(107,108,12000.00,'2026-11-12 16:00:00','Transfer','Completed'),
(104,103,2000.00,'2026-11-15 12:45:00','Transfer','Completed'),
(108,105,4500.00,'2026-11-18 10:30:00','Transfer','Completed'),
(101,103,6000.00,'2026-12-01 09:00:00','Transfer','Completed'),
(103,107,8000.00,'2026-12-05 13:15:00','Transfer','Completed'),
(105,102,3500.00,'2026-12-10 15:30:00','Transfer','Completed');
INSERT INTO transaction_fees (transaction_id,fee_amount,fee_date) VALUES
(1,10.00,'2026-11-01 10:00:00'),
(2,15.00,'2026-11-03 11:30:00'),
(3,10.00,'2026-11-05 09:15:00'),
(4,5.00,'2026-11-08 14:20:00'),
(5,20.00,'2026-11-12 16:00:00'),
(6,5.00,'2026-11-15 12:45:00'),
(7,10.00,'2026-11-18 10:30:00'),
(8,10.00,'2026-12-01 09:00:00'),
(9,15.00,'2026-12-05 13:15:00'),
(10,5.00,'2026-12-10 15:30:00');

-- -----------------------------------------------Set 1, Task 1
DELIMITER //

DROP PROCEDURE IF EXISTS TransferFunds//

CREATE PROCEDURE TransferFunds(
IN p_FromAccount INT,
IN p_ToAccount INT,
IN p_Amount DECIMAL(12,2)
)
BEGIN
DECLARE v_FromBalance DECIMAL(12,2);
DECLARE v_FromStatus VARCHAR(20);
DECLARE v_ToStatus VARCHAR(20);
DECLARE EXIT HANDLER FOR SQLEXCEPTION
BEGIN
ROLLBACK;
RESIGNAL;
END;
START TRANSACTION;
IF p_Amount<=0 THEN
SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Transfer amount must be greater than zero';
END IF;
IF p_FromAccount=p_ToAccount THEN
SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Source and destination accounts cannot be the same';
END IF;
SELECT balance,account_status
INTO v_FromBalance,v_FromStatus
FROM accounts
WHERE account_id=p_FromAccount
FOR UPDATE;
IF v_FromBalance IS NULL THEN
SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Source account does not exist';
END IF;
IF v_FromStatus<>'Active' THEN
SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Source account is inactive';
END IF;
SELECT account_status
INTO v_ToStatus
FROM accounts
WHERE account_id=p_ToAccount
FOR UPDATE;
IF v_ToStatus IS NULL THEN
SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Destination account does not exist';
END IF;
IF v_ToStatus<>'Active' THEN
SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Destination account is inactive';
END IF;
IF v_FromBalance<p_Amount THEN
SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Insufficient account balance';
END IF;
UPDATE accounts
SET balance=balance-p_Amount
WHERE account_id=p_FromAccount;
UPDATE accounts
SET balance=balance+p_Amount
WHERE account_id=p_ToAccount;
INSERT INTO transactions
(from_account,to_account,amount,transaction_date,transaction_type,transaction_status)
VALUES
(p_FromAccount,p_ToAccount,p_Amount,NOW(),'Transfer','Completed');
COMMIT;
END//

DELIMITER ;

CALL TransferFunds(101,102,5000.00);

SELECT * FROM accounts;
SELECT * FROM transactions;


-- -----------------------------------------------Set 1, Task 2
DELIMITER //

DROP PROCEDURE IF EXISTS TestTransferRollback//

CREATE PROCEDURE TestTransferRollback()
BEGIN
DECLARE EXIT HANDLER FOR SQLEXCEPTION
BEGIN
ROLLBACK;
SELECT 'Transaction failed. Rollback completed successfully.' AS Message;
END;
START TRANSACTION;
UPDATE accounts
SET balance=balance-2000
WHERE account_id=101;
SIGNAL SQLSTATE '45000'
SET MESSAGE_TEXT='Deliberate failure after debit';
UPDATE accounts
SET balance=balance+2000
WHERE account_id=102;
COMMIT;
END//

DELIMITER ;

SELECT account_id,account_holder,balance
FROM accounts
WHERE account_id IN (101,102);

CALL TestTransferRollback();

SELECT account_id,account_holder,balance
FROM accounts
WHERE account_id IN (101,102);


-- -----------------------------------------------Set 1, Task 3
START TRANSACTION;
UPDATE accounts
SET balance=balance-3000
WHERE account_id=101;
UPDATE accounts
SET balance=balance+3000
WHERE account_id=102;
INSERT INTO transactions
(from_account,to_account,amount,transaction_date,transaction_type,transaction_status)
VALUES
(101,102,3000,NOW(),'Transfer','Completed');
SET @TransactionID=LAST_INSERT_ID();
SAVEPOINT TransferCompleted;
INSERT INTO transaction_fees
(transaction_id,fee_amount,fee_date)
VALUES
(@TransactionID,25,NOW());
ROLLBACK TO SAVEPOINT TransferCompleted;
COMMIT;
SELECT * FROM accounts WHERE account_id IN (101,102);
SELECT * FROM transactions WHERE transaction_id=@TransactionID;
SELECT * FROM transaction_fees WHERE transaction_id=@TransactionID;


-- -----------------------------------------------Set 1, Task 4
WITH MonthlyTransactions AS (
SELECT transaction_id,from_account,to_account,amount,transaction_date,transaction_type,transaction_status
FROM transactions
WHERE transaction_date>='2026-12-01'
AND transaction_date<'2027-01-01'
),
AccountTransactions AS (
SELECT from_account AS account_id,transaction_id,transaction_date,amount,transaction_type,'Debit' AS transaction_direction
FROM MonthlyTransactions
UNION ALL
SELECT to_account AS account_id,transaction_id,transaction_date,amount,transaction_type,'Credit' AS transaction_direction
FROM MonthlyTransactions
),
Statement AS (
SELECT a.account_id,a.account_holder,t.transaction_id,t.transaction_date,t.transaction_type,t.transaction_direction,t.amount,
ROW_NUMBER() OVER(PARTITION BY a.account_id ORDER BY t.transaction_date,t.transaction_id) AS RowNumber,
a.balance,
LAG(a.balance) OVER(PARTITION BY a.account_id ORDER BY t.transaction_date,t.transaction_id) AS PreviousBalance
FROM accounts a
INNER JOIN AccountTransactions t ON a.account_id=t.account_id
)
SELECT account_id,account_holder,transaction_id,transaction_date,transaction_type,transaction_direction,amount,RowNumber,PreviousBalance,balance
FROM Statement
ORDER BY account_id,transaction_date,transaction_id;
