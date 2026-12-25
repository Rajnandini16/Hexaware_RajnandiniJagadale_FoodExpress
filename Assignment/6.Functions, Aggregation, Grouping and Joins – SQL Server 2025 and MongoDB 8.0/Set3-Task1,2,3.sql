CREATE DATABASE TelecomDB;
USE TelecomDB;
CREATE TABLE plans(
plan_id INT PRIMARY KEY,
plan_name VARCHAR(100) NOT NULL,
data_limit_gb DECIMAL(10,2) NOT NULL,
monthly_fee DECIMAL(10,2) NOT NULL
);
CREATE TABLE subscribers(
subscriber_id INT PRIMARY KEY,
subscriber_name VARCHAR(100) NOT NULL,
phone_number VARCHAR(15) UNIQUE,
circle VARCHAR(50) NOT NULL,
plan_id INT NOT NULL,
FOREIGN KEY(plan_id) REFERENCES plans(plan_id)
);
CREATE TABLE call_records(
record_id INT PRIMARY KEY,
subscriber_id INT NOT NULL,
usage_date DATE NOT NULL,
call_minutes DECIMAL(10,2) NOT NULL,
data_used_gb DECIMAL(10,2) NOT NULL,
FOREIGN KEY(subscriber_id) REFERENCES subscribers(subscriber_id)
);
CREATE TABLE invoices(
invoice_id INT PRIMARY KEY,
invoice_number VARCHAR(30) UNIQUE NOT NULL,
subscriber_id INT NOT NULL,
invoice_date DATE NOT NULL,
due_date DATE NOT NULL,
invoice_amount DECIMAL(10,2) NOT NULL,
payment_status VARCHAR(20) NOT NULL,
FOREIGN KEY(subscriber_id) REFERENCES subscribers(subscriber_id)
);
INSERT INTO plans VALUES
(1,'Basic Plan',5,499),
(2,'Standard Plan',10,699),
(3,'Premium Plan',20,999),
(4,'Unlimited Plan',50,1499);
INSERT INTO subscribers VALUES
(1,'Aarav Sharma','9876500001','Pune',1),
(2,'Priya Patil','9876500002','Mumbai',2),
(3,'Rohan Desai','9876500003','Kolhapur',3),
(4,'Sneha Joshi','9876500004','Pune',2),
(5,'Neha Kulkarni','9876500005','Mumbai',1),
(6,'Rahul More','9876500006','Kolhapur',4),
(7,'Ananya Shah','9876500007','Pune',3),
(8,'Karan Mehta','9876500008','Mumbai',2),
(9,'Pooja Patil','9876500009','Kolhapur',1),
(10,'Vivek Jadhav','9876500010','Pune',4),
(11,'Meera Kulkarni','9876500011','Mumbai',1),
(12,'Aditya Deshmukh','9876500012','Kolhapur',2);
INSERT INTO call_records VALUES
(1,1,'2026-11-02',120,3.5),
(2,1,'2026-11-10',90,2.5),
(3,2,'2026-11-03',180,6.0),
(4,2,'2026-11-12',100,5.5),
(5,3,'2026-11-05',240,12.0),
(6,3,'2026-11-15',150,11.0),
(7,4,'2026-11-06',90,4.0),
(8,4,'2026-11-16',110,3.0),
(9,5,'2026-11-07',60,2.0),
(10,5,'2026-11-17',75,1.5),
(11,6,'2026-11-08',300,25.0),
(12,6,'2026-11-18',200,20.0),
(13,7,'2026-11-09',210,8.0),
(14,7,'2026-11-19',130,7.0),
(15,8,'2026-11-10',100,5.0),
(16,8,'2026-11-20',80,4.0),
(17,9,'2026-11-11',70,3.0),
(18,9,'2026-11-21',50,2.5),
(19,10,'2026-11-12',250,30.0),
(20,10,'2026-11-22',180,25.0);
INSERT INTO invoices VALUES
(1,'INV1001',1,'2026-11-01','2026-11-15',499,'Paid'),
(2,'INV1002',2,'2026-11-01','2026-11-15',699,'Unpaid'),
(3,'INV1003',3,'2026-11-01','2026-11-15',999,'Paid'),
(4,'INV1004',4,'2026-11-01','2026-11-15',699,'Unpaid'),
(5,'INV1005',5,'2026-11-01','2026-11-15',499,'Paid'),
(6,'INV1006',6,'2026-11-01','2026-11-15',1499,'Paid'),
(7,'INV1007',7,'2026-11-01','2026-11-15',999,'Unpaid'),
(8,'INV1008',8,'2026-11-01','2026-11-15',699,'Paid'),
(9,'INV1009',9,'2026-11-01','2026-11-15',499,'Unpaid'),
(10,'INV1010',10,'2026-11-01','2026-11-15',1499,'Paid'),
(11,'INV1011',11,'2026-12-01','2026-12-15',499,'Unpaid'),
(12,'INV1012',12,'2026-12-01','2026-12-15',699,'Paid');

