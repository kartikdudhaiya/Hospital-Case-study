CREATE DATABASE case_study2;
USE case_study2;

-- ========================
-- Physician
-- ========================
CREATE TABLE Physician (
    EmployeeID INT PRIMARY KEY AUTO_INCREMENT,
    pName VARCHAR(50) NOT NULL,
    Positions VARCHAR(50) NOT NULL,
    SSN INT NOT NULL
);

INSERT INTO Physician VALUES
(1,'John Dorian','Staff Internist',111111111),
(2,'Elliot Reid','Attending Physician',222222222),
(3,'Christopher Turk','Surgical Attending Physician',333333333),
(4,'Percival Cox','Senior Attending Physician',444444444),
(5,'Bob Kelso','Head Chief of Medicine',555555555),
(6,'Todd Quinlan','Surgical Attending Physician',666666666),
(7,'John Wen','Surgical Attending Physician',777777777),
(8,'Keith Dudemeister','MD Resident',888888888),
(9,'Molly Clock','Attending Psychiatrist',999999999);

-- ========================
-- Department
-- ========================
CREATE TABLE Department (
    DepartmentID INT PRIMARY KEY AUTO_INCREMENT,
    dName VARCHAR(50) NOT NULL,
    Head INT,
    FOREIGN KEY (Head) REFERENCES Physician(EmployeeID)
);

INSERT INTO Department(dName,Head) VALUES
('General Medicine',4),
('Surgery',7),
('Psychiatry',9);

-- ========================
-- Affiliated_With
-- ========================
CREATE TABLE Affiliated_With (
    Physician INT,
    Department INT,
    PrimaryAffiliation BOOLEAN NOT NULL,
    FOREIGN KEY (Physician) REFERENCES Physician(EmployeeID),
    FOREIGN KEY (Department) REFERENCES Department(DepartmentID)
);

INSERT INTO Affiliated_With VALUES
(1,1,TRUE),
(2,1,FALSE),
(3,1,TRUE),
(3,2,FALSE),
(4,1,TRUE),
(5,1,FALSE),
(6,2,TRUE),
(7,1,TRUE),
(7,2,TRUE),
(8,1,FALSE),
(9,3,FALSE);

-- ========================
-- Procedures (FIXED)
-- ========================
CREATE TABLE Procedures (
    pCode INT PRIMARY KEY AUTO_INCREMENT,
    prName VARCHAR(30),
    Cost BIGINT
);

-- ❌ Removed auto_increment = 101100 (this caused FK mismatch)
-- So pCode will now be 1,2,3,4,5,6,7

INSERT INTO Procedures (prName,Cost) VALUES
('Reverse Rhinopodoplasty',15000),
('Obtuse Pyloric Recombobulation',37500),
('Folded Demiophtalmectomy',45000),
('Complete Walletectomy',100000),
('Obfuscated Dermogastrotomy',48990),
('Reversible Pancreomyoplasty',56000),
('Follicular Demiectomy',25000);

-- ========================
-- Trained_In (FIXED)
-- ========================
CREATE TABLE Trained_In (
    Physician INT,
    Treatment INT,
    CertificationDate DATETIME,
    CertificationExpires DATETIME,
    PRIMARY KEY (Physician, Treatment),
    FOREIGN KEY (Physician) REFERENCES Physician(EmployeeID),
    FOREIGN KEY (Treatment) REFERENCES Procedures(pCode)
);

INSERT INTO Trained_In VALUES
(3,1,'2008-01-01','2008-12-31'),
(3,2,'2008-01-01','2008-12-31'),
(3,5,'2008-01-01','2008-12-31'),
(3,6,'2008-01-01','2008-12-31'),
(3,7,'2008-01-01','2008-12-31'),
(6,2,'2008-01-01','2008-12-31'),
(6,5,'2007-01-01','2007-12-31'),
(6,6,'2008-01-01','2008-12-31'),
(7,1,'2008-01-01','2008-12-31'),
(7,2,'2008-01-01','2008-12-31'),
(7,3,'2008-01-01','2008-12-31'),
(7,4,'2008-01-01','2008-12-31'),
(7,5,'2008-01-01','2008-12-31'),
(7,6,'2008-01-01','2008-12-31'),
(7,7,'2008-01-01','2008-12-31');

