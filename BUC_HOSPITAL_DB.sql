-- ==========================================
-- Step 1: CREATE THE DATA BASE
-- ==========================================
CREATE DATABASE BUC_Hospital;

-- ==========================================
-- Step 2: CALL IT TO USE
-- ==========================================
USE BUC_Hospital;

-- 1. Departments Table (No Phone column, includes FloorNumber & ManagerID)
CREATE TABLE Departments (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(100) NOT NULL,
    FloorNumber INT NOT NULL CHECK (FloorNumber >= 0),
    ManagerID INT
);

-- 2. Staff Table (Doctors, Nurses, Cleaners)
CREATE TABLE Staff (
    StaffID INT PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    Role VARCHAR(30) NOT NULL CHECK (Role IN ('Doctor', 'Nurse', 'Cleaner')),
    Specialty VARCHAR(100),
    Salary DECIMAL(10,2) CHECK (Salary > 0),
    Phone VARCHAR(20),
    DeptID INT NOT NULL,
    FOREIGN KEY (DeptID) REFERENCES Departments(DeptID)
);

-- Link ManagerID in Departments to StaffID
ALTER TABLE Departments
ADD FOREIGN KEY (ManagerID) REFERENCES Staff(StaffID);

-- 3. Patients Table
CREATE TABLE Patients (
    PatientID INT PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    Gender VARCHAR(10),
    DateOfBirth DATE,
    City VARCHAR(50),
    Street VARCHAR(100),
    BloodType VARCHAR(5)
);

-- 4. Patient_Phones Table (Multi-valued)
CREATE TABLE Patient_Phones (
    PatientID INT,
    Phone VARCHAR(20),
    PRIMARY KEY (PatientID, Phone),
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID)
);

-- 5. Rooms Table (Numbered by Floor: (0xx = Ground), (1xx = Floor 1), (2xx = Floor 2)...)
CREATE TABLE Rooms (
    RoomID INT PRIMARY KEY,
    RoomNumber VARCHAR(10) NOT NULL,
    RoomType VARCHAR(50),
    Status VARCHAR(20) DEFAULT 'Available',
    DeptID INT NOT NULL,
    FOREIGN KEY (DeptID) REFERENCES Departments(DeptID)
);

-- 6. Visits Table
CREATE TABLE Visits (
    VisitID INT PRIMARY KEY,
    PatientID INT NOT NULL,
    StaffID INT NOT NULL,
    VisitDate DATE NOT NULL,
    Diagnosis VARCHAR(255),
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID),
    FOREIGN KEY (StaffID) REFERENCES Staff(StaffID)
);

-- 7. Bills Table (Only for rare paid services)
CREATE TABLE Bills (
    BillID INT PRIMARY KEY,
    PatientID INT NOT NULL,
    RoomID INT,
    Amount DECIMAL(10,2) CHECK (Amount > 0),
    PaymentStatus VARCHAR(20) DEFAULT 'Unpaid',
    BillDate DATE,
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID),
    FOREIGN KEY (RoomID) REFERENCES Rooms(RoomID)
);

-- ==========================================
-- INSERT DATA
-- ==========================================

-- 1. Insert Departments (ManagerID set to NULL, then updated after inserting Staff)
INSERT INTO Departments VALUES (1, 'Emergency', 0, NULL);
INSERT INTO Departments VALUES (2, 'Cardiology', 1, NULL);
INSERT INTO Departments VALUES (3, 'Orthopedics', 2, NULL);
INSERT INTO Departments VALUES (4, 'Pediatrics', 3, NULL);
INSERT INTO Departments VALUES (5, 'Neurology', 4, NULL);

-- 2. Insert Staff (Doctors, Nurses, Cleaners)
INSERT INTO Staff VALUES (101, 'Dr. Ahmed Hassan', 'Doctor', 'ER Specialist', 24000.00, '01011110001', 1);
INSERT INTO Staff VALUES (102, 'Dr. Mona Mahmoud', 'Doctor', 'Cardiologist', 30000.00, '01011110002', 2);
INSERT INTO Staff VALUES (103, 'Dr. Khaled Mostafa', 'Doctor', 'Orthopedic Surgeon', 28000.00, '01111110003', 3);
INSERT INTO Staff VALUES (104, 'Dr. Sara Ibrahim', 'Doctor', 'Pediatrician', 21000.00, '01211110004', 4);
INSERT INTO Staff VALUES (105, 'Dr. Huda Tarek', 'Doctor', 'Neurologist', 27000.00, '01511110005', 5);
INSERT INTO Staff VALUES (106, 'Dr. Youssef Adel', 'Doctor', 'Heart Surgeon', 33000.00, '01011110006', 2);
INSERT INTO Staff VALUES (107, 'Nadia Samir', 'Nurse', NULL, 9500.00, '01111110007', 1);
INSERT INTO Staff VALUES (108, 'Eman Fathy', 'Nurse', NULL, 9000.00, '01211110008', 2);
INSERT INTO Staff VALUES (109, 'Hossam Ali', 'Nurse', NULL, 8500.00, '01011110009', 3);
INSERT INTO Staff VALUES (110, 'Reham Magdy', 'Nurse', NULL, 8800.00, '01511110010', 4);
INSERT INTO Staff VALUES (111, 'Sayed Ragab', 'Cleaner', NULL, 5500.00, '01111110011', 1);
INSERT INTO Staff VALUES (112, 'Mahmoud Eid', 'Cleaner', NULL, 5200.00, '01211110012', 5);

