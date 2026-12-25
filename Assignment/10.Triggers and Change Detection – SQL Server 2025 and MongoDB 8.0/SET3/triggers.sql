CREATE DATABASE HospitalBedDB;
GO
USE HospitalBedDB;
GO

CREATE TABLE Wards
(
    WardID INT IDENTITY(1,1) PRIMARY KEY,
    WardName VARCHAR(100),
    BedCapacity INT
);
GO
CREATE TABLE Admissions
(
    AdmissionID INT IDENTITY(1,1) PRIMARY KEY,
    PatientName VARCHAR(100),
    WardID INT,
    AdmissionDate DATETIME DEFAULT GETDATE(),
    AdmissionStatus VARCHAR(20) DEFAULT 'Admitted',

    FOREIGN KEY (WardID)
    REFERENCES Wards(WardID)
);
GO
CREATE TABLE admission_audit
(
    AuditID INT IDENTITY(1,1) PRIMARY KEY,
    AdmissionID INT,
    PatientName VARCHAR(100),
    OldWardID INT,
    NewWardID INT,
    OldStatus VARCHAR(20),
    NewStatus VARCHAR(20),
    ActionType VARCHAR(20),
    ChangedBy VARCHAR(100),
    ChangeDate DATETIME DEFAULT GETDATE()
);
GO

INSERT INTO Wards
(WardName, BedCapacity)
VALUES
('General Ward', 3),
('ICU Ward', 2),
('Emergency Ward', 4);
GO

INSERT INTO Admissions
(PatientName, WardID, AdmissionStatus)
VALUES
('Rahul Sharma', 1, 'Admitted'),
('Priya Patil', 1, 'Admitted'),
('Amit Joshi', 2, 'Admitted'),
('Sneha More', 3, 'Admitted'),
('Neha Kulkarni', 3, 'Admitted');
GO

SELECT * FROM Wards;
SELECT * FROM Admissions;
SELECT * FROM admission_audit;
GO

-----------------------------------------------------------------------------------------------

-- TASK 1

USE HospitalBedDB;
GO

CREATE TRIGGER trg_PreventWardOverCapacity
ON Admissions
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS
    (
        SELECT 1
        FROM Admissions a
        INNER JOIN Wards w
            ON a.WardID = w.WardID
        WHERE a.AdmissionStatus = 'Admitted'
          AND a.WardID IN
          (
              SELECT WardID
              FROM inserted
          )
        GROUP BY a.WardID, w.WardName, w.BedCapacity
        HAVING COUNT(*) > w.BedCapacity
    )
    BEGIN
        THROW 50001,
        'Admission rejected: The selected ward has reached its bed capacity.',
        1;
    END;
END;
GO

INSERT INTO Admissions
(PatientName, WardID, AdmissionStatus)
VALUES
('Karan Shah', 1, 'Admitted'); --accepted
GO

INSERT INTO Admissions
(PatientName, WardID, AdmissionStatus)
VALUES
('Rohan Patil', 1, 'Admitted'); --rejected
GO

SELECT
    w.WardName,
    w.BedCapacity,
    COUNT(a.AdmissionID) AS OccupiedBeds
FROM Wards w
LEFT JOIN Admissions a
    ON w.WardID = a.WardID
    AND a.AdmissionStatus = 'Admitted'
GROUP BY w.WardName, w.BedCapacity;
GO

--------------------------------------------------------------------------------------------

--TASK 2

USE HospitalBedDB;
GO

CREATE TRIGGER trg_AdmissionAudit
ON Admissions
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    SET NOCOUNT ON;

    -- INSERT operation
    INSERT INTO admission_audit
    (
        AdmissionID,
        PatientName,
        OldWardID,
        NewWardID,
        OldStatus,
        NewStatus,
        ActionType,
        ChangedBy,
        ChangeDate
    )
    SELECT
        i.AdmissionID,
        i.PatientName,
        NULL,
        i.WardID,
        NULL,
        i.AdmissionStatus,
        'INSERT',
        SUSER_SNAME(),
        GETDATE()
    FROM inserted i
    LEFT JOIN deleted d
        ON i.AdmissionID = d.AdmissionID
    WHERE d.AdmissionID IS NULL;


    -- DELETE operation
    INSERT INTO admission_audit
    (
        AdmissionID,
        PatientName,
        OldWardID,
        NewWardID,
        OldStatus,
        NewStatus,
        ActionType,
        ChangedBy,
        ChangeDate
    )
    SELECT
        d.AdmissionID,
        d.PatientName,
        d.WardID,
        NULL,
        d.AdmissionStatus,
        NULL,
        'DELETE',
        SUSER_SNAME(),
        GETDATE()
    FROM deleted d
    LEFT JOIN inserted i
        ON d.AdmissionID = i.AdmissionID
    WHERE i.AdmissionID IS NULL;


    -- UPDATE operation
    INSERT INTO admission_audit
    (
        AdmissionID,
        PatientName,
        OldWardID,
        NewWardID,
        OldStatus,
        NewStatus,
        ActionType,
        ChangedBy,
        ChangeDate
    )
    SELECT
        i.AdmissionID,
        i.PatientName,
        d.WardID,
        i.WardID,
        d.AdmissionStatus,
        i.AdmissionStatus,
        'UPDATE',
        SUSER_SNAME(),
        GETDATE()
    FROM inserted i
    INNER JOIN deleted d
        ON i.AdmissionID = d.AdmissionID;

END;
GO
INSERT INTO Admissions
(PatientName, WardID, AdmissionStatus)
VALUES
('Vikram Desai', 2, 'Admitted');
GO
UPDATE Admissions
SET AdmissionStatus = 'Discharged'
WHERE AdmissionID = 1;
GO
DELETE FROM Admissions
WHERE AdmissionID = 5;
GO
SELECT * FROM admission_audit ORDER BY AuditID;
GO

