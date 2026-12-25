-- TASK 2
USE RetailOrderDB;
GO

-- 1. Create Stored Procedure

CREATE PROCEDURE usp_PlaceOrder
    @CustomerID INT,
    @ProductID INT,
    @Quantity INT,
    @OrderNumber VARCHAR(20) OUTPUT
AS
BEGIN
    BEGIN TRY

        BEGIN TRANSACTION;

        IF NOT EXISTS
        (
            SELECT 1 FROM Customers
            WHERE CustomerID = @CustomerID
        )
        BEGIN
            THROW 50001, 'Customer not found.', 1;
        END;

        IF NOT EXISTS
        (
            SELECT 1 FROM Products
            WHERE ProductID = @ProductID
              AND StockQuantity >= @Quantity
        )
        BEGIN
            THROW 50002, 'Product unavailable or insufficient stock.', 1;
        END;

        IF @Quantity <= 0
        BEGIN
            THROW 50003, 'Quantity must be greater than zero.', 1;
        END;

        SET @OrderNumber =
            'ORD' + CAST(1000 + (SELECT COUNT(*) FROM Orders) + 1 AS VARCHAR(20));

        INSERT INTO Orders
        (OrderNumber, CustomerID, OrderDate, OrderStatus)
        VALUES
        (@OrderNumber, @CustomerID, GETDATE(), 'Pending');

        DECLARE @OrderID INT;

        SET @OrderID = SCOPE_IDENTITY();

        INSERT INTO OrderDetails
        (OrderID, ProductID, Quantity, UnitPrice)
        SELECT
            @OrderID,
            ProductID,
            @Quantity,
            SellingPrice
        FROM Products
        WHERE ProductID = @ProductID;

        UPDATE Products
        SET StockQuantity = StockQuantity - @Quantity
        WHERE ProductID = @ProductID;

        COMMIT TRANSACTION;

        PRINT 'Order placed successfully.';

    END TRY

    BEGIN CATCH

        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        THROW;

    END CATCH
END;
GO


-- 2. Execute Stored Procedure

DECLARE @NewOrderNumber VARCHAR(20);

EXEC usp_PlaceOrder
    @CustomerID = 1,
    @ProductID = 1,
    @Quantity = 2,
    @OrderNumber = @NewOrderNumber OUTPUT;

SELECT @NewOrderNumber AS GeneratedOrderNumber;
GO


-- 3. Check Order Details

SELECT * FROM Orders
ORDER BY OrderID DESC;

SELECT * FROM OrderDetails
ORDER BY OrderDetailID DESC;

-- 4. Check Updated Stock

SELECT * FROM Products;
GO


-----------------------------------------------------------------------------------------

-- TASK 3

USE RetailOrderDB;
GO

CREATE FUNCTION fn_OrderTotalWithTax
(
    @OrderID INT
)
RETURNS DECIMAL(12,2)
AS
BEGIN
    DECLARE @Total DECIMAL(12,2);

    SELECT @Total =
        SUM(Quantity * UnitPrice) * 1.18
    FROM OrderDetails
    WHERE OrderID = @OrderID;

    RETURN ISNULL(@Total, 0);
END;
GO

SELECT
    OrderID,
    OrderNumber,
    dbo.fn_OrderTotalWithTax(OrderID) AS TotalWithTax
FROM Orders;
GO

CREATE FUNCTION fn_CustomerOrders
(
    @CustomerID INT
)
RETURNS TABLE
AS
RETURN
(
    SELECT
        o.OrderID,
        o.OrderNumber,
        o.OrderDate,
        o.OrderStatus,
        SUM(od.Quantity * od.UnitPrice) AS OrderTotal
    FROM Orders o
    INNER JOIN OrderDetails od
        ON o.OrderID = od.OrderID
    WHERE o.CustomerID = @CustomerID
    GROUP BY
        o.OrderID,
        o.OrderNumber,
        o.OrderDate,
        o.OrderStatus
);
GO
SELECT *
FROM dbo.fn_CustomerOrders(1);
GO

