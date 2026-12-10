-- Normalization is the process of organizing data in database tables to reduce data redundancy (duplicate data) and avoid insertion, deletion and update anomalies.
-- Normalization means dividing large tables into smaller, related tables to maintain data consistency.

--Why do we need Normalization?
--1. To reduce duplicate data.
--2. To avoid data redundancy.
--3. To maintain data consistency.
--4. To avoid insertion, deletion and update anomalies.


--1. First Normal Form (1NF)
--Rule:
-- Each column must contain atomic (single) values.
-- No multiple values in a single cell.
-- Each row should be unique.

CREATE TABLE Student
(
    StudentID INT,
    StudentName VARCHAR(50),
    Subjects VARCHAR(100)
);

INSERT INTO Student VALUES
(1, 'Aashi', 'Python, SQL'),
(2, 'Rahul', 'Java, C++');

SELECT * FROM Student;
-------------------------after  1NF ------------------------------
CREATE TABLE Student_1NF
(
    StudentID INT,
    StudentName VARCHAR(50),
    Subject VARCHAR(50)
);

INSERT INTO Student_1NF VALUES
(1, 'Aashi', 'Python'),
(1, 'Aashi', 'SQL'),
(2, 'Rahul', 'Java'),
(2, 'Rahul', 'C++');

SELECT * FROM Student_1NF;

-----------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------

--2. Second Normal Form (2NF)
--Rules:
    --1. Table must be in 1NF.
    --2. No Partial Dependency.

--What is Partial Dependency?
--When a non-key column depends on only a part of a Composite Primary Key instead of the complete key.




--3. Third Normal Form (3NF)
--Rules:
    --1. Table must be in 2NF.
    --2. No Transitive Dependency.

--What is Transitive Dependency?
--When a non-key column depends on another non-key column instead of depending directly on the Primary Key.


--4. Boyce-Codd Normal Form (BCNF)
--Rules:
    --1. Table must be in 3NF.
    --2. Every determinant must be a Super Key.

--In simple words: Every column (or combination of columns) that determines another column must be capable of uniquely identifying a row.


--5. Fourth Normal Form (4NF)
--Rules:
    --1. Table must be in BCNF.
    --2. No non-trivial Multivalued Dependency.


--6. Fifth Normal Form (5NF)
--Rules:
    --1. Table must be in 4NF.
    --2. No non-trivial Join Dependency.
    --It means a table cannot be further decomposed into smaller tables without losing information or creating incorrect combinations when joined.    