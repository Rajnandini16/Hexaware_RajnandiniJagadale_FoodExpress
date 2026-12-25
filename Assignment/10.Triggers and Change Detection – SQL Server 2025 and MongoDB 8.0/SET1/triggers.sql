-- SET 1, TASK 1

CREATE DATABASE RetailPriceAuditDB;
GO

USE RetailPriceAuditDB;
GO

CREATE TABLE product_price
(
    ProductID INT IDENTITY(1,1) PRIMARY KEY,
    ProductName VARCHAR(100),
    CostPrice DECIMAL(10,2),
    SellingPrice DECIMAL(10,2)
);
CREATE TABLE price_audit
(
    AuditID INT IDENTITY(1,1) PRIMARY KEY,
    ProductID INT,
    OldPrice DECIMAL(10,2),
    NewPrice DECIMAL(10,2),
    ChangedBy VARCHAR(100),
    ChangeDate DATETIME DEFAULT GETDATE(),

    FOREIGN KEY (ProductID) REFERENCES product_price(ProductID)
);
INSERT INTO product_price
(ProductName, CostPrice, SellingPrice)
VALUES
('Laptop', 40000, 45000),
('Mobile', 12000, 15000),
('Headphones', 800, 1200),
('Keyboard', 500, 750),
('Mouse', 300, 500);
SELECT * FROM product_price;
go

CREATE TRIGGER trg_AfterPriceUpdate
ON product_price
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO price_audit
    (
        ProductID,
        OldPrice,
        NewPrice,
        ChangedBy,
        ChangeDate
    )
    SELECT
        d.ProductID,
        d.SellingPrice,
        i.SellingPrice,
        SUSER_SNAME(),
        GETDATE()
    FROM deleted d
    INNER JOIN inserted i
        ON d.ProductID = i.ProductID
    WHERE d.SellingPrice <> i.SellingPrice;
END;
GO
UPDATE product_price
SET SellingPrice = 48000
WHERE ProductID = 1;
SELECT * FROM price_audit;
SELECT *
FROM product_price
WHERE ProductID = 1;

---------------------------------------------------------------------------------------

-- SET 1, TASK 2
USE RetailPriceAuditDB;
GO

CREATE TABLE rejected_price_audit
(
    RejectionID INT IDENTITY(1,1) PRIMARY KEY,
    ProductID INT,
    OldPrice DECIMAL(10,2),
    AttemptedPrice DECIMAL(10,2),
    CostPrice DECIMAL(10,2),
    RejectedBy VARCHAR(100),
    RejectionDate DATETIME DEFAULT GETDATE(),
    Reason VARCHAR(255)
);
GO

CREATE TRIGGER trg_InsteadOfPriceUpdate
ON product_price
INSTEAD OF UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO rejected_price_audit
    (
        ProductID,
        OldPrice,
        AttemptedPrice,
        CostPrice,
        RejectedBy,
        RejectionDate,
        Reason
    )
    SELECT
        d.ProductID,
        d.SellingPrice,
        i.SellingPrice,
        d.CostPrice,
        SUSER_SNAME(),
        GETDATE(),
        'Selling price cannot be below cost price.'
    FROM deleted d
    INNER JOIN inserted i
        ON d.ProductID = i.ProductID
    WHERE i.SellingPrice < d.CostPrice;

    UPDATE p
    SET p.SellingPrice = i.SellingPrice
    FROM product_price p
    INNER JOIN inserted i
        ON p.ProductID = i.ProductID
    INNER JOIN deleted d
        ON d.ProductID = i.ProductID
    WHERE i.SellingPrice >= d.CostPrice;
END;
GO

UPDATE product_price
SET SellingPrice = 35000
WHERE ProductID = 1;
SELECT * FROM product_price WHERE ProductID = 1;
SELECT * FROM rejected_price_audit;

UPDATE product_price
SET SellingPrice = 50000
WHERE ProductID = 1;
SELECT * FROM product_price WHERE ProductID = 1;
SELECT * FROM price_audit;