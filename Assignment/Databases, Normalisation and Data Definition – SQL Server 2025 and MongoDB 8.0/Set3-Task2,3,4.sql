-- Set3, Task 2
CREATE DATABASE HospitalDB;
USE HospitalDB;
CREATE TABLE Patient (PatientID INT PRIMARY KEY AUTO_INCREMENT,PatientName VARCHAR(100) NOT NULL,Address VARCHAR(200) NOT NULL,Phone VARCHAR(15) UNIQUE);
CREATE TABLE Department (DepartmentID INT PRIMARY KEY AUTO_INCREMENT,DepartmentName VARCHAR(100) NOT NULL UNIQUE);
CREATE TABLE Doctor (DoctorID INT PRIMARY KEY AUTO_INCREMENT,DoctorName VARCHAR(100) NOT NULL,DepartmentID INT NOT NULL,FOREIGN KEY (DepartmentID) REFERENCES Department(DepartmentID) ON UPDATE CASCADE ON DELETE RESTRICT);
CREATE TABLE Visit (VisitID INT PRIMARY KEY AUTO_INCREMENT,PatientID INT NOT NULL,DoctorID INT NOT NULL,VisitDate DATE NOT NULL,Diagnosis VARCHAR(200),Prescription VARCHAR(200),Notes TEXT,Status VARCHAR(20) NOT NULL DEFAULT 'Open',CONSTRAINT chk_visit_status CHECK (Status IN ('Open','Closed','Cancelled')),FOREIGN KEY (PatientID) REFERENCES Patient(PatientID) ON UPDATE CASCADE ON DELETE RESTRICT,FOREIGN KEY (DoctorID) REFERENCES Doctor(DoctorID) ON UPDATE CASCADE ON DELETE RESTRICT);
CREATE TABLE Billing (BillID INT PRIMARY KEY AUTO_INCREMENT,VisitID INT NOT NULL UNIQUE,BillAmount DECIMAL(10,2) NOT NULL DEFAULT 0,CONSTRAINT chk_bill_amount CHECK (BillAmount >= 0),FOREIGN KEY (VisitID) REFERENCES Visit(VisitID) ON UPDATE CASCADE ON DELETE CASCADE);
DELIMITER //
CREATE TRIGGER check_visit_date BEFORE INSERT ON Visit FOR EACH ROW BEGIN IF NEW.VisitDate > CURRENT_DATE() THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Visit date cannot be in the future'; END IF; END//
CREATE TRIGGER check_visit_date_update BEFORE UPDATE ON Visit FOR EACH ROW BEGIN IF NEW.VisitDate > CURRENT_DATE() THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Visit date cannot be in the future'; END IF; END//
DELIMITER ;
SHOW TABLES;

-- Set3, Task3
USE HospitalDB;
ALTER TABLE Patient ADD insurance_id VARCHAR(30);
DESC Patient;
RENAME TABLE Billing TO HospitalBilling;
SHOW TABLES;
ALTER TABLE Visit DROP CHECK chk_visit_status;
SHOW CREATE TABLE Visit;

-- Set3, Task4
USE HospitalDB;
INSERT INTO Patient (PatientName,Address,Phone,insurance_id) VALUES ('Raj','Kolhapur','9876500011','INS101'),('Priya','Pune','9876500012','INS102'),('Amit','Mumbai','9876500013','INS103'),('Sneha','Sangli','9876500014','INS104'),('Rahul','Satara','9876500015','INS105');
INSERT INTO Department (DepartmentName) VALUES ('Cardiology'),('Neurology'),('Orthopedics');
INSERT INTO Doctor (DoctorName,DepartmentID) VALUES ('Dr. Sharma',1),('Dr. Patil',2),('Dr. Mehta',3);
INSERT INTO Visit (PatientID,DoctorID,VisitDate,Diagnosis,Prescription,Notes,Status) VALUES (1,1,'2026-10-05','Heart Pain','Medicine A','Regular checkup','Open'),(2,2,'2026-10-12','Migraine','Medicine B','Headache treatment','Closed'),(3,1,'2026-11-08','Blood Pressure','Medicine C','BP monitoring','Open'),(4,3,'2026-11-15','Knee Pain','Medicine D','Joint examination','Open'),(5,2,'2026-12-01','Headache','Medicine E','General consultation','Closed');
INSERT INTO HospitalBilling (VisitID,BillAmount) VALUES (1,2500),(2,1500),(3,3000),(4,4000),(5,1000);
SELECT * FROM Patient;
SELECT * FROM Department;
SELECT * FROM Doctor;
SELECT * FROM Visit;
SELECT * FROM HospitalBilling;
UPDATE Patient SET Address='Pune' WHERE PatientID=1;
SELECT * FROM Patient WHERE PatientID=1;
UPDATE Visit SET Status='Closed' WHERE VisitID=1;
SELECT * FROM Visit WHERE VisitID=1;
DELETE FROM HospitalBilling WHERE BillID=5;
SELECT * FROM HospitalBilling;
SELECT Patient.PatientID,Patient.PatientName,Visit.VisitDate,Visit.Diagnosis FROM Patient JOIN Visit ON Patient.PatientID=Visit.PatientID WHERE Visit.VisitDate BETWEEN '2026-11-01' AND '2026-11-30';
SELECT Doctor.DoctorID,Doctor.DoctorName,Department.DepartmentName FROM Doctor JOIN Department ON Doctor.DepartmentID=Department.DepartmentID WHERE Department.DepartmentName LIKE '%Cardio%';