-- Set 3, Task 1
USE TelecomDB;
SELECT p.plan_id,p.plan_name,SUM(cr.call_minutes) AS TotalCallMinutes
FROM plans p
JOIN subscribers s ON p.plan_id=s.plan_id
JOIN call_records cr ON s.subscriber_id=cr.subscriber_id
GROUP BY p.plan_id,p.plan_name
ORDER BY TotalCallMinutes DESC;
SELECT s.subscriber_id,s.subscriber_name,p.plan_name,p.data_limit_gb,SUM(cr.data_used_gb) AS TotalDataUsed
FROM subscribers s
JOIN plans p ON s.plan_id=p.plan_id
JOIN call_records cr ON s.subscriber_id=cr.subscriber_id
GROUP BY s.subscriber_id,s.subscriber_name,p.plan_name,p.data_limit_gb
HAVING SUM(cr.data_used_gb)>p.data_limit_gb;
SELECT DATE_FORMAT(invoice_date,'%Y-%m') AS RevenueMonth,SUM(invoice_amount) AS TotalRevenue
FROM invoices
WHERE payment_status='Paid'
GROUP BY DATE_FORMAT(invoice_date,'%Y-%m')
ORDER BY RevenueMonth;
SELECT invoice_id,invoice_number,subscriber_id,due_date,invoice_amount,DATEDIFF(CURDATE(),due_date) AS OverdueDays
FROM invoices
WHERE payment_status='Unpaid'
AND DATEDIFF(CURDATE(),due_date)>15;
SELECT s.subscriber_id,s.subscriber_name,s.phone_number
FROM subscribers s
LEFT JOIN call_records cr ON s.subscriber_id=cr.subscriber_id
WHERE cr.record_id IS NULL;
SELECT s.circle,ROUND(SUM(i.invoice_amount)/COUNT(DISTINCT s.subscriber_id),2) AS ARPU
FROM subscribers s
JOIN invoices i ON s.subscriber_id=i.subscriber_id
WHERE i.payment_status='Paid'
GROUP BY s.circle;
SELECT p.plan_id,p.plan_name,COUNT(s.subscriber_id) AS SubscriberCount
FROM plans p
LEFT JOIN subscribers s ON p.plan_id=s.plan_id
GROUP BY p.plan_id,p.plan_name
ORDER BY SubscriberCount DESC;
SELECT s.subscriber_id,s.subscriber_name,SUM(cr.data_used_gb) AS TotalDataUsedGB
FROM subscribers s
JOIN call_records cr ON s.subscriber_id=cr.subscriber_id
GROUP BY s.subscriber_id,s.subscriber_name
ORDER BY TotalDataUsedGB DESC
LIMIT 10;

-- Set 3, Task 2
USE TelecomDB;
SELECT invoice_id, invoice_number,
CONCAT('TEL-',UPPER(LEFT(invoice_number,3)),'-',RIGHT(invoice_number,4)) AS FormattedInvoiceNumber,
UPPER(payment_status) AS PaymentStatus,
invoice_date,
due_date,
DATEDIFF(CURDATE(),due_date) AS DaysDifference,
CASE
WHEN payment_status='Paid' THEN 'Paid'
WHEN CURDATE()>due_date THEN CONCAT('Overdue by ',DATEDIFF(CURDATE(),due_date),' days')
WHEN CURDATE()=due_date THEN 'Due Today'
ELSE CONCAT('Due in ',DATEDIFF(due_date,CURDATE()),' days')
END AS DueDateStatus
FROM invoices;

-- Set 3, Task 3
USE TelecomDB;
SELECT s.subscriber_id, s.subscriber_name,
COUNT(cr.record_id) AS TotalUsageRecords,
SUM(cr.data_used_gb) AS TotalDataUsed,
AVG(cr.data_used_gb) AS AverageDataUsed
FROM subscribers s
LEFT JOIN call_records cr ON s.subscriber_id=cr.subscriber_id
GROUP BY s.subscriber_id,s.subscriber_name
ORDER BY s.subscriber_id;