USE FoodExpressDB
GO

CREATE TABLE Customer
(
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(50) NOT NULL,
    LastName NVARCHAR(50) NOT NULL,
    Phone NVARCHAR(20) NOT NULL,
    Address NVARCHAR(200) NOT NULL
);
GO
SELECT * FROM Customer;
GO

CREATE TABLE Restaurant
(
    RestaurantID INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL,
    Cuisine NVARCHAR(50) NOT NULL,
    City NVARCHAR(50) NOT NULL,
    CapacityPerHour INT NOT NULL
);
GO
SELECT * FROM Restaurant;
GO

CREATE TABLE MenuItem
(
    ItemID INT IDENTITY(1,1) PRIMARY KEY,
    RestaurantID INT NOT NULL,
    ItemName NVARCHAR(100) NOT NULL,
    Price DECIMAL(10,2) NOT NULL CHECK (Price >= 0),
    FOREIGN KEY (RestaurantID) REFERENCES Restaurant(RestaurantID)
);
GO
SELECT * FROM MenuItem;
GO

CREATE TABLE Rider
(
    RiderID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(50) NOT NULL,
    LastName NVARCHAR(50) NOT NULL,
    VehicleType NVARCHAR(20) NOT NULL,
    Status NVARCHAR(20) NOT NULL DEFAULT 'Offline'
);
GO
SELECT * FROM Rider;
GO

CREATE TABLE [Order] -- order is written in [] because ORDER is a keyword 
(
    OrderID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT NOT NULL REFERENCES Customer(CustomerID),
    RestaurantID INT NOT NULL REFERENCES Restaurant(RestaurantID),
    RiderID INT NOT NULL REFERENCES Rider(RiderID),
    OrderDate DATETIME2 NOT NULL,
    Status NVARCHAR(20) NOT NULL DEFAULT 'Placed',
    TotalAmount DECIMAL(10,2) NOT NULL
);
GO
SELECT * FROM [Order];
GO

CREATE TABLE OrderItem
(
    OrderItemID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT NOT NULL REFERENCES [Order](OrderID),
    ItemID INT NOT NULL REFERENCES MenuItem(ItemID),
    Quantity INT NOT NULL CHECK (Quantity > 0)
);
GO
SELECT * FROM OrderItem;
GO

USE FoodExpressDB;
GO

INSERT INTO Customer (FirstName, LastName, Phone, Address)
VALUES
('Aarav', 'Sharma', '9876543210', 'Kolhapur'),
('Priya', 'Patil', '9876543211', 'Pune'),
('Rohan', 'Deshmukh', '9876543212', 'Mumbai'),
('Sneha', 'Joshi', '9876543213', 'Sangli'),
('Aditya', 'Kulkarni', '9876543214', 'Nashik'),
('Neha', 'Shinde', '9876543215', 'Satara'),
('Rahul', 'More', '9876543216', 'Kolhapur'),
('Pooja', 'Pawar', '9876543217', 'Pune'),
('Karan', 'Jadhav', '9876543218', 'Mumbai'),
('Ananya', 'Kadam', '9876543219', 'Sangli');
GO
SELECT * FROM Customer;
GO

INSERT INTO Restaurant (Name, Cuisine, City, CapacityPerHour)
VALUES
('Urban Spice', 'Indian', 'Kolhapur', 30),
('Pizza Palace', 'Italian', 'Pune', 25),
('Burger Hub', 'Fast Food', 'Mumbai', 40),
('The Dosa Corner', 'South Indian', 'Sangli', 20),
('Chinese Wok', 'Chinese', 'Kolhapur', 25),
('Royal Biryani', 'Mughlai', 'Pune', 35),
('Healthy Bowl', 'Healthy Food', 'Mumbai', 15),
('Sweet Treats', 'Desserts', 'Nashik', 20),
('Tandoori Nights', 'North Indian', 'Satara', 30),
('Cafe Delight', 'Cafe', 'Sangli', 18);
GO
SELECT * FROM Restaurant;
GO

