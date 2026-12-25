Create Database RetailOrderDB;
GO
USE RetailOrderDB;
GO

-- 1. Customers Table
CREATE TABLE Customers
(
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerName VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    City VARCHAR(50)
);

-- 2. Suppliers Table
CREATE TABLE Suppliers
(
    SupplierID INT IDENTITY(1,1) PRIMARY KEY,
    SupplierName VARCHAR(100),
    ContactNumber VARCHAR(15)
);

-- 3. Products Table
CREATE TABLE Products
(
    ProductID INT IDENTITY(1,1) PRIMARY KEY,
    ProductName VARCHAR(100),
    SupplierID INT,
    CostPrice DECIMAL(10,2),
    SellingPrice DECIMAL(10,2),
    StockQuantity INT,
    ReorderLevel INT,

    FOREIGN KEY (SupplierID) REFERENCES Suppliers(SupplierID)
);

-- 4. Orders Table
CREATE TABLE Orders
(
    OrderID INT IDENTITY(1,1) PRIMARY KEY,
    OrderNumber VARCHAR(20),
    CustomerID INT,
    OrderDate DATETIME DEFAULT GETDATE(),
    OrderStatus VARCHAR(30),

    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- 5. OrderDetails Table
CREATE TABLE OrderDetails
(
    OrderDetailID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    UnitPrice DECIMAL(10,2),

    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

-- 6. FollowUps Table
CREATE TABLE FollowUps
(
    FollowUpID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT,
    FollowUpDate DATETIME DEFAULT GETDATE(),
    Remarks VARCHAR(255),

    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);
GO

INSERT INTO Suppliers (SupplierName, ContactNumber)
VALUES
('ABC Electronics', '9876543210'),
('Tech World', '9876543211'),
('Global Traders', '9876543212');

INSERT INTO Customers (CustomerName, Email, Phone, City)
VALUES
('Rahul Sharma', 'rahul@gmail.com', '9876500001', 'Pune'),
('Priya Patil', 'priya@gmail.com', '9876500002', 'Mumbai'),
('Amit Joshi', 'amit@gmail.com', '9876500003', 'Kolhapur'),
('Sneha More', 'sneha@gmail.com', '9876500004', 'Pune'),
('Neha Kulkarni', 'neha@gmail.com', '9876500005', 'Sangli');

INSERT INTO Products
(ProductName, SupplierID, CostPrice, SellingPrice, StockQuantity, ReorderLevel)
VALUES
('Laptop', 1, 35000, 45000, 20, 5),
('Mouse', 2, 300, 500, 3, 5),
('Keyboard', 2, 700, 1000, 2, 5),
('Monitor', 1, 8000, 11000, 15, 5),
('Headphones', 3, 1200, 1800, 4, 5),
('Printer', 3, 5000, 7000, 10, 3),
('USB Cable', 2, 100, 200, 2, 5),
('Webcam', 1, 1500, 2200, 12, 4);

INSERT INTO Orders
(OrderNumber, CustomerID, OrderDate, OrderStatus)
VALUES
('ORD001', 1, DATEADD(DAY,-1,GETDATE()), 'Pending'),
('ORD002', 2, DATEADD(DAY,-2,GETDATE()), 'Shipped'),
('ORD003', 3, DATEADD(DAY,-5,GETDATE()), 'Pending'),
('ORD004', 4, DATEADD(DAY,-4,GETDATE()), 'Pending'),
('ORD005', 5, GETDATE(), 'Delivered');

INSERT INTO OrderDetails
(OrderID, ProductID, Quantity, UnitPrice)
VALUES
(1, 1, 1, 45000),
(1, 2, 2, 500),
(2, 3, 1, 1000),
(3, 4, 2, 11000),
(3, 5, 1, 1800),
(4, 6, 1, 7000),
(4, 7, 3, 200),
(5, 8, 1, 2200);

SELECT * FROM Customers;
SELECT * FROM Suppliers;
SELECT * FROM Products;
SELECT * FROM Orders;
SELECT * FROM OrderDetails;
SELECT * FROM FollowUps;
GO

-- Order Summary
CREATE VIEW vw_order_summary
AS
SELECT
    o.OrderID,
    o.OrderNumber,
    o.OrderDate,
    o.OrderStatus,
    c.CustomerName,
    p.ProductName,
    od.Quantity,
    od.UnitPrice,
    (od.Quantity * od.UnitPrice) AS LineTotal
FROM Orders o
INNER JOIN Customers c
    ON o.CustomerID = c.CustomerID
INNER JOIN OrderDetails od
    ON o.OrderID = od.OrderID
INNER JOIN Products p
    ON od.ProductID = p.ProductID;
GO
SELECT * FROM vw_order_summary;
GO

-- Low stock
CREATE VIEW vw_low_stock
AS
SELECT
    ProductID,
    ProductName,
    StockQuantity,
    ReorderLevel
FROM Products
WHERE StockQuantity <= ReorderLevel;
GO
SELECT * FROM vw_low_stock;
GO

-- Check option
ALTER VIEW vw_low_stock
AS
SELECT
    ProductID,
    ProductName,
    StockQuantity,
    ReorderLevel
FROM Products
WHERE StockQuantity <= ReorderLevel
WITH CHECK OPTION;
GO
UPDATE vw_low_stock
SET StockQuantity = 4
WHERE ProductID = 2; -- Valid update
SELECT * FROM vw_low_stock;
UPDATE vw_low_stock
SET StockQuantity = 10
WHERE ProductID = 2; -- invalid update
SELECT * FROM vw_low_stock;