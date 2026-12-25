CREATE DATABASE BankLoanDB;
USE BankLoanDB;
CREATE TABLE branches(
branch_id INT PRIMARY KEY,
branch_name VARCHAR(100) NOT NULL,
city VARCHAR(50) NOT NULL
);
CREATE TABLE customers(
customer_id INT PRIMARY KEY,
customer_name VARCHAR(100) NOT NULL,
city VARCHAR(50) NOT NULL
);
CREATE TABLE loans(
loan_id INT PRIMARY KEY,
customer_id INT NOT NULL,
branch_id INT NOT NULL,
loan_amount DECIMAL(12,2) NOT NULL,
interest_rate DECIMAL(5,2) NOT NULL,
loan_date DATE NOT NULL,
due_date DATE NOT NULL,
total_installments INT NOT NULL,
paid_installments INT NOT NULL,
overdue_installments INT NOT NULL,
status VARCHAR(30) NOT NULL,
FOREIGN KEY(customer_id) REFERENCES customers(customer_id),
FOREIGN KEY(branch_id) REFERENCES branches(branch_id)
);
CREATE TABLE repayments(
repayment_id INT PRIMARY KEY,
loan_id INT NOT NULL,
repayment_date DATE NOT NULL,
amount DECIMAL(12,2) NOT NULL,
FOREIGN KEY(loan_id) REFERENCES loans(loan_id)
);
CREATE TABLE loan_guarantors(
guarantor_id INT PRIMARY KEY,
loan_id INT NOT NULL,
guarantor_customer_id INT NOT NULL,
FOREIGN KEY(loan_id) REFERENCES loans(loan_id),
FOREIGN KEY(guarantor_customer_id) REFERENCES customers(customer_id)
);
INSERT INTO branches VALUES
(1,'Pune Main Branch','Pune'),
(2,'Mumbai Central Branch','Mumbai'),
(3,'Kolhapur Branch','Kolhapur'),
(4,'Nashik Branch','Nashik'),
(5,'Nagpur Branch','Nagpur');
INSERT INTO customers VALUES
(1,'Aarav Sharma','Pune'),
(2,'Priya Patil','Mumbai'),
(3,'Rohan Desai','Kolhapur'),
(4,'Sneha Joshi','Sangli'),
(5,'Neha Kulkarni','Satara'),
(6,'Karan Shah','Pune'),
(7,'Meera More','Nashik'),
(8,'Vivek Patil','Mumbai');
INSERT INTO loans VALUES
(101,1,1,500000,8.5,'2025-01-10','2026-12-01',36,25,4,'Active'),
(102,1,2,300000,9.0,'2025-03-15','2026-12-15',24,18,1,'Active'),
(103,2,1,700000,8.0,'2025-02-20','2026-11-30',36,20,2,'Active'),
(104,3,2,250000,9.5,'2025-04-12','2026-12-10',24,15,0,'Active'),
(105,4,3,400000,8.75,'2025-05-18','2026-10-15',36,20,5,'Active'),
(106,5,3,600000,8.25,'2025-06-22','2026-12-20',36,22,1,'Active'),
(107,6,1,350000,9.0,'2025-07-10','2026-11-20',24,12,0,'Active'),
(108,7,4,450000,8.5,'2025-08-05','2026-12-05',36,16,3,'Active'),
(109,8,2,550000,8.0,'2025-09-14','2026-12-18',36,14,2,'Active'),
(110,2,3,200000,10.0,'2025-10-01','2026-12-22',24,10,0,'Active');
INSERT INTO repayments VALUES
(1,101,'2026-10-10',15000),
(2,101,'2026-11-10',15000),
(3,101,'2026-12-10',15000),
(4,102,'2026-08-15',12000),
(5,102,'2026-09-15',12000),
(6,103,'2026-11-05',20000),
(7,104,'2026-12-05',10000),
(8,105,'2026-09-10',14000),
(9,105,'2026-10-10',14000),
(10,106,'2026-12-01',18000),
(11,107,'2026-11-15',11000),
(12,108,'2026-10-20',13000),
(13,109,'2026-08-18',16000),
(14,110,'2026-12-12',9000);
INSERT INTO loan_guarantors VALUES
(1,101,2),
(2,102,3),
(3,103,1),
(4,104,5),
(5,105,6),
(6,106,4),
(7,107,2),
(8,108,8),
(9,109,7),
(10,110,1);
SHOW TABLES;
SELECT * FROM branches;
SELECT * FROM customers;
SELECT * FROM loans;
SELECT * FROM repayments;
SELECT * FROM loan_guarantors;



