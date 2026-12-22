-- Name: Bipin Pandey
-- Roll Number: 10409
-- Unit Number: 3
-- Question Number: 3.1
-- Practical Title: Academic Records: DDL, DML and Constraints

DROP SCHEMA IF EXISTS q3_1 CASCADE;
CREATE SCHEMA q3_1;
SET search_path TO q3_1;

CREATE TABLE department (dept_id INT PRIMARY KEY, dept_name VARCHAR(30) NOT NULL UNIQUE);
CREATE TABLE faculty (faculty_id INT PRIMARY KEY, name VARCHAR(40) NOT NULL, dept_id INT NOT NULL REFERENCES department);
CREATE TABLE student (student_id INT PRIMARY KEY, name VARCHAR(40) NOT NULL, email VARCHAR(60) UNIQUE,
  age INT CHECK (age >= 16), dept_id INT NOT NULL REFERENCES department);
CREATE TABLE course (course_id INT PRIMARY KEY, title VARCHAR(40) NOT NULL, credits INT CHECK (credits BETWEEN 1 AND 6),
  dept_id INT REFERENCES department, faculty_id INT REFERENCES faculty);
CREATE TABLE enrollment (student_id INT REFERENCES student, course_id INT REFERENCES course,
  marks INT CHECK (marks BETWEEN 0 AND 100), PRIMARY KEY (student_id, course_id));
CREATE TABLE temp_log (id INT);

INSERT INTO department VALUES (1,'CS'),(2,'Physics'),(3,'Commerce');
INSERT INTO faculty VALUES (1,'Dr. Rao',1),(2,'Dr. Sen',2),(3,'Dr. Jain',3),(4,'Dr. Das',1);
INSERT INTO student SELECT i, n, lower(n)||'@uni.edu', 18 + i%4, 1 + i%3
  FROM unnest(ARRAY['Amit','Neha','Ravi','Pooja','Sameer','Kiran','Anjali','Vikas']) WITH ORDINALITY AS t(n,i);
INSERT INTO course VALUES (1,'DBMS',4,1,1),(2,'OS',4,1,4),(3,'Optics',3,2,2),(4,'Mechanics',3,2,2),(5,'Accounts',3,3,3),(6,'Economics',2,3,3);
INSERT INTO enrollment VALUES (1,1,85),(1,2,78),(2,1,90),(2,3,66),(3,3,72),(3,4,81),(4,5,59),(4,6,63),(5,1,45),(6,2,88),(7,5,77),(8,6,69);

ALTER TABLE student ADD COLUMN phone VARCHAR(15);
ALTER TABLE course ALTER COLUMN title TYPE VARCHAR(60);
DROP TABLE temp_log;
UPDATE enrollment SET marks = marks + 5 WHERE course_id = 1;

BEGIN;  -- safe delete: child rows first
DELETE FROM enrollment WHERE student_id = 8;
DELETE FROM student WHERE student_id = 8;
COMMIT;

SELECT * FROM student ORDER BY student_id;
SELECT * FROM enrollment ORDER BY student_id, course_id;

-- Expected ERRORS
INSERT INTO student VALUES (9,'Kid','kid@uni.edu',10,1);        -- CHECK
INSERT INTO student VALUES (10,'Dup','amit@uni.edu',20,1);      -- UNIQUE
INSERT INTO student VALUES (11,NULL,'n@uni.edu',20,1);          -- NOT NULL
INSERT INTO enrollment VALUES (99,1,50);                        -- FOREIGN KEY
