USE BUC_Hospital;

-- ==========================================
-- Data Modification (ALTER, UPDATE, DELETE)
-- ==========================================

-- 1. Add a new column (Email) to Patients
ALTER TABLE Patients ADD Email VARCHAR(100);

-- 2. Update a staff member's salary
UPDATE Staff
SET Salary = 22500.00
WHERE StaffID = 104;

-- 3. Mark unpaid bill as Paid
UPDATE Bills
SET PaymentStatus = 'Paid'
WHERE BillID = 502;

-- 4. Delete visit with no diagnosis
DELETE FROM Visits
WHERE Diagnosis IS NULL;