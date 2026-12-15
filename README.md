# BUC University Hospital Database (`BUC_Hospital`)

A relational database system designed and implemented in **Microsoft SQL Server (T-SQL)** for **Badr University in Cairo (BUC) University Hospital**, developed as the course project for **Database Systems (ELC 265)** at the Faculty of Engineering & Technology.

---

## Project Overview

`BUC_Hospital` models the daily operations of a university teaching hospital with realistic business rules and zero data redundancy:

- **University Care Billing Model:** Standard consultations are free of charge; billing (`Bills`) applies only to special or private services (e.g., private rooms, ICU, or specific procedures).
- **Floor-Based Room Numbering:** Hospital rooms are organized sequentially by floor and department (`001–002` for Ground Floor / Emergency, `101–102` for Floor 1 / Cardiology, `201–202` for Floor 2 / Orthopedics, etc.).
- **Unified Staff Management:** A single `Staff` entity manages **Doctors**, **Nurses**, and **Cleaners** using a `Role` constraint, with an optional `Specialty` attribute for doctors.
- **Normalized Visit Tracking:** The `Visits` table links `Patients` and `Staff` via foreign keys (`PatientID`, `StaffID`) to record visit dates and diagnoses without duplicating patient or staff information.

---

## Entity-Relationship Diagram (ERD)

The conceptual design follows **Chen Notation** and covers all core modeling concepts:
- **Total Participation (`Must` — Double Line):** e.g., every staff member and room must belong to a department; every visit must link a patient and a staff member.
- **Partial Participation (`Might` — Single Line):** e.g., not all patients receive bills; not all staff members examine patients directly.
- **Special Attributes:**
  - **Derived Attribute (Dashed Oval):** `Age` (dynamically calculated from `DateOfBirth` using `DATEDIFF`).
  - **Composite Attribute:** `Address` (decomposed into `City` and `Street`).
  - **Multi-Valued Attribute (Double Oval):** `Phone` (mapped to `Patient_Phones`).

> See `BUC_Hospital_ERD.pdf` in this repository for the full diagram and Chen Notation legend.

---

## Database Schema (7 Tables)

| Table Name | Primary Key | Foreign Keys | Description |
| :--- | :--- | :--- | :--- |
| **`Departments`** | `DeptID` | `ManagerID` → `Staff(StaffID)` | Hospital departments, floor numbers, and department heads. |
| **`Staff`** | `StaffID` | `DeptID` → `Departments(DeptID)` | Doctors, nurses, and cleaners with roles, specialties, and salaries. |
| **`Patients`** | `PatientID` | — | Registered patients with decomposed address (`City`, `Street`) and blood type. |
| **`Patient_Phones`** | `(PatientID, Phone)` | `PatientID` → `Patients(PatientID)` | Multi-valued phone numbers for patients. |
| **`Rooms`** | `RoomID` | `DeptID` → `Departments(DeptID)` | Floor-numbered rooms with type (`Emergency`, `ICU`, `Shared`, `Private`) and status. |
| **`Visits`** | `VisitID` | `PatientID` → `Patients`, `StaffID` → `Staff` | Patient examination and treatment records with dates and diagnoses. |
| **`Bills`** | `BillID` | `PatientID` → `Patients`, `RoomID` → `Rooms` | Rare paid service invoices (nullable `RoomID`). |

---

## SQL Features Implemented

- **DDL (`CREATE`, `ALTER`, `DROP`):** Table creation with `PRIMARY KEY`, `FOREIGN KEY`, `NOT NULL`, `DEFAULT`, and `CHECK` constraints, plus schema modifications (`ADD` / `DROP COLUMN`).
- **DML (`INSERT`, `UPDATE`, `DELETE`):** Populating realistic hospital data, updating staff salaries and bill statuses, and removing incomplete records.
- **Queries & Analytics:**
  - Filtering & sorting (`WHERE`, `BETWEEN`, `IN`, `LIKE`, `DISTINCT`, `ORDER BY`).
  - Aggregations (`COUNT`, `AVG`, `MAX`, `MIN`, `GROUP BY`, `HAVING`).
  - Multi-table `JOIN` queries (e.g., linking `Visits`, `Patients`, and `Staff`).
  - Nested **Subqueries** (e.g., finding patients who received free care with `NOT IN`).
  - Dynamic age calculation via `DATEDIFF(YEAR, DateOfBirth, GETDATE())`.

---

## How to Run

1. Open **SQL Server Management Studio (SSMS)** and connect to your local SQL Server instance.
2. Open the SQL script file (`BUC_Hospital.sql`).
3. **Step 1:** Highlight and execute `CREATE DATABASE BUC_Hospital;` first.
4. **Step 2:** Highlight and execute from `USE BUC_Hospital;` through the table creation and `INSERT` statements.
5. Refresh **Databases** in Object Explorer to view `BUC_Hospital` and its tables.
6. Run the modification (`ALTER`, `UPDATE`, `DELETE`) and `SELECT` query sections individually to inspect the results.

---

## Suggested Repository Structure

```text
BUC_Hospital/
├── README.md
├── BUC_Hospital.sql                # Database creation, sample data, and queries
├── BUC_Hospital_ERD.pdf            # Full Chen Notation ERD
└── BUC_Hospital_Presentation.pptx  # Project presentation slides
```

---

## Project Team

- **Ammar Yasser Abdelmonem** — `2024035793`
- **Omar Mohamed Shalaby** — `2024019299`
- **Omar Abdelhamid El-Oufi** — `2024034205`
- **Ahmed Mohamed Darwish** — `202402930`

*Faculty of Engineering & Technology — Badr University in Cairo (BUC)*