INSERT INTO MenuItem (RestaurantID, ItemName, Price)
VALUES
(1, 'Paneer Butter Masala', 220.00),
(1, 'Veg Thali', 180.00),
(2, 'Margherita Pizza', 250.00),
(2, 'Farmhouse Pizza', 350.00),
(3, 'Veg Burger', 120.00),
(3, 'Cheese Burger', 160.00),
(4, 'Masala Dosa', 90.00),
(4, 'Mysore Dosa', 110.00),
(5, 'Veg Hakka Noodles', 150.00),
(5, 'Veg Manchurian', 170.00),
(6, 'Chicken Biryani', 280.00),
(6, 'Veg Biryani', 200.00),
(7, 'Healthy Salad Bowl', 180.00),
(7, 'Protein Rice Bowl', 220.00),
(8, 'Chocolate Brownie', 100.00),
(8, 'Chocolate Cake', 150.00),
(9, 'Paneer Tikka', 240.00),
(9, 'Tandoori Roti', 25.00),
(10, 'Cold Coffee', 120.00),
(10, 'Veg Sandwich', 100.00);
GO
SELECT * FROM MenuItem;
GO

INSERT INTO Rider (FirstName, LastName, VehicleType, Status)
VALUES
('Amit', 'Patil', 'Bike', 'Available'),
('Suresh', 'Sharma', 'Scooter', 'Busy'),
('Rahul', 'More', 'Bike', 'Available'),
('Vikas', 'Jadhav', 'Scooter', 'Offline'),
('Akash', 'Kulkarni', 'Bike', 'Available'),
('Rohit', 'Deshmukh', 'Cycle', 'Busy'),
('Nikhil', 'Pawar', 'Bike', 'Available'),
('Kunal', 'Shinde', 'Scooter', 'Offline'),
('Sanket', 'Joshi', 'Bike', 'Available'),
('Prasad', 'Kadam', 'Scooter', 'Busy');
GO
SELECT * FROM Rider;
GO

INSERT INTO [Order]
(CustomerID, RestaurantID, RiderID, OrderDate, Status, TotalAmount)
VALUES
(1, 1, 1, '2026-12-27 10:00:00', 'Placed', 400.00),
(2, 2, 2, '2026-12-27 10:15:00', 'Preparing', 600.00),
(3, 3, 3, '2026-12-27 10:30:00', 'Delivered', 280.00),
(4, 4, 4, '2026-12-27 11:00:00', 'Placed', 200.00),
(5, 5, 5, '2026-12-27 11:15:00', 'Delivered', 320.00),
(6, 6, 6, '2026-12-27 11:30:00', 'Preparing', 480.00),
(7, 7, 7, '2026-12-27 12:00:00', 'Placed', 400.00),
(8, 8, 8, '2026-12-27 12:15:00', 'Delivered', 250.00),
(9, 9, 9, '2026-12-27 12:30:00', 'Preparing', 265.00),
(10, 10, 10, '2026-12-27 13:00:00', 'Delivered', 220.00);
GO
SELECT * FROM [Order];
GO

USE FoodExpressDB;
GO
SELECT COUNT(*) AS TotalRecords
FROM dbo.FoodExpress_OrderItem_200; -- imported 200 items from csv file and created this default table while importing

INSERT INTO OrderItem (OrderID, ItemID, Quantity) --because it is instructed that the table name should be OrderItem
SELECT OrderID, ItemID, Quantity
FROM dbo.FoodExpress_OrderItem_200; -- inserting the data into orderitem table from the defaukt table created while importing csv file
SELECT COUNT(*) AS TotalOrderItems
FROM OrderItem; -- gives 200 count
SELECT * FROM OrderItem; -- gives 200 items 
SELECT TOP 10 *
FROM OrderItem; -- checking records are properly inserted