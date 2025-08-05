CREATE DATABASE OxfordUniversityDB;
USE OxfordUniversityDB;

1. College_Table
CREATE TABLE College_Table (
    College_ID INT PRIMARY KEY,
    College_Name VARCHAR(100) NOT NULL,
    College_Area VARCHAR(100) NOT NULL);

2. Department_Table

CREATE TABLE Department_Table (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(100) NOT NULL,
    Dept_Facility VARCHAR(100) NOT NULL,
    College_ID INT,
    FOREIGN KEY (College_ID) REFERENCES College_Table(College_ID));

	3. Professor_Table

	CREATE TABLE Professor_Table (
    Professor_ID INT PRIMARY KEY,
    Professor_Name VARCHAR(100) NOT NULL,
    Professor_Subject VARCHAR(100) NOT NULL,
    Dept_ID INT,
    FOREIGN KEY (Dept_ID) REFERENCES Department_Table(Dept_ID));


	4. Student_Table
	CREATE TABLE Student_Table (
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(100) NOT NULL,
    Student_Stream VARCHAR(100) NOT NULL,
    Professor_ID INT,
    FOREIGN KEY (Professor_ID) REFERENCES Professor_Table(Professor_ID));

	INSERT INTO College_Table VALUES
(1, 'Cambridge College', 'New Delhi'),
(2, 'Oxford Engineering', 'Mumbai'),
(3, 'St. Xavier College', 'Kolkata'),
(4, 'Christ University', 'Bangalore'),
(5, 'Amity College', 'Noida'),
(6, 'SRM University', 'Chennai'),
(7, 'VIT College', 'Vellore'),
(8, 'Symbiosis Institute', 'Pune'),
(9, 'Loyola College', 'Chennai'),
(10, 'Delhi Tech', 'Delhi');


INSERT INTO Department_Table VALUES
(101, 'Computer Science', 'AI Lab', 1),
(102, 'Mechanical', 'Auto CAD Lab', 2),
(103, 'Physics', 'Quantum Lab', 3),
(104, 'English', 'Language Lab', 4),
(105, 'Mathematics', 'Statistics Center', 5),
(106, 'Electronics', 'Microcontroller Lab', 6),
(107, 'Zoology', 'Research Lab', 7),
(108, 'History', 'Archive Library', 8),
(109, 'Biotech', 'Genetics Lab', 9),
(110, 'Economics', 'Simulation Lab', 10);

INSERT INTO Professor_Table VALUES
(1, 'Dr. A Sharma', 'Data Science', 101),
(2, 'Dr. B Rao', 'Thermodynamics', 102),
(3, 'Dr. C Khan', 'Optics', 103),
(4, 'Dr. D Iyer', 'British Literature', 104),
(5, 'Dr. E Patel', 'Algebra', 105),
(6, 'Dr. F Das', 'VLSI Design', 106),
(7, 'Dr. G Joshi', 'Animal Biology', 107),
(8, 'Dr. H Mehta', 'Modern History', 108),
(9, 'Dr. I Verma', 'Biochemistry', 109),
(10, 'Dr. J Roy', 'Microeconomics', 110);

INSERT INTO Student_Table VALUES
(1, 'Anjali', 'B.Tech', 1),
(2, 'Ravi', 'B.Tech', 2),
(3, 'Neha', 'B.Sc', 3),
(4, 'Aarav', 'B.A', 4),
(5, 'Divya', 'B.Sc', 5),
(6, 'Saurabh', 'B.Tech', 6),
(7, 'Ishita', 'B.Sc', 7),
(8, 'Yash', 'B.A', 8),
(9, 'Kriti', 'B.Sc', 9),
(10, 'Ramesh', 'B.A', 10);

=======================================================
Task 2:-
====================
--1. Give the information of College_ID and College_name fromCollege_Table

SELECT College_ID, College_Name
FROM College_Table;

--2. Show Top 5 rows from Student table.
SELECT TOP 5 *
FROM Student_Table;

--3. What is the name of professor whose ID is 5

SELECT Professor_Name
FROM Professor_Table
WHERE Professor_ID = 5;

--4. Convert the name of the Professor into Upper case

SELECT UPPER(Professor_Name) AS Uppercase_Name
FROM Professor_Table;

--5. Show me the names of those students whose name is start with A

SELECT Student_Name
FROM Student_Table
WHERE Student_Name LIKE 'A%';

--6. Give the name of those colleges whose end with A

SELECT College_Name
FROM College_Table
WHERE College_Name LIKE '%a';

--7. Add one Salary Column in Professor_Table

ALTER TABLE Professor_Table
ADD Salary INT;

--8. Add one Contact Column in Student_table
ALTER TABLE Student_Table
ADD Contact VARCHAR(15);

--9. Find the total Salary of Professor

SELECT SUM(Salary) AS Total_Salary
FROM Professor_Table;

--10. Change datatype of any one column of any one Table

ALTER TABLE Professor_Table
ALTER COLUMN Professor_Subject VARCHAR(150);

========================================================================================

Task 3:-
=========================================================================================
--1. Show first 5 records from Students table and Professor table Combine
------- This will combine first 5 Student names and first 5 Professor names into one result set.

SELECT Student_ID AS ID, Student_Name AS Name
FROM Student_Table
WHERE Student_ID <= 5

UNION

SELECT Professor_ID AS ID, Professor_Name AS Name
FROM Professor_Table
WHERE Professor_ID <= 5;

---2. Apply Inner join on all 4 tables together(Syntax is mandatory)

SELECT 
    s.Student_Name,
    s.Student_Stream,
    p.Professor_Name,
    p.Professor_Subject,
    d.Dept_Name,
    c.College_Name
FROM Student_Table s
INNER JOIN Professor_Table p ON s.Professor_ID = p.Professor_ID
INNER JOIN Department_Table d ON p.Dept_ID = d.Dept_ID
INNER JOIN College_Table c ON d.College_ID = c.College_ID;

--3. Show Some null values from Department table and Professor table.
----- Insert NULL Dept_Facility into Department
INSERT INTO Department_Table (Dept_ID, Dept_Name, Dept_Facility, College_ID)
VALUES (999, 'Philosophy', NULL, 1);

-- Insert NULL Subject into Professor

INSERT INTO Professor_Table (Professor_ID, Professor_Name, Professor_Subject, Dept_ID)
VALUES (999, 'Dr. Null', NULL, 999);

Then fetch rows with NULLs:

SELECT * FROM Department_Table WHERE Dept_Facility IS NULL;

SELECT * FROM Professor_Table WHERE Professor_Subject IS NULL;


--4. Create a View from College Table and give those records whose college name starts with C

CREATE VIEW Colleges_Starting_With_C AS
SELECT * 
FROM College_Table
WHERE College_Name LIKE 'C%';

To check: SELECT * FROM Colleges_Starting_With_C;

--5. Create Stored Procedure of Professor table whatever customer ID will be
--given by user it should show whole records of it.

CREATE PROCEDURE GetProfessorByID
    @ProfID INT
AS
BEGIN
    SELECT * 
    FROM Professor_Table
    WHERE Professor_ID = @ProfID;
END;

to check : EXEC GetProfessorByID @ProfID = 5;

==6. Rename the College_Table to College_Tables_Data .

EXEC sp_rename 'College_Table', 'College_Tables_Data';
