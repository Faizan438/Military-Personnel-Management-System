CREATE DATABASE mpms;
GO

USE mpms;
GO



CREATE TABLE RankTable (
    rank_id INT PRIMARY KEY IDENTITY(1,1),
    rank_name VARCHAR(50) NOT NULL,
    salary DECIMAL(10,2) NOT NULL
);
GO


CREATE TABLE UnitTable (
    unit_id INT PRIMARY KEY IDENTITY(1,1),
    unit_name VARCHAR(100) NOT NULL,
    location VARCHAR(100) NOT NULL
);
GO

CREATE TABLE Personnel (
    personnel_id INT PRIMARY KEY IDENTITY(1,1),
    name VARCHAR(100) NOT NULL,
    age INT CHECK(age >= 18),
    gender VARCHAR(10),
    rank_id INT,
    unit_id INT,

    FOREIGN KEY (rank_id) REFERENCES RankTable(rank_id),
    FOREIGN KEY (unit_id) REFERENCES UnitTable(unit_id)
);
GO



CREATE TABLE Mission (
    mission_id INT PRIMARY KEY IDENTITY(1,1),
    mission_name VARCHAR(100) NOT NULL,
    location VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE
);
GO



CREATE TABLE Assignment (
    assignment_id INT PRIMARY KEY IDENTITY(1,1),
    personnel_id INT,
    mission_id INT,
    role VARCHAR(50),

    FOREIGN KEY (personnel_id) REFERENCES Personnel(personnel_id),
    FOREIGN KEY (mission_id) REFERENCES Mission(mission_id)
);
GO


GO

CREATE OR ALTER TRIGGER trg_PreventDeletePersonnel
ON Personnel
INSTEAD OF DELETE
AS
BEGIN
    IF EXISTS (
        SELECT 1
        FROM Assignment a
        JOIN deleted d ON a.personnel_id = d.personnel_id
    )
    BEGIN
        RAISERROR('Cannot delete personnel assigned to a mission.', 16, 1);
        ROLLBACK TRANSACTION;
    END
    ELSE
    BEGIN
        DELETE FROM Personnel
        WHERE personnel_id IN (SELECT personnel_id FROM deleted);
    END
END;
GO



INSERT INTO RankTable (rank_name, salary)
VALUES
('Lieutenant', 50000),
('Captain', 70000),
('Major', 90000);
GO



INSERT INTO UnitTable (unit_name, location)
VALUES
('Alpha Unit', 'Lahore'),
('Bravo Unit', 'Karachi'),
('Charlie Unit', 'Islamabad');
GO




INSERT INTO Personnel (name, age, gender, rank_id, unit_id)
VALUES
('Ali Khan', 30, 'Male', 1, 1),
('Sara Ahmed', 28, 'Female', 2, 2),
('Usman Tariq', 26, 'Male', 1, 1),
('Ayesha Malik', 27, 'Female', 2, 2),
('Bilal Hussain', 32, 'Male', 3, 1),
('Hina Noor', 29, 'Female', 1, 3),
('Zain Ali', 24, 'Male', 1, 1),
('Fatima Zahra', 31, 'Female', 2, 2),
('Omar Farooq', 35, 'Male', 3, 3),
('Sana Khan', 28, 'Female', 2, 2);
GO



INSERT INTO Mission (mission_name, location, start_date, end_date)
VALUES
('Border Security', 'Kashmir', '2026-01-10', '2026-02-15'),
('Rescue Operation', 'Karachi', '2026-03-01', '2026-03-20'),
('Peace Mission', 'Lahore', '2026-04-05', '2026-05-01');
GO


INSERT INTO Assignment (personnel_id, mission_id, role)
VALUES
(1, 1, 'Team Leader'),
(2, 2, 'Medical Officer'),
(3, 1, 'Security Officer'),
(4, 3, 'Communication Officer'),
(5, 2, 'Commander'),
(6, 3, 'Support Staff');
GO



SELECT * FROM RankTable;
SELECT * FROM UnitTable;
SELECT * FROM Personnel;
SELECT * FROM Mission;
SELECT * FROM Assignment;
GO


SELECT
    p.personnel_id,
    p.name,
    p.age,
    p.gender,
    r.rank_name,
    u.unit_name
FROM Personnel p
JOIN RankTable r
ON p.rank_id = r.rank_id
JOIN UnitTable u
ON p.unit_id = u.unit_id;
GO



SELECT
    p.name AS Personnel_Name,
    m.mission_name,
    a.role
FROM Assignment a
JOIN Personnel p
ON a.personnel_id = p.personnel_id
JOIN Mission m
ON a.mission_id = m.mission_id;
GO





SELECT
    u.unit_name,
    COUNT(p.personnel_id) AS Total_Personnel
FROM Personnel p
JOIN UnitTable u
ON p.unit_id = u.unit_id
GROUP BY u.unit_name;
GO




UPDATE Personnel
SET age = 31
WHERE personnel_id = 1;
GO



DELETE FROM Assignment
WHERE personnel_id = 6;

DELETE FROM Personnel
WHERE personnel_id = 6;
GO



SELECT * FROM Personnel;
GO