-- ========================
-- Blocks
-- ========================
CREATE TABLE Blocks (
    Floor INT NOT NULL,
    bCode INT NOT NULL,
    PRIMARY KEY(Floor, bCode)
);

INSERT INTO Blocks VALUES
(1,1),(1,2),(1,3),
(2,1),(2,2),(2,3),
(3,1),(3,2),(3,3),
(4,1),(4,2),(4,3);  -- ✅ FIXED (added 4,2)

-- ========================
-- Room (FIXED FK)
-- ========================
CREATE TABLE Room (
    rNumber INT NOT NULL,
    rType VARCHAR(50) NOT NULL,
    BlockFloor INT NOT NULL,
    BlockCode INT NOT NULL,
    Unavailable BOOLEAN NOT NULL,
    PRIMARY KEY(rNumber),
    FOREIGN KEY (BlockFloor, BlockCode)
        REFERENCES Blocks(Floor, bCode)
);

INSERT INTO Room (rNumber, rType, BlockFloor, BlockCode, Unavailable) VALUES
(101, 'General Ward', 1, 1, FALSE),
(102, 'ICU', 1, 1, TRUE),
(103, 'Private', 1, 1, FALSE),

(201, 'General Ward', 2, 1, FALSE),
(202, 'ICU', 2, 1, TRUE),
(203, 'Private', 2, 1, FALSE),

(211, 'General Ward', 2, 2, FALSE),
(212, 'ICU', 2, 2, TRUE),
(213, 'Private', 2, 2, FALSE),

(301, 'General Ward', 3, 1, FALSE),
(302, 'ICU', 3, 1, TRUE),

(401, 'Private', 4, 3, FALSE),
(402, 'General Ward', 4, 3, FALSE),
(403, 'ICU', 4, 3, TRUE);

CREATE TABLE Patient (
    SSN INT PRIMARY KEY,
    paNames VARCHAR(50) NOT NULL,
    Address VARCHAR(100) NOT NULL,
    Phone VARCHAR(13) UNIQUE,
    InsuranceID INT UNIQUE AUTO_INCREMENT,
    PCP INT NOT NULL,
    FOREIGN KEY (PCP) REFERENCES Physician(EmployeeID)
);

INSERT INTO Patient VALUES
(100000001,'John Smith','42 Foobar Lane','555-0256',68476213,1),
(100000002,'Grace Ritchie','37 Snafu Drive','555-0512',36546321,2),
(100000003,'Random J. Patient','101 Omgbbq Street','555-1204',65465421,2),
(100000004,'Dennis Doe','1100 Foobaz Avenue','555-2048',68421879,3);

CREATE TABLE Appointment (
    AppointmentID INT PRIMARY KEY NOT NULL,
    Patient INT NOT NULL,
    PrepNurse INT,
    Physician INT NOT NULL,
    aStart DATETIME NOT NULL,
    aEnd DATETIME NOT NULL,
    ExaminationRoom VARCHAR(50) NOT NULL,
    FOREIGN KEY (Patient) REFERENCES Patient(SSN),
    FOREIGN KEY (PrepNurse) REFERENCES Nurse(EmployeeID),
    FOREIGN KEY (Physician) REFERENCES Physician(EmployeeID)
);

INSERT INTO Appointment VALUES
(13216584,100000001,101,1,'2008-04-24 10:00','2008-04-24 11:00','A'),
(26548913,100000002,101,2,'2008-04-24 10:00','2008-04-24 11:00','B'),
(36549879,100000001,102,1,'2008-04-25 10:00','2008-04-25 11:00','A'),
(46846589,100000004,103,4,'2008-04-25 10:00','2008-04-25 11:00','B'),
(59871321,100000004,NULL,4,'2008-04-26 10:00','2008-04-26 11:00','C'),
(69879231,100000003,103,2,'2008-04-26 11:00','2008-04-26 12:00','C'),
(76983231,100000001,NULL,3,'2008-04-26 12:00','2008-04-26 13:00','C'),
(86213939,100000004,102,9,'2008-04-27 10:00','2008-04-27 11:00','A'),
(93216548,100000002,101,2,'2008-04-27 10:00','2008-04-27 11:00','B');

CREATE TABLE Nurse (
    EmployeeID INT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    Position VARCHAR(50) NOT NULL,
    Registered BOOLEAN NOT NULL,
    SSN INT NOT NULL
);

