-- Name: Bipin Pandey
-- Roll Number: 10409
-- Unit Number: 1
-- Question Number: 1.1
-- Practical Title: University Database Blueprint

DROP SCHEMA IF EXISTS q1_1 CASCADE;
CREATE SCHEMA q1_1;
SET search_path TO q1_1;

CREATE TABLE department (dept_id INT PRIMARY KEY, dept_name VARCHAR(50) NOT NULL UNIQUE);
CREATE TABLE student (student_id INT PRIMARY KEY, name VARCHAR(50) NOT NULL, email VARCHAR(80) UNIQUE,
  dept_id INT NOT NULL REFERENCES department);
CREATE TABLE course (course_id VARCHAR(10) PRIMARY KEY, title VARCHAR(80) NOT NULL,
  credits INT CHECK (credits BETWEEN 1 AND 6), dept_id INT NOT NULL REFERENCES department);
CREATE TABLE enrollment (student_id INT REFERENCES student, course_id VARCHAR(10) REFERENCES course,
  semester INT CHECK (semester BETWEEN 1 AND 8), grade CHAR(2), PRIMARY KEY (student_id, course_id, semester));

INSERT INTO department VALUES (1,'Computer Science'),(2,'Commerce');
INSERT INTO student VALUES (101,'Amit','amit@uni.edu',1),(102,'Neha','neha@uni.edu',2);
INSERT INTO course VALUES ('CS101','DBMS',4,1),('CO101','Accounting',3,2);
INSERT INTO enrollment VALUES (101,'CS101',3,'A'),(102,'CO101',3,'B');

-- External level: views for different users
CREATE VIEW student_view AS SELECT s.student_id, s.name, c.title, e.grade
  FROM student s JOIN enrollment e USING (student_id) JOIN course c USING (course_id);
CREATE VIEW faculty_view AS SELECT course_id, student_id, semester FROM enrollment;
SELECT * FROM student_view ORDER BY student_id;

-- Physical data independence: new index, same query
CREATE INDEX idx_student_name ON student(name);
SELECT * FROM student WHERE name = 'Amit';

-- Logical data independence: new column, views still work
ALTER TABLE student ADD COLUMN phone VARCHAR(15);
SELECT * FROM student_view ORDER BY student_id;
