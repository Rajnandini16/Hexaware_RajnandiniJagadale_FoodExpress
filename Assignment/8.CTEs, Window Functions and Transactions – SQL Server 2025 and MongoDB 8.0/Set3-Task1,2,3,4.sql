CREATE DATABASE RetailInventoryDB;
USE RetailInventoryDB;
CREATE TABLE categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL
);
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category_id INT NOT NULL,
    stock_quantity INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100)
);
CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    order_date DATETIME NOT NULL,
    total_amount DECIMAL(10,2),
    order_status VARCHAR(30),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
CREATE TABLE order_lines (
    order_line_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
INSERT INTO categories VALUES
(1,'Electronics'),
(2,'Clothing'),
(3,'Home Appliances');
INSERT INTO products VALUES
(101,'Laptop',1,20,55000),
(102,'Smartphone',1,35,25000),
(103,'Headphones',1,50,2000),
(104,'T-Shirt',2,100,500),
(105,'Jeans',2,60,1200),
(106,'Jacket',2,25,2500),
(107,'Mixer Grinder',3,30,3500),
(108,'Electric Kettle',3,45,1500),
(109,'Microwave Oven',3,15,9000);
INSERT INTO customers VALUES
(1,'Aarav Sharma','aarav@gmail.com'),
(2,'Priya Patil','priya@gmail.com'),
(3,'Rohan Desai','rohan@gmail.com'),
(4,'Sneha Joshi','sneha@gmail.com'),
(5,'Neha Kulkarni','neha@gmail.com');
INSERT INTO orders(customer_id,order_date,total_amount,order_status) VALUES
(1,'2026-09-05 10:00:00',57000,'Completed'),
(2,'2026-09-15 11:00:00',25000,'Completed'),
(3,'2026-10-08 12:00:00',30000,'Completed'),
(4,'2026-10-20 13:00:00',5000,'Completed'),
(5,'2026-11-03 14:00:00',60000,'Completed'),
(1,'2026-11-18 15:00:00',12000,'Completed'),
(2,'2026-12-02 10:00:00',10000,'Completed'),
(3,'2026-12-10 11:00:00',7500,'Completed');
INSERT INTO order_lines(order_id,product_id,quantity,unit_price) VALUES
(1,101,1,55000),
(1,103,1,2000),
(2,102,1,25000),
(3,102,1,25000),
(3,103,2,2000),
(4,104,10,500),
(5,101,1,55000),
(5,106,2,2500),
(6,105,10,1200),
(7,107,2,3500),
(7,108,2,1500),
(8,109,1,9000);


-- --------------------------------------------------------Set 3, Task 1
DELIMITER //
DROP PROCEDURE IF EXISTS ReserveStock//
CREATE PROCEDURE ReserveStock(
IN p_CustomerID INT,
IN p_ProductID INT,
IN p_Quantity INT
)
BEGIN
DECLARE v_Stock INT;
DECLARE v_Price DECIMAL(10,2);
DECLARE v_OrderID INT;
DECLARE EXIT HANDLER FOR SQLEXCEPTION
BEGIN
ROLLBACK;
RESIGNAL;
END;
START TRANSACTION;
SELECT stock_quantity,price
INTO v_Stock,v_Price
FROM products
WHERE product_id=p_ProductID
FOR UPDATE;
IF v_Stock IS NULL THEN
SIGNAL SQLSTATE '45000'
SET MESSAGE_TEXT='Product does not exist';
END IF;
IF v_Stock<p_Quantity OR p_Quantity<=0 THEN
SIGNAL SQLSTATE '45000'
SET MESSAGE_TEXT='Insufficient stock or invalid quantity';
END IF;
UPDATE products
SET stock_quantity=stock_quantity-p_Quantity
WHERE product_id=p_ProductID;
INSERT INTO orders(customer_id,order_date,total_amount,order_status)
VALUES(p_CustomerID,NOW(),v_Price*p_Quantity,'Reserved');
SET v_OrderID=LAST_INSERT_ID();
INSERT INTO order_lines(order_id,product_id,quantity,unit_price)
VALUES(v_OrderID,p_ProductID,p_Quantity,v_Price);
COMMIT;
END//
DELIMITER ;
CALL ReserveStock(1,101,2);
SELECT * FROM products WHERE product_id=101;
SELECT * FROM orders;
SELECT * FROM order_lines;
CALL ReserveStock(1,101,1000);
SELECT * FROM products WHERE product_id=101;
SELECT * FROM orders;
SELECT * FROM order_lines;


-- --------------------------------------------------------Set 3, Task 2
SELECT p.product_id,p.product_name,c.category_name,p.stock_quantity
FROM products p
INNER JOIN categories c ON p.category_id=c.category_id
WHERE p.stock_quantity<(
SELECT AVG(p2.stock_quantity)
FROM products p2
WHERE p2.category_id=p.category_id
)
ORDER BY c.category_name,p.stock_quantity;


-- --------------------------------------------------------Set 3, Task 3
WITH ProductSales AS (
SELECT p.product_id,p.product_name,c.category_id,c.category_name,SUM(ol.quantity) AS TotalSales
FROM products p
INNER JOIN categories c ON p.category_id=c.category_id
INNER JOIN order_lines ol ON p.product_id=ol.product_id
INNER JOIN orders o ON ol.order_id=o.order_id
WHERE o.order_status='Completed'
GROUP BY p.product_id,p.product_name,c.category_id,c.category_name
),
RankedProducts AS (
SELECT *,ROW_NUMBER() OVER(PARTITION BY category_id ORDER BY TotalSales DESC) AS SalesRank
FROM ProductSales
)
SELECT category_id,category_name,product_id,product_name,TotalSales,SalesRank
FROM RankedProducts
WHERE SalesRank<=3
ORDER BY category_id,SalesRank;


-- --------------------------------------------------------Set 3, Task 4
WITH MonthlySales AS (
SELECT ol.product_id,p.product_name,DATE_FORMAT(o.order_date,'%Y-%m') AS SalesMonth,SUM(ol.quantity*ol.unit_price) AS MonthlyRevenue
FROM order_lines ol
INNER JOIN products p ON ol.product_id=p.product_id
INNER JOIN orders o ON ol.order_id=o.order_id
WHERE o.order_status='Completed'
GROUP BY ol.product_id,p.product_name,DATE_FORMAT(o.order_date,'%Y-%m')
)
SELECT product_id,product_name,SalesMonth,MonthlyRevenue,
LAG(MonthlyRevenue) OVER(PARTITION BY product_id ORDER BY SalesMonth) AS PreviousMonthSales,
MonthlyRevenue-LAG(MonthlyRevenue) OVER(PARTITION BY product_id ORDER BY SalesMonth) AS ChangeFromPreviousMonth,
LEAD(MonthlyRevenue) OVER(PARTITION BY product_id ORDER BY SalesMonth) AS NextMonthSales
FROM MonthlySales
ORDER BY product_id,SalesMonth;