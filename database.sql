-- ==============================
-- STEP 1: CREATE DATABASE
-- ==============================
CREATE DATABASE IF NOT EXISTS IPL_DB;
USE IPL_DB;

-- ==============================
-- STEP 2: CREATE TABLE (PARENT)
-- ==============================
CREATE TABLE Team (
    team_id INT PRIMARY KEY,
    team_name VARCHAR(50) NOT NULL UNIQUE,
    city VARCHAR(50) DEFAULT 'Bangalore'
);

-- ==============================
-- STEP 3: CREATE TABLE (CHILD)
-- ==============================
CREATE TABLE Players (
    player_id INT PRIMARY KEY,
    player_name VARCHAR(50) NOT NULL,
    role VARCHAR(30),
    salary INT CHECK (salary > 0),
    team_id INT,
    FOREIGN KEY (team_id)
    REFERENCES Team(team_id)
    ON DELETE CASCADE
    ON UPDATE CASCADE
);

-- ==============================
-- STEP 4: INSERT DATA
-- ==============================
INSERT INTO Team VALUES
(1, 'RCB', 'Bangalore'),
(2, 'MI', 'Mumbai');

INSERT INTO Players VALUES
(101, 'Virat Kohli', 'Batsman', 15000000, 1),
(102, 'Faf du Plessis', 'Batsman', 7000000, 1),
(103, 'Glenn Maxwell', 'All-Rounder', 11000000, 1),
(104, 'Jasprit Bumrah', 'Bowler', 12000000, 2);

-- ==============================
-- STEP 5: SELECT (DQL)
-- ==============================
SELECT * FROM Players;

SELECT player_name, role FROM Players;

-- ==============================
-- STEP 6: WHERE + OPERATORS
-- ==============================
SELECT * FROM Players WHERE salary > 10000000;
SELECT * FROM Players WHERE role = 'Batsman' AND salary > 5000000;
SELECT * FROM Players WHERE role = 'Bowler' OR salary > 12000000;
SELECT * FROM Players WHERE salary BETWEEN 7000000 AND 15000000;
SELECT * FROM Players WHERE role IN ('Batsman', 'Bowler');
SELECT * FROM Players WHERE player_name LIKE 'V%';

-- ==============================
-- STEP 7: ORDER BY + LIMIT
-- ==============================
SELECT * FROM Players ORDER BY salary DESC LIMIT 3;

-- ==============================
-- STEP 8: AGGREGATE FUNCTIONS
-- ==============================
SELECT COUNT(*) FROM Players;
SELECT MAX(salary) FROM Players;
SELECT MIN(salary) FROM Players;
SELECT AVG(salary) FROM Players;
SELECT SUM(salary) FROM Players;

-- ==============================
-- STEP 9: GROUP BY + HAVING
-- ==============================
SELECT role, COUNT(*) AS total_players
FROM Players
GROUP BY role;

SELECT role, MAX(salary) AS max_salary
FROM Players
GROUP BY role
HAVING max_salary > 10000000;

-- ==============================
-- STEP 10: JOIN
-- ==============================
SELECT p.player_name, t.team_name
FROM Players p
INNER JOIN Team t
ON p.team_id = t.team_id;

-- ==============================
-- STEP 11: UPDATE
-- ==============================
UPDATE Players
SET salary = 16000000
WHERE player_name = 'Virat Kohli';

-- ==============================
-- STEP 12: DELETE
-- ==============================
DELETE FROM Players
WHERE player_id = 104;

-- ==============================
-- STEP 13: CASCADE DEMO
-- ==============================
DELETE FROM Team
WHERE team_id = 1;
select * from team;

-- ==============================
-- STEP 14: ALTER TABLE
-- ==============================
ALTER TABLE Players ADD COLUMN age INT;
ALTER TABLE Players MODIFY salary BIGINT;
ALTER TABLE Players CHANGE COLUMN role player_role VARCHAR(30);
ALTER TABLE Players DROP COLUMN age;
ALTER TABLE Players RENAME TO RCB_Players;

-- ==============================
-- STEP 15: TRUNCATE
-- ==============================
TRUNCATE TABLE Players;
select * from Players;
select * from Team;

-- ==============================
-- STEP 16: DROP
-- ==============================
DROP TABLE Players;
DROP TABLE Team;
DROP DATABASE IPL_DB;