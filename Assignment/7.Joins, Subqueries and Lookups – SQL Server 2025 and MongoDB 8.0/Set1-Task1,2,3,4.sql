CREATE DATABASE LogisticsDB;
USE LogisticsDB;
CREATE TABLE hubs(
hub_id INT PRIMARY KEY,
hub_name VARCHAR(100) NOT NULL,
city VARCHAR(50) NOT NULL
);
CREATE TABLE carriers(
carrier_id INT PRIMARY KEY,
carrier_name VARCHAR(100) NOT NULL
);
CREATE TABLE customers(
customer_id INT PRIMARY KEY,
customer_name VARCHAR(100) NOT NULL,
city VARCHAR(50) NOT NULL
);
CREATE TABLE employees(
employee_id INT PRIMARY KEY,
employee_name VARCHAR(100) NOT NULL,
supervisor_id INT,
FOREIGN KEY(supervisor_id) REFERENCES employees(employee_id)
);
CREATE TABLE shipments(
shipment_id INT PRIMARY KEY,
customer_id INT NOT NULL,
carrier_id INT NOT NULL,
origin_hub_id INT NOT NULL,
destination_hub_id INT NOT NULL,
employee_id INT NOT NULL,
ship_date DATE NOT NULL,
expected_delivery DATE NOT NULL,
actual_delivery DATE,
shipping_cost DECIMAL(10,2) NOT NULL,
status VARCHAR(30) NOT NULL,
FOREIGN KEY(customer_id) REFERENCES customers(customer_id),
FOREIGN KEY(carrier_id) REFERENCES carriers(carrier_id),
FOREIGN KEY(origin_hub_id) REFERENCES hubs(hub_id),
FOREIGN KEY(destination_hub_id) REFERENCES hubs(hub_id),
FOREIGN KEY(employee_id) REFERENCES employees(employee_id)
);
CREATE TABLE delivery_events(
event_id INT PRIMARY KEY,
shipment_id INT NOT NULL,
event_date DATE NOT NULL,
event_type VARCHAR(50) NOT NULL,
event_location VARCHAR(100),
remarks VARCHAR(200),
FOREIGN KEY(shipment_id) REFERENCES shipments(shipment_id)
);
INSERT INTO hubs VALUES
(1,'Pune Central Hub','Pune'),
(2,'Mumbai Hub','Mumbai'),
(3,'Kolhapur Hub','Kolhapur'),
(4,'Nashik Hub','Nashik'),
(5,'Nagpur Hub','Nagpur');
INSERT INTO carriers VALUES
(1,'BlueDart'),
(2,'DTDC'),
(3,'Delhivery'),
(4,'Ecom Express');
INSERT INTO customers VALUES
(1,'Aarav Sharma','Pune'),
(2,'Priya Patil','Mumbai'),
(3,'Rohan Desai','Kolhapur'),
(4,'Sneha Joshi','Sangli'),
(5,'Neha Kulkarni','Satara');
INSERT INTO employees VALUES
(1,'Rajesh Patil',NULL);
INSERT INTO employees VALUES
(2,'Amit Shah',1),
(3,'Pooja Mehta',1),
(4,'Karan Desai',2),
(5,'Meera Joshi',2),
(6,'Vivek More',3);
INSERT INTO shipments VALUES
(101,1,1,1,2,2,'2026-11-01','2026-11-04','2026-11-08',1200,'Delivered'),
(102,1,2,1,3,3,'2026-11-03','2026-11-06','2026-11-07',900,'Delivered'),
(103,1,3,2,4,4,'2026-11-05','2026-11-08','2026-11-12',1500,'Delivered'),
(104,2,1,2,1,2,'2026-11-07','2026-11-10','2026-11-10',800,'Delivered'),
(105,2,2,3,2,3,'2026-11-09','2026-11-12','2026-11-16',1100,'Delivered'),
(106,3,3,1,3,4,'2026-11-11','2026-11-14','2026-11-14',700,'Delivered'),
(107,3,4,2,5,5,'2026-11-13','2026-11-16',NULL,1800,'In Transit'),
(108,4,1,3,1,6,'2026-11-15','2026-11-18','2026-11-22',950,'Delivered'),
(109,4,2,1,2,2,'2026-11-17','2026-11-20','2026-11-20',650,'Delivered'),
(110,5,3,2,3,3,'2026-11-19','2026-11-22',NULL,1300,'In Transit'),
(111,5,1,3,2,4,'2026-11-21','2026-11-24','2026-11-28',1000,'Delivered'),
(112,2,4,1,1,5,'2026-11-23','2026-11-26','2026-11-26',500,'Delivered');
INSERT INTO delivery_events VALUES
(1,101,'2026-11-01','Picked Up','Pune','Shipment collected'),
(2,101,'2026-11-04','In Transit','Mumbai','Shipment reached Mumbai'),
(3,101,'2026-11-08','Delivered','Mumbai','Delivered late'),
(4,102,'2026-11-03','Picked Up','Pune','Shipment collected'),
(5,102,'2026-11-07','Delivered','Kolhapur','Delivered late'),
(6,103,'2026-11-05','Picked Up','Mumbai','Shipment collected'),
(7,103,'2026-11-12','Delivered','Nashik','Delivered late'),
(8,104,'2026-11-07','Picked Up','Mumbai','Shipment collected'),
(9,104,'2026-11-10','Delivered','Pune','Delivered on time'),
(10,105,'2026-11-09','Picked Up','Kolhapur','Shipment collected'),
(11,105,'2026-11-16','Delivered','Mumbai','Delivered late'),
(12,106,'2026-11-11','Picked Up','Pune','Shipment collected'),
(13,106,'2026-11-14','Delivered','Kolhapur','Delivered on time'),
(14,107,'2026-11-13','Picked Up','Mumbai','Shipment collected'),
(15,107,'2026-11-16','In Transit','Nagpur','Shipment in transit'),
(16,108,'2026-11-15','Picked Up','Kolhapur','Shipment collected'),
(17,108,'2026-11-22','Delivered','Pune','Delivered late'),
(18,109,'2026-11-17','Picked Up','Pune','Shipment collected'),
(19,109,'2026-11-20','Delivered','Mumbai','Delivered on time'),
(20,110,'2026-11-19','Picked Up','Mumbai','Shipment collected'),
(21,110,'2026-11-22','In Transit','Kolhapur','Shipment in transit'),
(22,111,'2026-11-21','Picked Up','Kolhapur','Shipment collected'),
(23,111,'2026-11-28','Delivered','Mumbai','Delivered late'),
(24,112,'2026-11-23','Picked Up','Pune','Shipment collected'),
(25,112,'2026-11-26','Delivered','Pune','Delivered on time');

