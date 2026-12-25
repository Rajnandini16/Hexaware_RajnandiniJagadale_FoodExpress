CREATE DATABASE InsuranceDB;
USE InsuranceDB;
CREATE TABLE customers (
customer_id INT PRIMARY KEY,
customer_name VARCHAR(100) NOT NULL,
date_of_birth DATE NOT NULL,
city VARCHAR(50)
);
CREATE TABLE products (
product_id INT PRIMARY KEY,
product_name VARCHAR(100) NOT NULL
);
CREATE TABLE agents (
agent_id INT PRIMARY KEY,
agent_name VARCHAR(100) NOT NULL
);
CREATE TABLE policies (
policy_id INT PRIMARY KEY,
policy_number VARCHAR(30) UNIQUE NOT NULL,
customer_id INT NOT NULL,
product_id INT NOT NULL,
agent_id INT NOT NULL,
start_date DATE NOT NULL,
end_date DATE NOT NULL,
status VARCHAR(20) NOT NULL,
annual_premium DECIMAL(12,2) NOT NULL,
FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
FOREIGN KEY (product_id) REFERENCES products(product_id),
FOREIGN KEY (agent_id) REFERENCES agents(agent_id)
);
CREATE TABLE premiums (
premium_id INT PRIMARY KEY,
policy_id INT NOT NULL,
payment_date DATE NOT NULL,
premium_amount DECIMAL(12,2) NOT NULL,
payment_status VARCHAR(20) NOT NULL,
FOREIGN KEY (policy_id) REFERENCES policies(policy_id)
);
CREATE TABLE claims (
claim_id INT PRIMARY KEY,
policy_id INT NOT NULL,
claim_date DATE NOT NULL,
claim_amount DECIMAL(12,2) NOT NULL,
claim_status VARCHAR(30) NOT NULL,
FOREIGN KEY (policy_id) REFERENCES policies(policy_id)
);
INSERT INTO customers VALUES
(1,'Aarav Sharma','1995-05-10','Pune'),
(2,'Priya Patil','1988-08-15','Mumbai'),
(3,'Rohan Desai','2000-03-20','Kolhapur'),
(4,'Sneha Joshi','1975-11-25','Sangli'),
(5,'Neha Kulkarni','1992-07-12','Satara'),
(6,'Rahul More','1965-02-18','Pune');
INSERT INTO products VALUES
(1,'Life Insurance'),
(2,'Health Insurance'),
(3,'Vehicle Insurance');
INSERT INTO agents VALUES
(1,'Amit Shah'),
(2,'Pooja Mehta'),
(3,'Karan Patil'),
(4,'Neha Desai');
INSERT INTO policies VALUES
(101,'POL1001',1,1,1,'2025-01-10','2027-01-05','Active',20000),
(102,'POL1002',1,2,2,'2025-03-15','2026-12-25','Active',15000),
(103,'POL1003',2,2,1,'2025-05-20','2027-05-20','Active',18000),
(104,'POL1004',2,3,3,'2024-06-10','2026-11-10','Expired',12000),
(105,'POL1005',3,1,2,'2026-01-05','2027-01-15','Active',25000),
(106,'POL1006',4,3,3,'2025-08-12','2027-08-12','Active',10000),
(107,'POL1007',5,2,4,'2026-02-01','2027-02-01','Active',16000),
(108,'POL1008',6,1,1,'2024-12-01','2026-12-30','Active',22000),
(109,'POL1009',3,3,4,'2025-09-10','2026-10-10','Expired',9000),
(110,'POL1010',5,1,2,'2026-04-15','2027-04-15','Active',21000);
INSERT INTO premiums VALUES
(1,101,'2025-01-10',20000,'Paid'),
(2,102,'2025-03-15',15000,'Paid'),
(3,103,'2025-05-20',18000,'Paid'),
(4,104,'2024-06-10',12000,'Paid'),
(5,105,'2026-01-05',25000,'Paid'),
(6,106,'2025-08-12',10000,'Paid'),
(7,107,'2026-02-01',16000,'Paid'),
(8,108,'2024-12-01',22000,'Paid'),
(9,109,'2025-09-10',9000,'Paid'),
(10,110,'2026-04-15',21000,'Paid');
INSERT INTO claims VALUES
(1,101,'2025-06-10',5000,'Approved'),
(2,102,'2025-07-15',3000,'Settled'),
(3,103,'2025-09-20',8000,'Pending'),
(4,105,'2026-03-05',10000,'Settled'),
(5,106,'2026-01-12',4000,'Rejected'),
(6,108,'2025-05-15',6000,'Approved');
SHOW TABLES;

