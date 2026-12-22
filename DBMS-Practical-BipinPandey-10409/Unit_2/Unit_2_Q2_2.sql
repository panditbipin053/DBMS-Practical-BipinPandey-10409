-- Name: Bipin Pandey
-- Roll Number: 10409
-- Unit Number: 2
-- Question Number: 2.2
-- Practical Title: Relational Model, Keys and Integrity Constraints

DROP SCHEMA IF EXISTS q2_2 CASCADE;
CREATE SCHEMA q2_2;
SET search_path TO q2_2;

CREATE TABLE student (student_id INT PRIMARY KEY, email VARCHAR(80) NOT NULL UNIQUE, name VARCHAR(50) NOT NULL);
CREATE TABLE subject (subject_id INT PRIMARY KEY, subject_name VARCHAR(50) NOT NULL UNIQUE);
CREATE TABLE exam (exam_id INT PRIMARY KEY, subject_id INT NOT NULL REFERENCES subject, exam_date DATE NOT NULL);
CREATE TABLE question (question_id INT PRIMARY KEY, exam_id INT NOT NULL REFERENCES exam, q_text TEXT NOT NULL,
  correct_option CHAR(1) NOT NULL CHECK (correct_option IN ('A','B','C','D')), marks INT NOT NULL CHECK (marks > 0));
CREATE TABLE student_response (student_id INT REFERENCES student, question_id INT REFERENCES question,
  chosen_option CHAR(1) CHECK (chosen_option IN ('A','B','C','D')), PRIMARY KEY (student_id, question_id));

INSERT INTO student VALUES (1,'amit@x.com','Amit'),(2,'neha@x.com','Neha');
INSERT INTO subject VALUES (10,'DBMS');
INSERT INTO exam VALUES (100,10,'2026-12-10');
INSERT INTO question VALUES (1000,100,'SQL stands for?','A',1),(1001,100,'Primary key can be NULL?','B',1);
INSERT INTO student_response VALUES (1,1000,'A'),(1,1001,'B'),(2,1000,'C');
SELECT * FROM student_response ORDER BY student_id, question_id;

-- Expected ERRORS
INSERT INTO student VALUES (1,'new@x.com','Ravi');        -- entity integrity: duplicate primary key
INSERT INTO student VALUES (NULL,'n@x.com','Ravi');       -- entity integrity: NULL primary key
INSERT INTO student_response VALUES (99,1000,'A');        -- referential integrity: no student 99
UPDATE student_response SET chosen_option = 'Z' WHERE student_id = 1; -- domain: only A-D
