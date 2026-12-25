-- SET 1, TASK 3
USE RetailPriceAuditDB;
GO

UPDATE product_price
SET SellingPrice = 51000
WHERE ProductID = 1; -- valid update
SELECT * FROM product_price WHERE ProductID = 1;
SELECT * FROM price_audit WHERE ProductID = 1;

UPDATE product_price
SET SellingPrice = 30000
WHERE ProductID = 1; -- invalid update
SELECT * FROM product_price WHERE ProductID = 1;
SELECT * FROM rejected_price_audit WHERE ProductID = 1;

UPDATE product_price
SET SellingPrice =
    CASE
        WHEN ProductID = 2 THEN 16000
        WHEN ProductID = 3 THEN 1300
        WHEN ProductID = 4 THEN 450
        WHEN ProductID = 5 THEN 250
    END
WHERE ProductID IN (2, 3, 4, 5);
SELECT * FROM product_price ORDER BY ProductID;
SELECT * FROM price_audit ORDER BY AuditID;
SELECT * FROM rejected_price_audit ORDER BY RejectionID;

