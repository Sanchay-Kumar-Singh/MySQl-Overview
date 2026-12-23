-- ===============================
-- 1. CREATE DATABASE
-- ===============================
CREATE DATABASE CompanyDB;
USE CompanyDB;

-- ===============================
-- 2. CREATE TABLES
-- ===============================
CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    DeptID INT
);

CREATE TABLE Departments (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50)
);

-- ===============================
-- 3. INSERT DATA
-- ===============================
INSERT INTO Employees VALUES
(1, 'Alice', 101),
(2, 'Bob', 102),
(3, 'Charlie', 103),
(4, 'David', 104);

INSERT INTO Departments VALUES
(101, 'HR'),
(102, 'IT'),
(103, 'Finance'),
(105, 'Marketing');


-- ===============================
-- 4. INNER JOIN
-- ===============================
SELECT e.EmpID, e.EmpName, d.DeptName
FROM Employees e
INNER JOIN Departments d
ON e.DeptID = d.DeptID;

-- ===============================
-- 5. LEFT JOIN
-- ===============================
SELECT e.EmpID, e.EmpName, d.DeptName
FROM Employees e
LEFT JOIN Departments d
ON e.DeptID = d.DeptID;

-- ===============================
-- 6. RIGHT JOIN
-- ===============================
SELECT e.EmpID, e.EmpName, d.DeptName
FROM Employees e
RIGHT JOIN Departments d
ON e.DeptID = d.DeptID;

-- ===============================
-- 7. LEFT ANTI JOIN
-- ===============================
SELECT e.EmpID, e.EmpName
FROM Employees e
LEFT JOIN Departments d
ON e.DeptID = d.DeptID
WHERE d.DeptID IS NULL;

-- ===============================
-- 8. RIGHT ANTI JOIN
-- ===============================
SELECT d.DeptID, d.DeptName
FROM Employees e
RIGHT JOIN Departments d
ON e.DeptID = d.DeptID
WHERE e.EmpID IS NULL;

-- ===============================
-- 9. FULL OUTER JOIN (MySQL WAY)
-- ===============================
SELECT e.EmpID, e.EmpName, d.DeptName
FROM Employees e
LEFT JOIN Departments d
ON e.DeptID = d.DeptID

UNION

SELECT e.EmpID, e.EmpName, d.DeptName
FROM Employees e
RIGHT JOIN Departments d
ON e.DeptID = d.DeptID;

-- ===============================
-- 10. FULL OUTER JOIN EXCLUDING INNER
-- ===============================
SELECT e.EmpID, e.EmpName, d.DeptName
FROM Employees e
LEFT JOIN Departments d
ON e.DeptID = d.DeptID
WHERE d.DeptID IS NULL

UNION

SELECT e.EmpID, e.EmpName, d.DeptName
FROM Employees e
RIGHT JOIN Departments d
ON e.DeptID = d.DeptID
WHERE e.EmpID IS NULL;

-- ===============================
-- 11. CROSS JOIN
-- ===============================
SELECT e.EmpID, e.EmpName, d.DeptID, d.DeptName
FROM Employees e
CROSS JOIN Departments d;



