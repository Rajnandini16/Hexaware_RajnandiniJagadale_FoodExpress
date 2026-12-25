-- SET 2, TASK 4
USE InsurancePremiumDB;
GO

-- 1. Create Cursor Procedure

CREATE PROCEDURE usp_LapsePolicies_Cursor
AS
BEGIN
    DECLARE @PolicyID INT;
    DECLARE @OldStatus VARCHAR(30);

    DECLARE PolicyCursor CURSOR FOR
    SELECT PolicyID, PolicyStatus
    FROM Policies
    WHERE PremiumDueDate < CAST(GETDATE() AS DATE)
      AND PolicyStatus = 'Active';

    OPEN PolicyCursor;

    FETCH NEXT FROM PolicyCursor
    INTO @PolicyID, @OldStatus;

    WHILE @@FETCH_STATUS = 0
    BEGIN

        -- Update policy status
        UPDATE Policies
        SET PolicyStatus = 'Lapsed'
        WHERE PolicyID = @PolicyID;

        -- Insert status log
        INSERT INTO StatusLog
        (PolicyID, OldStatus, NewStatus, Remarks)
        VALUES
        (@PolicyID, @OldStatus, 'Lapsed',
         'Policy marked as lapsed due to unpaid premium.');

        FETCH NEXT FROM PolicyCursor
        INTO @PolicyID, @OldStatus;

    END;

    CLOSE PolicyCursor;
    DEALLOCATE PolicyCursor;
END;
GO
EXEC usp_LapsePolicies_Cursor;
GO
SELECT * FROM Policies;
GO
SELECT * FROM StatusLog;
GO

-- without using cursor, Set based
INSERT INTO StatusLog
(PolicyID, OldStatus, NewStatus, Remarks)
SELECT
    PolicyID,
    PolicyStatus,
    'Lapsed',
    'Policy marked as lapsed due to unpaid premium.'
FROM Policies
WHERE PremiumDueDate < CAST(GETDATE() AS DATE)
  AND PolicyStatus = 'Active';

UPDATE Policies
SET PolicyStatus = 'Lapsed'
WHERE PremiumDueDate < CAST(GETDATE() AS DATE)
  AND PolicyStatus = 'Active';
GO
SELECT * FROM StatusLog;
GO