INSERT INTO Nurse VALUES
(101,'Carla Espinosa','Head Nurse',1,111111110),
(102,'Laverne Roberts','Nurse',1,222222220),
(103,'Paul Flowers','Nurse',0,333333330);


-- Your room insert statements will now work correctly



-- Task Questions

-- 1 From the following table, write a SQL query to find out which nurse have not yet been registered. Return all the fields of nurse table
-- A1 
select * from Physician;
-- A1.1 
select * from nurse;

-- 2 From the following table, write a SQL query to identify the nurse in charge of each department. Return nurse name as "name", Position as "Position".
-- A2
select pNAme as "Name" , Positions from Physician;
-- A2.1
select * from nurse;

-- 3 From  the following tables, write a SQL query to identify the physicians who are the department heads. Return Department name as "Department" and Physician name as "Physician".
-- A3 
SELECT  d.dName AS Department, p.pName AS Physician FROM Department d JOIN Physician p ON d.Head = p.EmployeeID;

-- 4 From the following tables, write a SQL query to count the number of patients who scheduled an appointment with at least one physician. Return count as "Number of patients taken at least on appointment".
-- A4
SELECT COUNT(DISTINCT Patient) AS "Number of patients taken at least on appointment" FROM Appointment;

-- 5 From the following table, write a SQL query to locate the floor and block where room number 212 is located. Return block floor as "Floor" and block code as "Block". From the following table, write a SQL query to count the number availabe rooms. Return count as "Number of availabe rooms".
-- A5
select BlockFloor as Floor, BlockCode as bCode from Room where rNumber = 212;
SELECT  COUNT(*) AS "Number of available rooms" FROM Room;

-- 6 From the following table, write a SQL query to count the number of unavailaberools. return count  as "Number of unavailabe rooms".
-- A6
SELECT 
    COUNT(*) AS "Number of unavailable rooms"
FROM Room
WHERE Unavailable = TRUE;

-- 7 From the following tables, write a SQL query to identify the physician and the department with which he or she is alliliated. Return Physician name as "Physician"' and department name as  "Department".
-- A7

select d.dName as Department, p.pName as Physician from Physician p JOIN Affiliated_With a 
    ON p.EmployeeID = a.Physician
JOIN Department d 
    ON a.Department = d.DepartmentID;
    
-- 8 From the following table, write a SQL query to find those physicians who have recieved special training. Return Physician name as "Physician", treatment procedure name as "Treatment".
-- A8
SELECT 
    "p.pName" AS `Physician`,
    "pr.Name" AS `Treatment`
FROM Physician p
JOIN Trained_In t 
    ON p.EmployeeID = t.Physician
JOIN `Procedures` pr
    ON t.Treatment = "pr.Code";
    
-- 9 From the following tables, write a SQL query to find those physicians who are yet to be affiliated. Return Physician name as "Physician", Position and department as "Department".
-- A9

SELECT 
    p.pName AS `Physician`,
    p.Positions AS `Position`,
    d.dName AS `Department`
FROM Physician p
LEFT JOIN Affiliated_With a 
    ON p.EmployeeID = a.Physician
LEFT JOIN Department d 
    ON a.Department = d.DepartmentID
WHERE a.Physician IS NULL;

-- 10 From the following tables, write  a SQL query to identify physicians who are not specialist. Return Physician name as  "Physician", position as "Designation".
-- A10
SELECT 
    pName AS 'Physician',
    Positions AS 'Designation'
FROM Physician
WHERE Positions <> 'Specialist';

-- 11 From the following tables, write a SQL query to identify the patients and the number of physicians with whom they have scheduled appointments. Return Patient name as "Patient", address as "Address" and Physician name as "Physician".
-- A11  

select p.panames, p1.pname, p.phone, p.address from appointment a 
join patient p on a.patient = p.ssn 
join physician p1 on p1.employeeid = a.physician;

select * from patient;
select * from appointment;
select * from physician;

-- 12 From the following tables, write a SQL query to identify the patients and the number of physicians with whom they have scheduled appointments. Return Patient name as "Patient", number of Physicians as "Appointment for No. of Physicians".
-- A12 

SELECT 
    p.paNames AS "Patient",
    COUNT(a.Physician) AS "Appointment for No. of Physicians"
FROM Patient p
JOIN Appointment a
ON p.SSN = a.Patient
GROUP BY p.paNames;

