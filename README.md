# MPMS — Military Personnel Management System

A relational database project built with **Microsoft SQL Server (T-SQL)** to manage military personnel, ranks, units, missions, and assignments.

---

## 📁 Project Structure

The database (`mpms`) consists of five interrelated tables:

| Table | Description |
|---|---|
| `RankTable` | Stores military ranks and their associated salaries |
| `UnitTable` | Stores unit names and their geographical locations |
| `Personnel` | Stores individual personnel records linked to a rank and unit |
| `Mission` | Stores mission details including location and date range |
| `Assignment` | Links personnel to missions with a specific role |

---

## 🗃️ Database Schema

### RankTable
| Column | Type | Description |
|---|---|---|
| `rank_id` | INT (PK) | Auto-incremented primary key |
| `rank_name` | VARCHAR(50) | Name of the rank (e.g., Captain) |
| `salary` | DECIMAL(10,2) | Monthly salary for the rank |

### UnitTable
| Column | Type | Description |
|---|---|---|
| `unit_id` | INT (PK) | Auto-incremented primary key |
| `unit_name` | VARCHAR(100) | Name of the unit (e.g., Alpha Unit) |
| `location` | VARCHAR(100) | City/region where the unit is based |

### Personnel
| Column | Type | Description |
|---|---|---|
| `personnel_id` | INT (PK) | Auto-incremented primary key |
| `name` | VARCHAR(100) | Full name of the personnel |
| `age` | INT | Age (must be ≥ 18) |
| `gender` | VARCHAR(10) | Gender |
| `rank_id` | INT (FK) | References `RankTable` |
| `unit_id` | INT (FK) | References `UnitTable` |

### Mission
| Column | Type | Description |
|---|---|---|
| `mission_id` | INT (PK) | Auto-incremented primary key |
| `mission_name` | VARCHAR(100) | Name of the mission |
| `location` | VARCHAR(100) | Location where the mission takes place |
| `start_date` | DATE | Mission start date |
| `end_date` | DATE | Mission end date |

### Assignment
| Column | Type | Description |
|---|---|---|
| `assignment_id` | INT (PK) | Auto-incremented primary key |
| `personnel_id` | INT (FK) | References `Personnel` |
| `mission_id` | INT (FK) | References `Mission` |
| `role` | VARCHAR(50) | Role of the personnel in that mission |

---

## 🔐 Trigger

### `trg_PreventDeletePersonnel`
An **INSTEAD OF DELETE** trigger on the `Personnel` table that:
- **Prevents deletion** of any personnel record that has an active assignment in the `Assignment` table.
- Raises an error: `Cannot delete personnel assigned to a mission.`
- Only allows deletion if the personnel has no linked assignments.

---

## 📊 Sample Data

- **3 Ranks:** Lieutenant (50,000), Captain (70,000), Major (90,000)
- **3 Units:** Alpha Unit (Lahore), Bravo Unit (Karachi), Charlie Unit (Islamabad)
- **10 Personnel** across different ranks and units
- **3 Missions:** Border Security, Rescue Operation, Peace Mission
- **6 Assignments** linking personnel to missions with specific roles

---

## 🔍 Key Queries

### 1. Full Personnel Details (with Rank & Unit)
Joins `Personnel`, `RankTable`, and `UnitTable` to display complete personnel profiles.

### 2. Assignment Overview
Joins `Assignment`, `Personnel`, and `Mission` to show who is assigned to which mission and in what role.

### 3. Personnel Count Per Unit
Groups personnel by unit and counts the total members in each unit.

---

## ✏️ DML Operations Demonstrated

| Operation | Description |
|---|---|
| `UPDATE` | Updates the age of a specific personnel record |
| `DELETE` | Removes an assignment first, then safely deletes the personnel |

> **Note:** The deletion order matters — the assignment must be removed before the personnel record can be deleted, due to the foreign key constraint and the protective trigger.

---

## ▶️ How to Run

1. Open **SQL Server Management Studio (SSMS)** or **Azure Data Studio**.
2. Run the script `sql_project.sql` in full.
3. The script will:
   - Create the `mpms` database
   - Create all tables and the trigger
   - Insert sample data
   - Execute all SELECT, UPDATE, and DELETE queries

> ⚠️ Requires **SQL Server** (any recent edition). The `GO` batch separator and `IDENTITY` columns are T-SQL specific and will not work directly in MySQL or PostgreSQL.

---

## 🛠️ Technologies Used

- **Database:** Microsoft SQL Server
- **Language:** T-SQL (Transact-SQL)
- **Tool:** SQL Server Management Studio (SSMS)

---

## 👤 Author

Developed as an academic/demonstration project for managing military personnel data using a normalized relational database design.
