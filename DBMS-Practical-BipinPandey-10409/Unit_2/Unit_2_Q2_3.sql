-- Name: Bipin Pandey
-- Roll Number: 10409
-- Unit Number: 2
-- Question Number: 2.3
-- Practical Title: Relational Algebra Query Workbench

DROP SCHEMA IF EXISTS q2_3 CASCADE;
CREATE SCHEMA q2_3;
SET search_path TO q2_3;

CREATE TABLE department (dept_id INT PRIMARY KEY, dept_name VARCHAR(30));
CREATE TABLE student (student_id INT PRIMARY KEY, name VARCHAR(30), dept_id INT REFERENCES department);
CREATE TABLE course (course_id VARCHAR(5) PRIMARY KEY, title VARCHAR(30), dept_id INT REFERENCES department);
CREATE TABLE enrollment (student_id INT REFERENCES student, course_id VARCHAR(5) REFERENCES course,
  grade CHAR(1), PRIMARY KEY (student_id, course_id));
INSERT INTO department VALUES (1,'CS'),(2,'Math');
INSERT INTO student VALUES (1,'Amit',1),(2,'Neha',1),(3,'Ravi',2);
INSERT INTO course VALUES ('C1','DBMS',1),('C2','OS',1),('C3','Algebra',2);
INSERT INTO enrollment VALUES (1,'C1','A'),(1,'C2','B'),(2,'C1','A');

-- 1. Students of CS department
-- Intermediate: selection on department
SELECT * FROM department WHERE dept_name = 'CS';
SELECT s.student_id, s.name FROM student s JOIN department d USING (dept_id) WHERE d.dept_name = 'CS';

-- 2. Students enrolled in C1
SELECT * FROM enrollment WHERE course_id = 'C1';  -- intermediate
SELECT s.name FROM student s JOIN enrollment e USING (student_id) WHERE e.course_id = 'C1';

-- 3. Courses with no enrolments
SELECT course_id FROM course;                     -- intermediate 1
SELECT DISTINCT course_id FROM enrollment;        -- intermediate 2
SELECT course_id FROM course EXCEPT SELECT course_id FROM enrollment;

-- 4. Students enrolled in every CS course (division)
SELECT s.name FROM student s WHERE NOT EXISTS (
  SELECT course_id FROM course WHERE dept_id = 1
  EXCEPT SELECT course_id FROM enrollment e WHERE e.student_id = s.student_id);

-- 5. Students enrolled in C1 or C2
SELECT student_id FROM enrollment WHERE course_id = 'C1'
UNION SELECT student_id FROM enrollment WHERE course_id = 'C2';
