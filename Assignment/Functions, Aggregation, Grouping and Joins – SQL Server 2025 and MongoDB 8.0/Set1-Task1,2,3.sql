-- Set 1, Task 1
CREATE database RetailSalesDB;
USE RetailSalesDB;
CREATE TABLE customers (
customer_id INT PRIMARY KEY,
customer_name VARCHAR(100) NOT NULL,
city VARCHAR(50) NOT NULL
);
CREATE TABLE products (
product_id INT PRIMARY KEY,
product_name VARCHAR(100) NOT NULL,
category VARCHAR(50) NOT NULL,
price DECIMAL(10,2) NOT NULL
);
CREATE TABLE orders (
order_id INT PRIMARY KEY,
customer_id INT NOT NULL,
order_date DATE NOT NULL,
FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
CREATE TABLE order_items (
item_id INT PRIMARY KEY,
order_id INT NOT NULL,
product_id INT NOT NULL,
quantity INT NOT NULL,
unit_price DECIMAL(10,2) NOT NULL,
FOREIGN KEY (order_id) REFERENCES orders(order_id),
FOREIGN KEY (product_id) REFERENCES products(product_id)
);
CREATE TABLE payments (
payment_id INT PRIMARY KEY,
order_id INT NOT NULL UNIQUE,
payment_date DATE NOT NULL,
payment_amount DECIMAL(10,2) NOT NULL,
payment_status VARCHAR(20) NOT NULL,
FOREIGN KEY (order_id) REFERENCES orders(order_id)
);
INSERT INTO customers VALUES
(1,'Aarav Sharma','Pune'),
(2,'Priya Patil','Mumbai'),
(3,'Rohan Desai','Kolhapur'),
(4,'Sneha Joshi','Sangli'),
(5,'Neha Kulkarni','Satara');
INSERT INTO products VALUES
(1,'Laptop','Electronics',50000),
(2,'Phone','Electronics',20000),
(3,'Mouse','Accessories',500),
(4,'Chair','Furniture',3000),
(5,'Desk','Furniture',7000);
INSERT INTO orders VALUES
(101,1,'2025-01-05'),
(102,1,'2025-01-15'),
(103,1,'2025-02-10'),
(104,1,'2025-02-10'),
(105,2,'2025-02-20'),
(106,2,'2025-03-05'),
(107,3,'2025-03-05'),
(108,4,'2025-03-15');
INSERT INTO order_items VALUES
(1,101,1,1,50000),
(2,101,3,2,500),
(3,102,2,1,20000),
(4,103,1,1,50000),
(5,104,4,2,3000),
(6,105,2,1,20000),
(7,105,3,1,500),
(8,106,4,1,3000),
(9,106,5,1,7000),
(10,107,1,1,50000),
(11,108,5,1,7000),
(12,108,3,1,500);
INSERT INTO payments VALUES
(1,101,'2025-01-05',51000,'Paid'),
(2,103,'2025-02-10',50000,'Paid'),
(3,105,'2025-02-20',20500,'Paid'),
(4,106,'2025-03-05',10000,'Paid'),
(5,108,'2025-03-15',7500,'Paid');
SHOW TABLES;
SELECT p.product_id,p.product_name,SUM(oi.quantity*oi.unit_price) AS TotalRevenue
FROM products p
JOIN order_items oi ON p.product_id=oi.product_id
GROUP BY p.product_id,p.product_name
ORDER BY TotalRevenue DESC
LIMIT 5;
SELECT MONTHNAME(o.order_date) AS SalesMonth,YEAR(o.order_date) AS SalesYear,SUM(oi.quantity*oi.unit_price) AS TotalSales
FROM orders o
JOIN order_items oi ON o.order_id=oi.order_id
GROUP BY YEAR(o.order_date),MONTH(o.order_date),MONTHNAME(o.order_date)
ORDER BY SalesYear,MONTH(o.order_date);
SELECT c.customer_id,c.customer_name,COUNT(o.order_id) AS TotalOrders
FROM customers c
JOIN orders o ON c.customer_id=o.customer_id
GROUP BY c.customer_id,c.customer_name
HAVING COUNT(o.order_id)>3;
SELECT c.city,ROUND(AVG(order_total),2) AS AverageBasketValue
FROM customers c
JOIN orders o ON c.customer_id=o.customer_id
JOIN (
SELECT order_id,SUM(quantity*unit_price) AS order_total
FROM order_items
GROUP BY order_id
) oi ON o.order_id=oi.order_id
GROUP BY c.city;
SELECT o.order_id,o.customer_id,o.order_date
FROM orders o
LEFT JOIN payments p ON o.order_id=p.order_id
WHERE p.order_id IS NULL;
SELECT c.customer_id,c.customer_name
FROM customers c
LEFT JOIN orders o ON c.customer_id=o.customer_id
WHERE o.order_id IS NULL;
SELECT p.category,SUM(oi.quantity*oi.unit_price) AS CategoryRevenue,ROUND(SUM(oi.quantity*oi.unit_price)*100/(SELECT SUM(quantity*unit_price) FROM order_items),2) AS RevenueSharePercent
FROM products p
JOIN order_items oi ON p.product_id=oi.product_id
GROUP BY p.category
ORDER BY CategoryRevenue DESC;
SELECT o.order_date,SUM(oi.quantity*oi.unit_price) AS DailySales
FROM orders o
JOIN order_items oi ON o.order_id=oi.order_id
GROUP BY o.order_date
ORDER BY DailySales DESC
LIMIT 1;

-- Set1, Task 2
USE RetailSalesDB;
SELECT c.customer_id, UPPER(c.customer_name) AS CustomerName,
CONCAT('Welcome ',c.customer_name,' from ',c.city) AS CustomerMessage,
DATEDIFF(CURDATE(),MAX(o.order_date)) AS DaysSinceLastOrder,
FORMAT(SUM(oi.quantity*oi.unit_price),2) AS TotalSpent,
ROUND(AVG(order_total),2) AS AverageOrderValue
FROM customers c
LEFT JOIN orders o ON c.customer_id=o.customer_id
LEFT JOIN order_items oi ON o.order_id=oi.order_id
LEFT JOIN (
SELECT order_id,SUM(quantity*unit_price) AS order_total
FROM order_items
GROUP BY order_id
) AS order_totals ON o.order_id=order_totals.order_id
GROUP BY c.customer_id,c.customer_name,c.city;

-- Set1, Task 3
USE RetailSalesDB;
SELECT COUNT(*) AS TotalOrders, COUNT(p.payment_id) AS PaidOrders,
AVG(p.payment_amount) AS AveragePaymentAmount
FROM orders o
LEFT JOIN payments p ON o.order_id=p.order_id;