-- Set 1, Task 1
USE LogisticsDB;
SELECT s.shipment_id,c.customer_name,ca.carrier_name,s.expected_delivery,s.actual_delivery,DATEDIFF(s.actual_delivery,s.expected_delivery) AS DelayDays
FROM shipments s
INNER JOIN customers c ON s.customer_id=c.customer_id
INNER JOIN carriers ca ON s.carrier_id=ca.carrier_id
WHERE DATEDIFF(s.actual_delivery,s.expected_delivery)>2;
SELECT s.shipment_id,c.customer_name,ca.carrier_name,h1.hub_name AS OriginHub,h2.hub_name AS DestinationHub,s.shipping_cost,s.status
FROM shipments s
INNER JOIN customers c ON s.customer_id=c.customer_id
INNER JOIN carriers ca ON s.carrier_id=ca.carrier_id
INNER JOIN hubs h1 ON s.origin_hub_id=h1.hub_id
INNER JOIN hubs h2 ON s.destination_hub_id=h2.hub_id;
SELECT h.hub_id,h.hub_name,h.city
FROM hubs h
LEFT JOIN shipments s ON h.hub_id=s.origin_hub_id
WHERE s.shipment_id IS NULL;
SELECT s.shipment_id,s.status,s.ship_date
FROM shipments s
LEFT JOIN delivery_events de ON s.shipment_id=de.shipment_id
WHERE de.event_id IS NULL;
SELECT e.employee_id,e.employee_name,sp.employee_name AS SupervisorName
FROM employees e
LEFT JOIN employees sp ON e.supervisor_id=sp.employee_id;
SELECT h.hub_id,h.hub_name,s.shipment_id,s.shipping_cost,s.status
FROM hubs h
LEFT JOIN shipments s ON h.hub_id=s.origin_hub_id
UNION
SELECT h.hub_id,h.hub_name,s.shipment_id,s.shipping_cost,s.status
FROM hubs h
RIGHT JOIN shipments s ON h.hub_id=s.origin_hub_id;
SELECT ca.carrier_id,ca.carrier_name,COUNT(s.shipment_id) AS TotalShipments
FROM carriers ca
LEFT JOIN shipments s ON ca.carrier_id=s.carrier_id
GROUP BY ca.carrier_id,ca.carrier_name
ORDER BY TotalShipments DESC;
SELECT c.customer_id,c.customer_name,c.city
FROM customers c
LEFT JOIN shipments s ON c.customer_id=s.customer_id
WHERE s.shipment_id IS NULL;
SELECT s.shipment_id,s.status,de.event_type,de.event_date,de.event_location
FROM shipments s
INNER JOIN delivery_events de ON s.shipment_id=de.shipment_id
ORDER BY s.shipment_id,de.event_date;
SELECT ca.carrier_name,COUNT(s.shipment_id) AS TotalShipments,
SUM(CASE WHEN s.actual_delivery<=s.expected_delivery THEN 1 ELSE 0 END) AS OnTimeDeliveries,
SUM(CASE WHEN s.actual_delivery>s.expected_delivery THEN 1 ELSE 0 END) AS DelayedDeliveries
FROM carriers ca
INNER JOIN shipments s ON ca.carrier_id=s.carrier_id
WHERE s.actual_delivery IS NOT NULL
GROUP BY ca.carrier_id,ca.carrier_name
ORDER BY TotalShipments DESC;


