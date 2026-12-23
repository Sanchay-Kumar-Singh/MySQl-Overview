-- ==============================
-- STEP 1: CREATE DATABASE (optional)
-- ==============================
CREATE DATABASE IF NOT EXISTS CollegeDB;
USE CollegeDB;

-- ==============================
-- STEP 2: CREATE PARENT TABLE
-- ==============================
-- This is the main table (Parent)
CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    name VARCHAR(50)
);

-- ==============================
-- STEP 3: CREATE CHILD TABLE
-- ==============================
-- This table depends on Student table
-- student_id here is FOREIGN KEY

CREATE TABLE Marks (
    mark_id INT PRIMARY KEY,
    student_id INT,
    marks INT,

    -- Foreign key relationship
    FOREIGN KEY (student_id)
    REFERENCES Student(student_id)
    ON DELETE CASCADE   -- if student deleted → marks also deleted
    ON UPDATE CASCADE   -- if student_id changes → marks updated too
);

-- ==============================
-- STEP 4: INSERT DATA INTO PARENT TABLE
-- ==============================
INSERT INTO Student VALUES (1, 'Rahul');
INSERT INTO Student VALUES (2, 'Aman');
INSERT INTO Student VALUES (3, 'Neha');

-- ==============================
-- STEP 5: INSERT DATA INTO CHILD TABLE
-- ==============================
INSERT INTO Marks VALUES (101, 1, 85);
INSERT INTO Marks VALUES (102, 1, 90);
INSERT INTO Marks VALUES (103, 2, 75);
INSERT INTO Marks VALUES (104, 3, 88);

-- ==============================
-- STEP 6: VIEW DATA BEFORE ANY OPERATION
-- ==============================
SELECT * FROM Student;
SELECT * FROM Marks;

-- =====================================================
-- STEP 7: UPDATE DEMO (ON UPDATE CASCADE)
-- =====================================================
-- We are changing student_id = 1 → 10
-- This will automatically update Marks table

UPDATE Student
SET student_id = 10
WHERE student_id = 1;

-- Check result after update
SELECT * FROM Student;
SELECT * FROM Marks;

-- =====================================================
-- STEP 8: DELETE DEMO (ON DELETE CASCADE)
-- =====================================================
-- Deleting student_id = 2
-- All related marks will automatically delete

DELETE FROM Student
WHERE student_id = 2;

-- Check result after delete
SELECT * FROM Student;
SELECT * FROM Marks;

-- =====================================================
-- STEP 9: FINAL CLEANUP (DROP EVERYTHING)
-- =====================================================
-- Drop child table first (important due to FK dependency)

DROP TABLE Marks;
DROP TABLE Student;

-- Optional: Drop database completely
DROP DATABASE CollegeDB;