-- 13 From the following tables, write a SQL query to count the number of unique patients who have been scheduled for examination room 'C'. Return unique patients as "No. of patients got appointment for room C".
-- A13 
select * from appointment;
select count(patient) from appointment where examinationroom is not null;

-- 14 From the following tables, write a SQL query to find the names of the patients and the room number where they need to be treated. Return patient name as "Patient", examination room as "Room No.", and starting date time as Date "Date and Time of appointment".
-- A14

SELECT 
    p.paNames AS "Patient",
    a.ExaminationRoom AS "Room No.",
    a.aStart AS "Date and Time of appointment"
FROM Patient p
JOIN Appointment a
ON p.SSN = a.Patient;

-- 15 From the following tables, write a SQL query to identify the nurses and the room in which they will assist the physicians. Return nurse Name as "Name of the Nurse" and examination room as "Room No.".
-- A15

SELECT 
    n.Name AS "Name of the Nurse",
    a.ExaminationRoom AS "Room No."
FROM Nurse n
JOIN Appointment a
ON n.EmployeeID= a.PrepNurse;

-- 16 From the following tables, write a SQL query to locste the patients who attended the appointment on the 25th of April at 10 a.m. Return Name of the patient, Name of the Nurse assisting the physician, Physician Name as "Name of the physician", examination room as "Room No.", schedule date and approximate time to meet the physician.
-- A16

SELECT 
    p.paNames AS "Name of the patient",
    n.Name AS "Name of the Nurse assisting the physician",
    ph.pName AS "Name of the physician",
    a.ExaminationRoom AS "Room No.",
    a.aStart AS "Schedule date and approximate time"
FROM Appointment a
JOIN Patient p 
    ON p.SSN = a.Patient
LEFT JOIN Nurse n 
    ON n.EmployeeID = a.PrepNurse
JOIN Physician ph 
    ON ph.EmployeeID = a.Physician
WHERE DATE(a.aStart) = '2026-04-25'
AND TIME(a.aStart) = '10:00:00';

-- 17 From the following tables, write a SQL query to identify those patients and their physicians who do not require any nursing assistance. Return Name of the patient as "Name of the patient", Name of the Physician as "Name of the physician" and examination room as "Room No.".
-- A17
SELECT 
    p.paNames AS "Name of the patient",
    ph.pName AS "Name of the physician",
    a.ExaminationRoom AS "Room No."
FROM Appointment a
JOIN Patient p 
    ON p.SSN = a.Patient
JOIN Physician ph 
    ON ph.EmployeeID = a.Physician
WHERE a.PrepNurse IS NULL;

-- 18 From the following tables. write a SQL query to locate the patients' treating physicians and medications. Return Patient name as "Patient", Physician name as "Physician"' Medication name as "Medication".
-- A18

SELECT 
    p.paNames AS "Patient",
    ph.pName AS "Physician",
    pr.prName AS "Medication"
FROM Patient p
JOIN Appointment a 
    ON p.SSN = a.Patient
JOIN Physician ph 
    ON ph.EmployeeID = a.Physician
JOIN Procedures pr;

-- 19 From the following tables, write a SQL query to identify patients who have made an advanced appointment. Return Patient name as "Patient", Physician name as "Physician" and Medication name as "Medication".
-- A19

SELECT 
    p.paNames AS "Patient",
    ph.pName AS "Physician",
    pr.prName AS "Medication"
FROM appointment a
JOIN patient p
    ON p.SSN = a.Patient
JOIN physician ph
    ON ph.EmployeeID = a.Physician
JOIN procedures pr
WHERE a.aStart > NOW();

-- 20 From the following tables, write a SQL query to find those patients who have made an advanced appointment. Return Patient name as "Patient", Physicia name as "Physician" and Medication name as "Medication".
-- A20

SELECT 
    p.paNames AS "Patient",
    ph.pName AS "Physician",
    pr.prName AS "Medication"
FROM appointment a
JOIN patient p 
    ON p.SSN = a.Patient
JOIN physician ph 
    ON ph.EmployeeID = a.Physician
JOIN procedures pr
WHERE a.aEnd > a.aStart;


-- 21 From the following table, write a SQL query to count the number of availabe rooms in each block. Sort the result-set on ID of the block. Return ID of the block as "Block", count number of availabe rooms as "Number of availabe rooms".
-- A21 
SELECT 
    BlockCode AS "Block",
    COUNT(rNumber) AS "Number of available rooms"
