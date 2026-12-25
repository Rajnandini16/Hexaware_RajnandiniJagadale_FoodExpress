-- SET 2, TASK 2

USE InsurancePremiumDB;
GO

-- 1. Create Stored Procedure

CREATE PROCEDURE usp_RenewPolicy
    @PolicyID INT
AS
BEGIN
    BEGIN TRY

        BEGIN TRANSACTION;

        DECLARE @OldPremium DECIMAL(10,2);
        DECLARE @NewPremium DECIMAL(10,2);

        -- Check whether policy exists and is active

        IF NOT EXISTS
        (
            SELECT 1
            FROM Policies
            WHERE PolicyID = @PolicyID
              AND PolicyStatus = 'Active'
        )
        BEGIN
            THROW 50001, 'Policy does not exist or is not active.', 1;
        END;

        -- Check pending claims

        IF EXISTS
        (
            SELECT 1
            FROM Claims
            WHERE PolicyID = @PolicyID
              AND ClaimStatus = 'Pending'
        )
        BEGIN
            THROW 50002, 'Policy has a pending claim. Renewal not allowed.', 1;
        END;

        -- Get old premium

        SELECT @OldPremium = PremiumAmount
        FROM Policies
        WHERE PolicyID = @PolicyID;

        -- Recalculate premium (increase by 10%)

        SET @NewPremium = @OldPremium * 1.10;

        -- Update policy premium and renewal date

        UPDATE Policies
        SET
            PremiumAmount = @NewPremium,
            RenewalDate = DATEADD(YEAR, 1, RenewalDate),
            PremiumDueDate = DATEADD(YEAR, 1, PremiumDueDate)
        WHERE PolicyID = @PolicyID;

        -- Insert audit record

        INSERT INTO PolicyAudit
        (PolicyID, OldPremium, NewPremium, Remarks)
        VALUES
        (@PolicyID, @OldPremium, @NewPremium, 'Policy renewed successfully.');

        COMMIT TRANSACTION;

        PRINT 'Policy renewed successfully.';

    END TRY

    BEGIN CATCH

        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        THROW;

    END CATCH
END;
GO
EXEC usp_RenewPolicy
    @PolicyID = 1;
GO
SELECT * FROM Policies
WHERE PolicyID = 1;
GO

SELECT * FROM PolicyAudit;
GO

--------------------------------------------------------------------------------------------------------

-- SET 2, TASK 3
USE InsurancePremiumDB;
GO

CREATE FUNCTION fn_PremiumWithNoClaimDiscount
(
    @PolicyID INT
)
RETURNS DECIMAL(10,2)
AS
BEGIN
    DECLARE @Premium DECIMAL(10,2);
    DECLARE @ClaimCount INT;

    SELECT @Premium = PremiumAmount
    FROM Policies
    WHERE PolicyID = @PolicyID;

    SELECT @ClaimCount = COUNT(*)
    FROM Claims
    WHERE PolicyID = @PolicyID;

    IF @ClaimCount = 0
        SET @Premium = @Premium * 0.90;

    RETURN ISNULL(@Premium, 0);
END;
GO
SELECT
    PolicyID,
    PolicyNumber,
    PremiumAmount,
    dbo.fn_PremiumWithNoClaimDiscount(PolicyID) AS DiscountedPremium
FROM Policies;
GO

CREATE FUNCTION fn_AgentRenewalQuotes
(
    @AgentID INT
)
RETURNS TABLE
AS
RETURN
(
    SELECT
        p.PolicyID,
        p.PolicyNumber,
        c.CustomerName,
        p.PremiumAmount AS CurrentPremium,
        dbo.fn_PremiumWithNoClaimDiscount(p.PolicyID) AS RenewalQuote,
        p.RenewalDate
    FROM Policies p
    INNER JOIN Customers c
        ON p.CustomerID = c.CustomerID
    WHERE p.AgentID = @AgentID
      AND p.PolicyStatus = 'Active'
);
GO
SELECT *
FROM dbo.fn_AgentRenewalQuotes(1);
GO