-- Set 1, Task 2: Create Database and Tables - Retail Inventory

CREATE DATABASE RetailInventory;
USE RetailInventory;

CREATE TABLE Category (
    CategoryID INT PRIMARY KEY,
    CategoryName VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Product (
    SKU VARCHAR(20) PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    CategoryID INT,
    FOREIGN KEY (CategoryID)
        REFERENCES Category(CategoryID)
        ON UPDATE CASCADE
        ON DELETE SET NULL
);

CREATE TABLE Supplier (
    SupplierID INT PRIMARY KEY,
    SupplierName VARCHAR(100) NOT NULL,
    SupplierPhone VARCHAR(15) NOT NULL UNIQUE
);

CREATE TABLE Warehouse (
    WarehouseID INT PRIMARY KEY,
    WarehouseName VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Inventory (
    InventoryID INT PRIMARY KEY AUTO_INCREMENT,
    SKU VARCHAR(20) NOT NULL,
    SupplierID INT NOT NULL,
    WarehouseID INT NOT NULL,
    Quantity INT NOT NULL DEFAULT 0,
    ReorderLevel INT NOT NULL DEFAULT 5,

    CHECK (Quantity >= 0),
    CHECK (ReorderLevel >= 0),

    FOREIGN KEY (SKU)
        REFERENCES Product(SKU)
        ON UPDATE CASCADE
        ON DELETE CASCADE,

    FOREIGN KEY (SupplierID)
        REFERENCES Supplier(SupplierID)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    FOREIGN KEY (WarehouseID)
        REFERENCES Warehouse(WarehouseID)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

SHOW TABLES;

-- Set 1, Task 3: Insert Sample Data and Test Constraints

USE RetailInventory;

INSERT INTO Category VALUES
(1, 'Electronics'),
(2, 'Mobiles'),
(3, 'Clothing'),
(4, 'Furniture'),
(5, 'Books'),
(6, 'Kitchen'),
(7, 'Gaming'),
(8, 'Accessories'),
(9, 'Footwear'),
(10, 'Sports');

INSERT INTO Supplier VALUES
(101, 'ABC Traders', '9876543210'),
(102, 'XYZ Suppliers', '9876543211'),
(103, 'Global Stores', '9876543212'),
(104, 'Prime Distributors', '9876543213'),
(105, 'Tech World', '9876543214'),
(106, 'Smart Supplies', '9876543215'),
(107, 'Metro Traders', '9876543216'),
(108, 'City Wholesale', '9876543217'),
(109, 'Universal Sales', '9876543218'),
(110, 'Modern Suppliers', '9876543219');

INSERT INTO Warehouse VALUES
(201, 'Pune Warehouse'),
(202, 'Mumbai Warehouse'),
(203, 'Delhi Warehouse'),
(204, 'Bangalore Warehouse'),
(205, 'Chennai Warehouse'),
(206, 'Hyderabad Warehouse'),
(207, 'Kolkata Warehouse'),
(208, 'Nagpur Warehouse'),
(209, 'Nashik Warehouse'),
(210, 'Surat Warehouse');

INSERT INTO Product VALUES
('P101', 'Laptop', 1),
('P102', 'Smartphone', 2),
('P103', 'T-Shirt', 3),
('P104', 'Office Chair', 4),
('P105', 'Python Book', 5),
('P106', 'Mixer', 6),
('P107', 'Gaming Mouse', 7),
('P108', 'Headphones', 8),
('P109', 'Running Shoes', 9),
('P110', 'Football', 10);

INSERT INTO Inventory
(SKU, SupplierID, WarehouseID, Quantity, ReorderLevel)
VALUES
('P101', 101, 201, 50, 10),
('P102', 102, 202, 30, 5),
('P103', 103, 203, 100, 20),
('P104', 104, 204, 25, 5),
('P105', 105, 205, 60, 10),
('P106', 106, 206, 40, 8),
('P107', 107, 207, 75, 15),
('P108', 108, 208, 35, 7),
('P109', 109, 209, 45, 10),
('P110', 110, 210, 55, 12);

SELECT * FROM Category;
SELECT * FROM Supplier;
SELECT * FROM Warehouse;
SELECT * FROM Product;
SELECT * FROM Inventory;

-- failing inserts:
INSERT INTO Category VALUES (1, 'New Electronics');
INSERT INTO Product VALUES ('P111', 'Tablet', 99);
INSERT INTO Inventory
(SKU, SupplierID, WarehouseID, Quantity, ReorderLevel)
VALUES ('P101', 101, 201, -10, 5);
INSERT INTO Supplier
(SupplierID, SupplierName, SupplierPhone)
VALUES (111, NULL, '9876543220');

-- Set 1, Task 4: Update Supplier Phone and Delete Discontinued Products
USE RetailInventory;

SELECT * FROM Supplier
WHERE SupplierID = 101;

UPDATE Supplier
SET SupplierPhone = '9998887770'
WHERE SupplierID = 101;

SELECT * FROM Supplier
WHERE SupplierID = 101;

SELECT * FROM Product
WHERE SKU = 'P110';

DELETE FROM Inventory
WHERE SKU = 'P110';

DELETE FROM Product
WHERE SKU = 'P110';

SELECT * FROM Product
WHERE SKU = 'P110';

SELECT * FROM Product; 

