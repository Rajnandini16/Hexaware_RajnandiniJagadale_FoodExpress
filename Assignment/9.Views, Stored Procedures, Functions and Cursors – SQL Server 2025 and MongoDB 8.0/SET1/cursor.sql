-- TASK 4

USE RetailOrderDB;
GO

-- 1. Create Cursor Procedure

CREATE PROCEDURE usp_FollowUpOldOrders
AS
BEGIN
    DECLARE @OrderID INT;

    DECLARE OrderCursor CURSOR FOR
    SELECT OrderID
    FROM Orders
    WHERE OrderStatus = 'Pending'
      AND OrderDate < DATEADD(DAY, -3, GETDATE());

    OPEN OrderCursor;

    FETCH NEXT FROM OrderCursor INTO @OrderID;

    WHILE @@FETCH_STATUS = 0
    BEGIN

        INSERT INTO FollowUps (OrderID, Remarks)
        VALUES (@OrderID, 'Follow up required for pending order.');

        FETCH NEXT FROM OrderCursor INTO @OrderID;

    END;

    CLOSE OrderCursor;
    DEALLOCATE OrderCursor;
END;
GO
EXEC usp_FollowUpOldOrders;
GO
SELECT * FROM FollowUps;
GO

INSERT INTO FollowUps (OrderID, Remarks)
SELECT
    o.OrderID,
    'Follow up required for pending order.'
FROM Orders o
WHERE o.OrderStatus = 'Pending'
  AND o.OrderDate < DATEADD(DAY, -3, GETDATE())
  AND NOT EXISTS
  (
      SELECT 1
      FROM FollowUps f
      WHERE f.OrderID = o.OrderID
  );
GO
SELECT
    f.FollowUpID,
    o.OrderNumber,
    o.OrderStatus,
    o.OrderDate,
    f.FollowUpDate,
    f.Remarks
FROM FollowUps f
INNER JOIN Orders o
    ON f.OrderID = o.OrderID;
GO