-- Set 1, Task 2
SELECT c.customer_id,c.customer_name
FROM customers c
WHERE c.customer_id IN (
SELECT s.customer_id
FROM shipments s
GROUP BY s.customer_id
HAVING COUNT(DISTINCT s.destination_hub_id)=(SELECT COUNT(*) FROM hubs)
);
SELECT c.customer_id,c.customer_name
FROM customers c
WHERE NOT EXISTS (
SELECT 1
FROM hubs h
WHERE NOT EXISTS (
SELECT 1
FROM shipments s
WHERE s.customer_id=c.customer_id
AND s.destination_hub_id=h.hub_id
)
);
SELECT ca.carrier_id,ca.carrier_name,
AVG(DATEDIFF(s.actual_delivery,s.expected_delivery)) AS AverageDelay
FROM carriers ca
INNER JOIN shipments s ON ca.carrier_id=s.carrier_id
WHERE s.actual_delivery IS NOT NULL
GROUP BY ca.carrier_id,ca.carrier_name
HAVING AVG(DATEDIFF(s.actual_delivery,s.expected_delivery)) > ANY (
SELECT AVG(DATEDIFF(actual_delivery,expected_delivery))
FROM shipments
WHERE actual_delivery IS NOT NULL
);
SELECT ca.carrier_id,ca.carrier_name,
AVG(DATEDIFF(s.actual_delivery,s.expected_delivery)) AS AverageDelay
FROM carriers ca
INNER JOIN shipments s ON ca.carrier_id=s.carrier_id
WHERE s.actual_delivery IS NOT NULL
GROUP BY ca.carrier_id,ca.carrier_name
HAVING AVG(DATEDIFF(s.actual_delivery,s.expected_delivery)) > ALL (
SELECT AVG(DATEDIFF(actual_delivery,expected_delivery))
FROM shipments
WHERE actual_delivery IS NOT NULL
);


-- Set 1, Task 3
SELECT c.customer_id,c.customer_name
FROM customers c
WHERE c.customer_id IN (
SELECT s.customer_id
FROM shipments s
);
SELECT DISTINCT c.customer_id,c.customer_name
FROM customers c
INNER JOIN shipments s ON c.customer_id=s.customer_id;
SELECT c.customer_id,c.customer_name
FROM customers c
WHERE EXISTS (
SELECT 1
FROM shipments s
WHERE s.customer_id=c.customer_id
);
SELECT DISTINCT c.customer_id,c.customer_name
FROM customers c
INNER JOIN shipments s ON c.customer_id=s.customer_id;


-- Set 1, Task 3
SELECT c.customer_id,c.customer_name
FROM customers c
WHERE c.customer_id IN (
SELECT s.customer_id
FROM shipments s
);
SELECT DISTINCT c.customer_id,c.customer_name
FROM customers c
INNER JOIN shipments s ON c.customer_id=s.customer_id;
SELECT c.customer_id,c.customer_name
FROM customers c
WHERE EXISTS (
SELECT 1
FROM shipments s
WHERE s.customer_id=c.customer_id
);
SELECT DISTINCT c.customer_id,c.customer_name
FROM customers c
INNER JOIN shipments s ON c.customer_id=s.customer_id;

-- Set 1, Task 4
SELECT h.hub_id,h.hub_name,
(
SELECT MAX(s1.shipping_cost)
FROM shipments s1
WHERE s1.origin_hub_id=h.hub_id
AND s1.shipping_cost < (
SELECT MAX(s2.shipping_cost)
FROM shipments s2
WHERE s2.origin_hub_id=h.hub_id
)
) AS SecondHighestShippingCost
FROM hubs h;