CREATE DATABASE RetailReturnsDB;
USE RetailReturnsDB;
CREATE TABLE stores (
    store_id INT PRIMARY KEY,
    store_name VARCHAR(100) NOT NULL,
    city VARCHAR(50),
    region VARCHAR(50)
);
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    city VARCHAR(50),
    email VARCHAR(100)
);
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10,2)
);
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    manager_id INT NULL,
    store_id INT,
    FOREIGN KEY (manager_id) REFERENCES employees(employee_id),
    FOREIGN KEY (store_id) REFERENCES stores(store_id)
);
CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    customer_id INT,
    store_id INT,
    sale_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (store_id) REFERENCES stores(store_id)
);
CREATE TABLE sale_items (
    sale_item_id INT PRIMARY KEY,
    sale_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10,2),
    FOREIGN KEY (sale_id) REFERENCES sales(sale_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
CREATE TABLE product_returns (
    return_id INT PRIMARY KEY,
    sale_item_id INT,
    customer_id INT,
    store_id INT,
    employee_id INT,
    return_date DATE,
    return_quantity INT,
    return_reason VARCHAR(200),
    FOREIGN KEY (sale_item_id) REFERENCES sale_items(sale_item_id),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (store_id) REFERENCES stores(store_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);
CREATE TABLE refunds (
    refund_id INT PRIMARY KEY,
    return_id INT,
    customer_id INT NULL,
    refund_date DATE,
    refund_amount DECIMAL(10,2),
    refund_status VARCHAR(30),
    FOREIGN KEY (return_id) REFERENCES product_returns(return_id),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
CREATE TABLE return_feedback (
    feedback_id INT PRIMARY KEY,
    return_id INT,
    customer_id INT,
    rating INT,
    feedback_text VARCHAR(300),
    feedback_date DATE,
    FOREIGN KEY (return_id) REFERENCES product_returns(return_id),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
INSERT INTO stores VALUES
(1,'Pune Central','Pune','West'),
(2,'Mumbai Mall','Mumbai','West'),
(3,'Kolhapur Market','Kolhapur','West'),
(4,'Nashik City','Nashik','North'),
(5,'Nagpur Square','Nagpur','Central');
INSERT INTO customers VALUES
(1,'Aarav Sharma','Pune','aarav@email.com'),
(2,'Priya Patil','Mumbai','priya@email.com'),
(3,'Rohan Desai','Kolhapur','rohan@email.com'),
(4,'Sneha Joshi','Sangli','sneha@email.com'),
(5,'Neha Kulkarni','Satara','neha@email.com'),
(6,'Karan Shah','Pune','karan@email.com'),
(7,'Meera More','Nashik','meera@email.com'),
(8,'Vivek Patil','Mumbai','vivek@email.com');
INSERT INTO products VALUES
(1,'Laptop','Electronics',60000),
(2,'Smartphone','Electronics',25000),
(3,'Headphones','Accessories',3000),
(4,'Office Chair','Furniture',8000),
(5,'Keyboard','Accessories',1500),
(6,'Monitor','Electronics',12000);
INSERT INTO employees VALUES
(1,'Anita Deshmukh',NULL,1),
(2,'Rahul Patil',1,1),
(3,'Snehal More',1,2),
(4,'Amit Shah',NULL,2),
(5,'Pooja Kulkarni',4,3),
(6,'Vikas Joshi',4,3),
(7,'Neha Pawar',NULL,4),
(8,'Sameer Khan',7,5);
INSERT INTO sales VALUES
(101,1,1,'2026-01-05'),
(102,2,2,'2026-01-10'),
(103,3,3,'2026-01-15'),
(104,4,3,'2026-02-01'),
(105,5,4,'2026-02-05'),
(106,6,1,'2026-02-10'),
(107,7,4,'2026-02-15'),
(108,8,2,'2026-03-01'),
(109,1,2,'2026-03-05'),
(110,2,3,'2026-03-10'),
(111,3,1,'2026-03-15'),
(112,5,5,'2026-03-20');
INSERT INTO sale_items VALUES
(1,101,1,5,60000),
(2,101,3,10,3000),
(3,102,2,10,25000),
(4,102,5,20,1500),
(5,103,4,8,8000),
(6,103,3,10,3000),
(7,104,1,4,60000),
(8,105,2,5,25000),
(9,105,6,10,12000),
(10,106,3,15,3000),
(11,107,4,6,8000),
(12,108,2,8,25000),
(13,109,1,3,60000),
(14,110,5,20,1500),
(15,111,6,5,12000),
(16,112,3,10,3000);
INSERT INTO product_returns VALUES
(201,1,1,1,2,'2026-04-01',2,'Damaged product'),
(202,3,2,2,3,'2026-04-05',2,'Wrong product'),
(203,5,3,3,5,'2026-04-10',1,'Quality issue'),
(204,7,4,3,6,'2026-04-15',1,'Damaged product'),
(205,8,5,4,7,'2026-04-20',2,'Changed mind'),
(206,10,6,1,2,'2026-04-25',3,'Not working'),
(207,11,7,4,7,'2026-05-01',1,'Wrong size'),
(208,12,8,2,3,'2026-05-05',2,'Damaged product'),
(209,13,1,2,3,'2026-05-10',1,'Quality issue'),
(210,14,2,3,5,'2026-05-15',5,'Incorrect item'),
(211,15,3,1,2,'2026-05-20',1,'Not working');
INSERT INTO refunds VALUES
(301,201,1,'2026-04-03',120000,'Completed'),
(302,202,2,'2026-04-07',50000,'Completed'),
(303,203,3,'2026-04-12',8000,'Completed'),
(304,205,5,'2026-04-22',50000,'Completed'),
(305,206,6,'2026-04-27',9000,'Completed'),
(306,208,8,'2026-05-07',50000,'Completed'),
(307,210,2,'2026-05-17',7500,'Pending'),
(308,211,3,'2026-05-22',12000,'Completed'),
(309,204,NULL,'2026-04-17',60000,'Pending');
INSERT INTO return_feedback VALUES
(401,201,1,2,'Product arrived damaged','2026-04-04'),
(402,202,2,3,'Received a different model','2026-04-08'),
(403,203,3,2,'Product quality was poor','2026-04-13'),
(404,204,4,1,'Very poor product condition','2026-04-18'),
(405,205,5,4,'Return process was simple','2026-04-23'),
(406,206,6,2,'Product stopped working','2026-04-28'),
(407,207,7,3,'Size was incorrect','2026-05-02'),
(408,208,8,4,'Refund process was acceptable','2026-05-08'),
(409,209,1,2,'Expected better quality','2026-05-11'),
(410,210,2,3,'Wrong item delivered','2026-05-18');


-- Set 3, Task 1
SELECT p.product_id,p.product_name,SUM(si.quantity) AS TotalSold,COALESCE(SUM(pr.return_quantity),0) AS TotalReturned,ROUND(COALESCE(SUM(pr.return_quantity),0)*100.0/SUM(si.quantity),2) AS ReturnRate
FROM products p
INNER JOIN sale_items si ON p.product_id=si.product_id
LEFT JOIN product_returns pr ON si.sale_item_id=pr.sale_item_id
GROUP BY p.product_id,p.product_name
HAVING ReturnRate>10;
SELECT DISTINCT c.customer_id,c.customer_name,pr.return_id,pr.return_date
FROM customers c
INNER JOIN product_returns pr ON c.customer_id=pr.customer_id
LEFT JOIN refunds rf ON pr.return_id=rf.return_id
WHERE rf.refund_id IS NULL;
SELECT s.store_id,s.store_name,s.region,COALESCE(SUM(rf.refund_amount),0) AS TotalRefundValue
FROM stores s
LEFT JOIN product_returns pr ON s.store_id=pr.store_id
LEFT JOIN refunds rf ON pr.return_id=rf.return_id
GROUP BY s.store_id,s.store_name,s.region
ORDER BY TotalRefundValue DESC;
SELECT e.employee_id,e.employee_name,m.employee_name AS ManagerName,s.store_name
FROM employees e
LEFT JOIN employees m ON e.manager_id=m.employee_id
LEFT JOIN stores s ON e.store_id=s.store_id;
SELECT pr.return_id,c.customer_name,p.product_name,s.store_name,pr.return_quantity,pr.return_reason
FROM product_returns pr
INNER JOIN customers c ON pr.customer_id=c.customer_id
INNER JOIN sale_items si ON pr.sale_item_id=si.sale_item_id
INNER JOIN products p ON si.product_id=p.product_id
INNER JOIN stores s ON pr.store_id=s.store_id;
SELECT p.product_id,p.product_name,COALESCE(SUM(pr.return_quantity),0) AS TotalReturned
FROM products p
LEFT JOIN sale_items si ON p.product_id=si.product_id
LEFT JOIN product_returns pr ON si.sale_item_id=pr.sale_item_id
GROUP BY p.product_id,p.product_name
ORDER BY TotalReturned DESC;
SELECT c.customer_id,c.customer_name,COUNT(pr.return_id) AS TotalReturns
FROM customers c
LEFT JOIN product_returns pr ON c.customer_id=pr.customer_id
GROUP BY c.customer_id,c.customer_name
ORDER BY TotalReturns DESC;
SELECT s.store_id,s.store_name,COUNT(DISTINCT pr.return_id) AS TotalReturns,COALESCE(SUM(CASE WHEN rf.refund_status='Completed' THEN rf.refund_amount ELSE 0 END),0) AS CompletedRefundAmount
FROM stores s
LEFT JOIN product_returns pr ON s.store_id=pr.store_id
LEFT JOIN refunds rf ON pr.return_id=rf.return_id
GROUP BY s.store_id,s.store_name;
SELECT f.feedback_id,c.customer_name,p.product_name,f.rating,f.feedback_text,pr.return_date
FROM return_feedback f
INNER JOIN customers c ON f.customer_id=c.customer_id
INNER JOIN product_returns pr ON f.return_id=pr.return_id
INNER JOIN sale_items si ON pr.sale_item_id=si.sale_item_id
INNER JOIN products p ON si.product_id=p.product_id;
SELECT e.employee_id,e.employee_name,s.store_name,COUNT(pr.return_id) AS ReturnsProcessed
FROM employees e
INNER JOIN product_returns pr ON e.employee_id=pr.employee_id
INNER JOIN stores s ON e.store_id=s.store_id
GROUP BY e.employee_id,e.employee_name,s.store_name
ORDER BY ReturnsProcessed DESC;


-- Set 3 , Task 2
SELECT customer_id,customer_name
FROM customers
WHERE customer_id IN (
SELECT customer_id
FROM product_returns
);
SELECT customer_id,customer_name
FROM customers
WHERE customer_id NOT IN (
SELECT customer_id
FROM refunds
);
SELECT customer_id,customer_name
FROM customers
WHERE customer_id NOT IN (
SELECT customer_id
FROM refunds
WHERE customer_id IS NOT NULL
);
SELECT c.customer_id,c.customer_name
FROM customers c
WHERE NOT EXISTS (
SELECT 1
FROM refunds rf
WHERE rf.customer_id=c.customer_id
);

-- Set 3, Task 3
SELECT s.store_id,s.store_name,s.region,SUM(rf.refund_amount) AS TotalRefund
FROM stores s
INNER JOIN refunds rf ON s.store_id=(
SELECT pr.store_id
FROM product_returns pr
WHERE pr.return_id=rf.return_id
)
GROUP BY s.store_id,s.store_name,s.region
HAVING SUM(rf.refund_amount)>ANY(
SELECT SUM(rf2.refund_amount)
FROM stores s2
INNER JOIN product_returns pr2 ON s2.store_id=pr2.store_id
INNER JOIN refunds rf2 ON pr2.return_id=rf2.return_id
WHERE s2.region=s.region
AND s2.store_id<>s.store_id
GROUP BY s2.store_id
);
SELECT s.store_id,s.store_name,s.region,SUM(rf.refund_amount) AS TotalRefund
FROM stores s
INNER JOIN product_returns pr ON s.store_id=pr.store_id
INNER JOIN refunds rf ON pr.return_id=rf.return_id
GROUP BY s.store_id,s.store_name,s.region
HAVING SUM(rf.refund_amount)>ALL(
SELECT SUM(rf2.refund_amount)
FROM stores s2
INNER JOIN product_returns pr2 ON s2.store_id=pr2.store_id
INNER JOIN refunds rf2 ON pr2.return_id=rf2.return_id
WHERE s2.region=s.region
AND s2.store_id<>s.store_id
GROUP BY s2.store_id
);


-- Set 3, Task 4
SELECT p.product_id,p.product_name,
(SELECT SUM(pr.return_quantity)
FROM product_returns pr
INNER JOIN sale_items si ON pr.sale_item_id=si.sale_item_id
WHERE si.product_id=p.product_id) AS TotalReturnedQuantity
FROM products p
WHERE (SELECT SUM(pr.return_quantity)
FROM product_returns pr
INNER JOIN sale_items si ON pr.sale_item_id=si.sale_item_id
WHERE si.product_id=p.product_id)>(
SELECT AVG(ProductReturnQuantity)
FROM (
SELECT SUM(pr2.return_quantity) AS ProductReturnQuantity
FROM product_returns pr2
INNER JOIN sale_items si2 ON pr2.sale_item_id=si2.sale_item_id
GROUP BY si2.product_id
) AS ProductReturns
);
SELECT s.store_id,s.store_name,
(SELECT SUM(rf.refund_amount)
FROM product_returns pr
INNER JOIN refunds rf ON pr.return_id=rf.return_id
WHERE pr.store_id=s.store_id) AS TotalRefundAmount
FROM stores s
WHERE (SELECT SUM(rf.refund_amount)
FROM product_returns pr
INNER JOIN refunds rf ON pr.return_id=rf.return_id
WHERE pr.store_id=s.store_id)>(
SELECT AVG(StoreRefundAmount)
FROM (
SELECT SUM(rf2.refund_amount) AS StoreRefundAmount
FROM product_returns pr2
INNER JOIN refunds rf2 ON pr2.return_id=rf2.return_id
GROUP BY pr2.store_id
) AS StoreRefunds
);