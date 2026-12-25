USE HospitalBedDB;
GO

SELECT
    w.WardID,
    w.WardName,
    w.BedCapacity,
    COUNT(a.AdmissionID) AS OccupiedBeds
FROM Wards w
LEFT JOIN Admissions a
    ON w.WardID = a.WardID
    AND a.AdmissionStatus = 'Admitted'
GROUP BY
    w.WardID,
    w.WardName,
    w.BedCapacity
ORDER BY w.WardID;
GO

INSERT INTO Admissions
(PatientName, WardID, AdmissionStatus)
VALUES
('Patient A', 3, 'Admitted'),
('Patient B', 3, 'Admitted'),
('Patient C', 1, 'Admitted'),
('Patient D', 1, 'Admitted'); -- rejected insert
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

SELECT * FROM admission_audit ORDER BY AuditID DESC;
GO

INSERT INTO Admissions
(PatientName, WardID, AdmissionStatus)
VALUES
('Patient E', 3, 'Admitted'),
('Patient F', 3, 'Admitted');
GO

SELECT * FROM Admissions WHERE PatientName IN ('Patient E', 'Patient F');
GO

SELECT * FROM admission_audit ORDER BY AuditID DESC;
GO