FROM Room
WHERE Unavailable = 0
GROUP BY BlockCode
ORDER BY BlockCode;

-- 22 From the following table, write a SQL query to count the number of available rooms in each floor. Sort the result-set on block floor. Return floor ID as "Floor" and count the number of availabe rooms as "Number of availabe rooms".
-- A22 
SELECT 
    BlockFloor AS "Floor",
    COUNT(rNumber) AS "Number of available rooms"
FROM Room
WHERE Unavailable = 0
GROUP BY BlockFloor
ORDER BY BlockFloor;

-- 23 From the following table, write a SQL query to count the number of availabe rooms for each floor in each block. Sort the result-set on floor ID, ID of the block. Return the floor ID as "Floor",ID of the block as "Block", and number of availabe rooms as "Number of availabe rooms".
-- A23 
SELECT 
    BlockFloor AS "Floor",
    BlockCode AS "Block",
    COUNT(rNumber) AS "Number of available rooms"
FROM Room
WHERE Unavailable = 0
GROUP BY BlockFloor, BlockCode
ORDER BY BlockFloor, BlockCode;

-- 24 From the following tables, write a SQL query to count the number of rooms that are unavailabe in each block and on each floor. Sort the result -set on block floor, block code. Return the floor ID as "Floor", block ID as "Block", and number of unavailabe as "number of unavailabe rooms".
-- A24
SELECT 
    BlockFloor AS "Floor",
    BlockCode AS "Block",
    COUNT(rNumber) AS "number of unavailable rooms"
FROM Room
WHERE Unavailable = 1
GROUP BY BlockFloor, BlockCode
ORDER BY BlockFloor, BlockCode;
-- 25 From the following tables, write a SQL query to find the floor where the maximum number of rooms are availabe. Return floor ID as "Floor, count "Number of availabe rooms".
-- A25 
SELECT 
    BlockFloor AS "Floor",
    COUNT(rNumber) AS "Number of available rooms"
FROM Room
WHERE Unavailable = 0
GROUP BY BlockFloor
ORDER BY COUNT(rNumber) DESC
LIMIT 1;

-- 26 From the following tables, write a SQL query to locate the floor with the minimum number of availabe rooms. Return floor ID as "Floor",Number of availabe rooms.
-- A26

SELECT 
    BlockFloor AS "Floor",
    COUNT(rNumber) AS "Number of available rooms"
FROM Room
WHERE Unavailable = 0
GROUP BY BlockFloor
ORDER BY COUNT(rNumber) ASC
LIMIT 1;

-- 27 From the following tables, write a SQL query to find the name of the patients, their block, floor, and room number where they admitted.
-- A27

SELECT 
    p.paNames AS "Patient",
    r.BlockCode AS "Block",
    r.BlockFloor AS "Floor",
    r.rNumber AS "Room Number"
FROM Patient p
JOIN Appointment a
ON p.SSN = a.Patient
JOIN Room r
ON CAST(a.ExaminationRoom AS UNSIGNED) = r.rNumber;

-- 28 From the following tables, write a SQL query to locate the nurses and the block where they are scheduled to attend the on-call patients.Return Nurse Name as "Nurse", Block code as "Block".
-- A28

SELECT 
    p.paNames AS "Patient",
    r.BlockCode AS "Block",
    r.BlockFloor AS "Floor",
    r.rNumber AS "Room Number"
FROM Patient p
JOIN Appointment a 
ON p.SSN = a.Patient
JOIN Room r
ON CAST(a.ExaminationRoom AS UNSIGNED) = r.rNumber;

-- 29 From the following tables, write a SQL query to get
-- a) name of the patient,
-- b) name of the physician who is treating him or her,
-- c) name of the nurse who is attending him or her,
-- d) which treatment is going on the patient,
-- e) the date of release,
-- f) in which room the patient has admitted and which floor and block the room belongs to respectively.
-- A29
SELECT 
    p.paNames AS "Patient",
    ph.pName AS "Physician",
    n.Name AS "Nurse",
    pr.prName AS "Treatment",
    a.aEnd AS "Release Date",
    r.rNumber AS "Room",
    r.BlockFloor AS "Floor",
    r.BlockCode AS "Block"