-- Department Managers (Manages 1:1 Must Relationship)
UPDATE Departments SET ManagerID = 101 WHERE DeptID = 1;
UPDATE Departments SET ManagerID = 102 WHERE DeptID = 2;
UPDATE Departments SET ManagerID = 103 WHERE DeptID = 3;
UPDATE Departments SET ManagerID = 104 WHERE DeptID = 4;
UPDATE Departments SET ManagerID = 105 WHERE DeptID = 5;

-- 3. Insert Patients
INSERT INTO Patients VALUES (201, 'Mohamed Ali', 'Male', '1998-05-14', 'Badr', 'El-Gameaa St', 'A+');
INSERT INTO Patients VALUES (202, 'Nourhan Samir', 'Female', '2001-09-22', 'Cairo', 'Nasr City St 9', 'O+');
INSERT INTO Patients VALUES (203, 'Tarek Elsayed', 'Male', '1985-03-10', 'Sharqia', 'El-Galaa St', 'B+');
INSERT INTO Patients VALUES (204, 'Mariam Hesham', 'Female', '2005-11-30', 'Badr', 'District 2 St 5', 'AB+');
INSERT INTO Patients VALUES (205, 'Karim Gamal', 'Male', '1992-07-19', 'Cairo', 'Heliopolis St 12', 'O-');
INSERT INTO Patients VALUES (206, 'Fatma Reda', 'Female', '1979-01-25', 'Giza', 'Dokki St 4', 'A-');
INSERT INTO Patients VALUES (207, 'Hassan Wael', 'Male', '2015-06-08', 'Badr', 'District 1 St 3', 'B-');
INSERT INTO Patients VALUES (208, 'Dina Magdy', 'Female', '1995-12-03', 'Alexandria', 'Smouha St 8', 'O+');
INSERT INTO Patients VALUES (209, 'Mostafa Sherif', 'Male', '1988-08-17', 'Cairo', 'Maadi St 15', 'A+');
INSERT INTO Patients VALUES (210, 'Rana Yasser', 'Female', '2003-04-12', 'Sharqia', 'El-Bahr St', NULL);

-- 4. Insert Patient_Phones >= 1
INSERT INTO Patient_Phones VALUES (201, '01090001111');
INSERT INTO Patient_Phones VALUES (201, '01290001112');
INSERT INTO Patient_Phones VALUES (202, '01190002222');
INSERT INTO Patient_Phones VALUES (203, '01290003333');
INSERT INTO Patient_Phones VALUES (203, '01090003334');
INSERT INTO Patient_Phones VALUES (204, '01590004444');
INSERT INTO Patient_Phones VALUES (205, '01090005555');
INSERT INTO Patient_Phones VALUES (206, '01190006666');
INSERT INTO Patient_Phones VALUES (206, '01590006667');
INSERT INTO Patient_Phones VALUES (207, '01290007777');
INSERT INTO Patient_Phones VALUES (208, '01590008888');
INSERT INTO Patient_Phones VALUES (209, '01090009999');
INSERT INTO Patient_Phones VALUES (210, '01190001010');

-- 5. Insert Rooms (Floor 0 -> 001, 002 | Floor 1 -> 101, 102 | Floor 2 -> 201, 219 | Floor 3 -> 301,305 | Floor 2 -> 401, 412)
INSERT INTO Rooms VALUES (301, '001', 'Emergency', 'Occupied', 1);
INSERT INTO Rooms VALUES (302, '002', 'Emergency', 'Available', 1);
INSERT INTO Rooms VALUES (303, '101', 'ICU', 'Occupied', 2);
INSERT INTO Rooms VALUES (304, '102', 'Private', 'Available', 2);
INSERT INTO Rooms VALUES (305, '201', 'Shared', 'Occupied', 3);
INSERT INTO Rooms VALUES (306, '202', 'Private', 'Available', 3);
INSERT INTO Rooms VALUES (307, '301', 'Shared', 'Available', 4);
INSERT INTO Rooms VALUES (308, '401', 'ICU', 'Available', 5);

-- 6. Insert Visits (Patients + Stuff)
INSERT INTO Visits VALUES (401, 201, 102, '2026-11-10', 'High Blood Pressure');
INSERT INTO Visits VALUES (402, 202, 103, '2026-11-12', 'Knee Sprain');
INSERT INTO Visits VALUES (403, 203, 106, '2026-11-15', 'Arrhythmia');
INSERT INTO Visits VALUES (404, 204, 105, '2026-11-18', 'Migraine');
INSERT INTO Visits VALUES (405, 205, 101, '2026-11-20', 'Minor Fracture');
INSERT INTO Visits VALUES (406, 205, 107, '2026-11-20', 'Wound Dressing');
INSERT INTO Visits VALUES (407, 206, 102, '2026-11-22', 'Chest Pain');
INSERT INTO Visits VALUES (408, 207, 104, '2026-11-25', 'Seasonal Flu');
INSERT INTO Visits VALUES (409, 208, 103, '2026-12-01', 'Back Pain');
INSERT INTO Visits VALUES (410, 209, 101, '2026-12-02', 'Food Poisoning');
INSERT INTO Visits VALUES (411, 201, 105, '2026-12-05', NULL);

-- 7. Insert Bills
INSERT INTO Bills VALUES (501, 203, 304, 3500.00, 'Paid', '2026-11-16');
INSERT INTO Bills VALUES (502, 205, NULL, 850.00, 'Unpaid', '2026-11-21');
INSERT INTO Bills VALUES (503, 206, 303, 5200.00, 'Paid', '2026-11-24');
