-- SET 2, TASK 1

CREATE DATABASE InsurancePremiumDB;
GO

USE InsurancePremiumDB;
GO

-- 1. Customers Table
CREATE TABLE Customers
(
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerName VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    City VARCHAR(50),
    AadhaarNumber VARCHAR(20),
    MedicalDetails VARCHAR(255)
);

-- 2. Agents Table
CREATE TABLE Agents
(
    AgentID INT IDENTITY(1,1) PRIMARY KEY,
    AgentName VARCHAR(100),
    Email VARCHAR(100)
);

-- 3. Policies Table
CREATE TABLE Policies
(
    PolicyID INT IDENTITY(1,1) PRIMARY KEY,
    PolicyNumber VARCHAR(20),
    CustomerID INT,
    AgentID INT,
    PremiumAmount DECIMAL(10,2),
    RenewalDate DATE,
    PremiumDueDate DATE,
    PolicyStatus VARCHAR(30),

    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (AgentID) REFERENCES Agents(AgentID)
);

-- 4. Claims Table
CREATE TABLE Claims
(
    ClaimID INT IDENTITY(1,1) PRIMARY KEY,
    PolicyID INT,
    ClaimStatus VARCHAR(30),

    FOREIGN KEY (PolicyID) REFERENCES Policies(PolicyID)
);

-- 5. Policy Audit Table
CREATE TABLE PolicyAudit
(
    AuditID INT IDENTITY(1,1) PRIMARY KEY,
    PolicyID INT,
    OldPremium DECIMAL(10,2),
    NewPremium DECIMAL(10,2),
    AuditDate DATETIME DEFAULT GETDATE(),
    Remarks VARCHAR(255),

    FOREIGN KEY (PolicyID) REFERENCES Policies(PolicyID)
);

-- 6. Status Log Table
CREATE TABLE StatusLog
(
    LogID INT IDENTITY(1,1) PRIMARY KEY,
    PolicyID INT,
    OldStatus VARCHAR(30),
    NewStatus VARCHAR(30),
    LogDate DATETIME DEFAULT GETDATE(),
    Remarks VARCHAR(255),

    FOREIGN KEY (PolicyID) REFERENCES Policies(PolicyID)
);

-- 7. Customer Communications Table
CREATE TABLE Communications
(
    CommunicationID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT,
    Subject VARCHAR(150),
    Message VARCHAR(500),
    ComplaintStatus VARCHAR(30),
    CommunicationDate DATETIME DEFAULT GETDATE(),

    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);
GO

-- Insert Customers
INSERT INTO Customers
(CustomerName, Email, Phone, City, AadhaarNumber, MedicalDetails)
VALUES
('Rahul Sharma', 'rahul@gmail.com', '9876500001', 'Pune', 'XXXX1111', 'Normal'),
('Priya Patil', 'priya@gmail.com', '9876500002', 'Mumbai', 'XXXX2222', 'Normal'),
('Amit Joshi', 'amit@gmail.com', '9876500003', 'Kolhapur', 'XXXX3333', 'Diabetes'),
('Sneha More', 'sneha@gmail.com', '9876500004', 'Pune', 'XXXX4444', 'Normal'),
('Neha Kulkarni', 'neha@gmail.com', '9876500005', 'Sangli', 'XXXX5555', 'Normal');

-- Insert Agents
INSERT INTO Agents (AgentName, Email)
VALUES
('Amit Desai', 'amit.agent@gmail.com'),
('Pooja Shah', 'pooja.agent@gmail.com'),
('Rohan Patil', 'rohan.agent@gmail.com');

-- Insert Policies
INSERT INTO Policies
(PolicyNumber, CustomerID, AgentID, PremiumAmount, RenewalDate, PremiumDueDate, PolicyStatus)
VALUES
('POL001', 1, 1, 12000, DATEADD(DAY, 10, GETDATE()), DATEADD(DAY, 10, GETDATE()), 'Active'),
('POL002', 2, 2, 15000, DATEADD(DAY, 20, GETDATE()), DATEADD(DAY, 20, GETDATE()), 'Active'),
('POL003', 3, 1, 18000, DATEADD(DAY, 5, GETDATE()), DATEADD(DAY, -5, GETDATE()), 'Active'),
('POL004', 4, 3, 10000, DATEADD(DAY, 45, GETDATE()), DATEADD(DAY, 45, GETDATE()), 'Active'),
('POL005', 5, 2, 14000, DATEADD(DAY, 15, GETDATE()), DATEADD(DAY, 15, GETDATE()), 'Active');

-- Insert Claims
INSERT INTO Claims (PolicyID, ClaimStatus)
VALUES
(1, 'Approved'),
(2, 'Pending'),
(3, 'Approved'),
(4, 'Rejected'),
(5, 'Approved');

-- Insert Customer Communications
INSERT INTO Communications
(CustomerID, Subject, Message, ComplaintStatus)
VALUES
(1, 'Premium Query', 'Need clarification about premium.', 'Unresolved'),
(2, 'Policy Renewal', 'Requesting renewal details.', 'Resolved'),
(3, 'Claim Complaint', 'Claim processing is delayed.', 'Unresolved'),
(4, 'Payment Issue', 'Payment confirmation required.', 'Resolved'),
(5, 'Policy Complaint', 'Need assistance with policy.', 'Unresolved');
GO

SELECT * FROM Customers;
SELECT * FROM Agents;
SELECT * FROM Policies;
SELECT * FROM Claims;
SELECT * FROM PolicyAudit;
SELECT * FROM StatusLog;
SELECT * FROM Communications;
GO

CREATE VIEW vw_policy_due
AS
SELECT
    p.PolicyID,
    p.PolicyNumber,
    c.CustomerName,
    c.Email,
    c.Phone,
    c.City,
    p.PremiumAmount,
    p.RenewalDate,
    p.PolicyStatus
FROM Policies p
INNER JOIN Customers c
    ON p.CustomerID = c.CustomerID
WHERE p.RenewalDate >= CAST(GETDATE() AS DATE)
  AND p.RenewalDate <= DATEADD(DAY, 30, CAST(GETDATE() AS DATE));
GO
SELECT * FROM vw_policy_due;
GO