-- Set 2, Task 1
USE InsuranceDB;
SELECT policy_id,policy_number,customer_id,end_date,status
FROM policies
WHERE status='Active'
AND end_date BETWEEN CURDATE() AND DATE_ADD(CURDATE(),INTERVAL 30 DAY);
SELECT pr.product_name,SUM(pm.premium_amount) AS TotalPremiumCollected
FROM products pr
JOIN policies p ON pr.product_id=p.product_id
JOIN premiums pm ON p.policy_id=pm.policy_id
WHERE pm.payment_status='Paid'
GROUP BY pr.product_id,pr.product_name
ORDER BY TotalPremiumCollected DESC;
SELECT c.customer_id,c.customer_name,COUNT(p.policy_id) AS ActivePolicies
FROM customers c
JOIN policies p ON c.customer_id=p.customer_id
WHERE p.status='Active'
GROUP BY c.customer_id,c.customer_name
HAVING COUNT(p.policy_id)>1;
SELECT pr.product_name,SUM(cl.claim_amount) AS TotalClaims,SUM(pm.premium_amount) AS TotalPremium,ROUND(SUM(cl.claim_amount)*100/SUM(pm.premium_amount),2) AS ClaimRatioPercent
FROM products pr
JOIN policies p ON pr.product_id=p.product_id
JOIN premiums pm ON p.policy_id=pm.policy_id AND pm.payment_status='Paid'
JOIN claims cl ON p.policy_id=cl.policy_id
GROUP BY pr.product_id,pr.product_name;
SELECT p.policy_id,p.policy_number,p.customer_id,p.status
FROM policies p
LEFT JOIN claims cl ON p.policy_id=cl.policy_id
WHERE cl.claim_id IS NULL;
SELECT CASE
WHEN TIMESTAMPDIFF(YEAR,c.date_of_birth,CURDATE())<30 THEN 'Below 30'
WHEN TIMESTAMPDIFF(YEAR,c.date_of_birth,CURDATE()) BETWEEN 30 AND 39 THEN '30-39'
WHEN TIMESTAMPDIFF(YEAR,c.date_of_birth,CURDATE()) BETWEEN 40 AND 49 THEN '40-49'
WHEN TIMESTAMPDIFF(YEAR,c.date_of_birth,CURDATE()) BETWEEN 50 AND 59 THEN '50-59'
ELSE '60 and above'
END AS AgeBand,ROUND(AVG(p.annual_premium),2) AS AveragePremium
FROM customers c
JOIN policies p ON c.customer_id=p.customer_id
GROUP BY AgeBand;
SELECT DATE_FORMAT(start_date,'%Y-%m') AS PolicyMonth,COUNT(*) AS NewPolicies
FROM policies
GROUP BY DATE_FORMAT(start_date,'%Y-%m')
ORDER BY PolicyMonth;
SELECT a.agent_id,a.agent_name,SUM(pm.premium_amount) AS TotalPremium
FROM agents a
JOIN policies p ON a.agent_id=p.agent_id
JOIN premiums pm ON p.policy_id=pm.policy_id
WHERE pm.payment_status='Paid'
GROUP BY a.agent_id,a.agent_name
ORDER BY TotalPremium DESC
LIMIT 5;

-- Set 2, Task 2
USE InsuranceDB;
SELECT policy_id,
CONCAT(LEFT(policy_number,3),REPEAT('*',CHAR_LENGTH(policy_number)-5),RIGHT(policy_number,2)) AS MaskedPolicyNumber,
start_date,
DATEDIFF(CURDATE(),start_date) AS PolicyAgeDays,
CASE
WHEN DATEDIFF(CURDATE(),start_date)<365 THEN 'Less than 1 year'
WHEN DATEDIFF(CURDATE(),start_date) BETWEEN 365 AND 1094 THEN '1-2 years'
WHEN DATEDIFF(CURDATE(),start_date) BETWEEN 1095 AND 1824 THEN '3-4 years'
ELSE '5 years or more'
END AS PolicyAgeBand,
DATE_ADD(start_date,INTERVAL 1 YEAR) AS FirstAnniversary
FROM policies;

-- Set 2, Task 3
USE InsuranceDB;
SELECT customer_id,COUNT(policy_id) AS TotalPolicies
FROM policies
WHERE status='Active'
GROUP BY customer_id
HAVING COUNT(policy_id)>1;