-- Set 2, Task 1
SELECT l.loan_id,c.customer_name,l.loan_amount,l.overdue_installments
FROM loans l
INNER JOIN customers c ON l.customer_id=c.customer_id
WHERE l.overdue_installments>3;
SELECT c.customer_id,c.customer_name,COUNT(DISTINCT l.branch_id) AS TotalBranches
FROM customers c
INNER JOIN loans l ON c.customer_id=l.customer_id
GROUP BY c.customer_id,c.customer_name
HAVING COUNT(DISTINCT l.branch_id)>1;
SELECT DISTINCT g.guarantor_customer_id,c.customer_name,l.loan_id
FROM loan_guarantors g
INNER JOIN customers c ON g.guarantor_customer_id=c.customer_id
INNER JOIN loans l ON c.customer_id=l.customer_id;
SELECT b.branch_id,b.branch_name,b.city
FROM branches b
LEFT JOIN loans l ON b.branch_id=l.branch_id
WHERE l.loan_id IS NULL;
SELECT l.loan_id,c.customer_name,b.branch_name,l.loan_amount,l.interest_rate,l.status
FROM loans l
INNER JOIN customers c ON l.customer_id=c.customer_id
INNER JOIN branches b ON l.branch_id=b.branch_id;
SELECT c.customer_id,c.customer_name,l.loan_id,l.loan_amount,l.status
FROM customers c
LEFT JOIN loans l ON c.customer_id=l.customer_id;
SELECT b.branch_id,b.branch_name,COUNT(l.loan_id) AS TotalLoans,
COALESCE(SUM(l.loan_amount),0) AS TotalLoanAmount
FROM branches b
LEFT JOIN loans l ON b.branch_id=l.branch_id
GROUP BY b.branch_id,b.branch_name;
SELECT l.loan_id,c.customer_name,r.repayment_id,r.repayment_date,r.amount
FROM loans l
INNER JOIN customers c ON l.customer_id=c.customer_id
INNER JOIN repayments r ON l.loan_id=r.loan_id;
SELECT l.loan_id,c.customer_name AS BorrowerName,gc.customer_name AS GuarantorName
FROM loans l
INNER JOIN customers c ON l.customer_id=c.customer_id
INNER JOIN loan_guarantors g ON l.loan_id=g.loan_id
INNER JOIN customers gc ON g.guarantor_customer_id=gc.customer_id;
SELECT b.branch_id,b.branch_name,COUNT(l.loan_id) AS TotalLoans,
AVG(l.interest_rate) AS AverageInterestRate
FROM branches b
LEFT JOIN loans l ON b.branch_id=l.branch_id
GROUP BY b.branch_id,b.branch_name;


-- Set 2, Task 2
SELECT c.customer_id,c.customer_name,l.branch_id,SUM(l.loan_amount) AS TotalLoanExposure
FROM customers c
INNER JOIN loans l ON c.customer_id=l.customer_id
GROUP BY c.customer_id,c.customer_name,l.branch_id
HAVING SUM(l.loan_amount) > (
SELECT AVG(BranchTotal)
FROM (
SELECT SUM(loan_amount) AS BranchTotal
FROM loans
GROUP BY branch_id
) AS BranchAverage
);
SELECT c.customer_id,c.customer_name,l.branch_id,SUM(l.loan_amount) AS TotalLoanExposure
FROM customers c
INNER JOIN loans l ON c.customer_id=l.customer_id
GROUP BY c.customer_id,c.customer_name,l.branch_id
HAVING SUM(l.loan_amount) > (
SELECT AVG(l2.loan_amount)
FROM loans l2
WHERE l2.branch_id=l.branch_id
);


-- Set 2, Task 3
SELECT c.customer_id,c.customer_name
FROM customers c
WHERE EXISTS (
SELECT 1
FROM loans l
WHERE l.customer_id=c.customer_id
)
AND NOT EXISTS (
SELECT 1
FROM loans l
INNER JOIN repayments r ON l.loan_id=r.loan_id
WHERE l.customer_id=c.customer_id
AND r.repayment_date>=CURDATE()-INTERVAL 60 DAY
);


-- Set 2, Task 4
SELECT b.branch_id,b.branch_name,
MAX(l.loan_amount) AS HighestLoan
FROM branches b
INNER JOIN loans l ON b.branch_id=l.branch_id
GROUP BY b.branch_id,b.branch_name
HAVING MAX(l.loan_amount) > (
SELECT AVG(BranchMaximum)
FROM (
SELECT MAX(loan_amount) AS BranchMaximum
FROM loans
GROUP BY branch_id
) AS BranchMaximums
);