FROM patient p
JOIN appointment a 
    ON p.SSN = a.Patient
JOIN physician ph 
    ON a.Physician = ph.EmployeeID
JOIN nurse n 
    ON a.PrepNurse = n.EmployeeID
JOIN room r 
    ON CAST(a.ExaminationRoom AS UNSIGNED) = r.rNumber
JOIN procedures pr;

-- 30 From the floowing tables, write a SQL query to find all physicians who have performed a medical procedure but are not certified to do so. Return Physician name as "Physician".
-- A30

SELECT DISTINCT 
    ph.pName AS "Physician"
FROM physician ph
JOIN appointment a
    ON ph.EmployeeID = a.Physician
WHERE ph.EmployeeID NOT IN (
    SELECT Physician 
    FROM trained_in
);

-- 31 From the following tables, write a SQL query to find all physicians, their procedures, the date when the procedure was performed, but the physicians are not certified to perform that procedure. Return Physician Name as "Physician", Procedure Name as "Procedure", date, and  Patient. Name as "Patient".
-- A31

SELECT 
    ph.pName AS "Physician",
    pr.prName AS "Procedure",
    ap.aStart AS "Date",
    pa.paNames AS "Patient"
FROM physician ph
JOIN appointment ap 
    ON ph.EmployeeID = ap.Physician
JOIN patient pa 
    ON pa.SSN = ap.Patient
JOIN procedures pr
LEFT JOIN trained_in ti 
    ON ti.Physician = ph.EmployeeID 
    AND ti.Treatment = pr.pCode
WHERE ti.Physician IS NULL;

-- 32 From the following table, write a SQL query to find all physicians who completed a medical procedure with certificate after the expiration date of their license.Return Physician Name as "Physician", Position as "Position".
-- A32

SELECT 
    ph.pName AS "Physician",
    ph.Positions AS "Position"
FROM physician ph
JOIN trained_in ti
    ON ph.EmployeeID = ti.Physician
WHERE ti.CertificationDate > ti.CertificationExpires;

-- 33 From the following table, write a SQL query to find all physicians who have completed medical procedures with certification after their certificates expires.Return Physician Name as "Physician"' Position as "Position", Procedure Name as "Procedure", Date of Procedure as "Date of Procedure", Patient Name as "Patient", and expiry date of certification as "Expiry Date of Certificate".
-- A33
SELECT 
    ph.pName AS "Physician",
    ph.Positions AS "Position",
    pr.prName AS "Procedure",
    ap.aStart AS "Date of Procedure",
    pa.paNames AS "Patient",
    ti.CertificationExpires AS "Expiry Date of Certificate"
FROM appointment ap
JOIN physician ph 
    ON ph.EmployeeID = ap.Physician
JOIN patient pa 
    ON pa.SSN = ap.Patient
JOIN trained_in ti 
    ON ti.Physician = ph.EmployeeID
JOIN procedures pr 
    ON pr.pCode = ti.Treatment
WHERE ap.aStart > ti.CertificationExpires;

-- 34 From the following table , write a SQL query to find out, which nurses have been on call for room 122 in the past. Return name of the nurses.
-- A34

SELECT DISTINCT 
    n.Name AS "Nurse"
FROM nurse n
JOIN blocks b 
    ON n.EmployeeID = b.bCode
JOIN room r
    ON r.BlockFloor = b.Floor 
    AND r.BlockCode = b.bCode
WHERE r.rNumber = 122;

-- 35 From the following table, write a SQL query to determine which patients have been prescribed medication by their primary care physician. Return Patient name as "Patient", ad Physician Name as "Physician".
-- A35

-- 36 From the following table, write a SQL query to find those patients who have undergone a procedure costing more than $5000, as well as the name of the physician who has provided primary care, should be identified. Return name of the patient as "Patient", name of the physician as "Primary Physician", and cost for the procedure as "Procedure Cost".
-- A36

-- 37 From the following table, write a SQL query to find those patients with at least two appointments in which the nurse who prepared the appointment was a registered nurse and the physician who provided primary care should be identified. Return Patient name as "Patient", Physician name as "Primnary Physician", and Nurse Name as "Nurse".
-- A37

-- 38 From the following table, write a SQL query to identify those patients whose primary care is provided by a physician who is not the head of any department. Return Patient name as "Patient", Physician Name as "Primary care Physician".
-- A38