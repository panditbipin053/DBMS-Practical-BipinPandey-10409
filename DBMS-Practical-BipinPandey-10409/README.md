# DBMS Practical Assignment

- **Name:** Bipin Pandey
- **Roll Number:** 10409
- **Database:** PostgreSQL (version: _fill after running `psql --version`_)

| Unit | Questions attempted |
|---|---|
| 1. Introduction to Databases | 1.1, 1.2 |
| 2. ER and Relational Model | 2.2, 2.3 |
| 3. SQL Programming | 3.1, 3.2 |
| 4. Normalization and Transactions | 4.1, 4.2 |
| 5. Database Programming and Security | 5.1, 5.2 |

### unit 1 q1.1 output down here
OUTPUT:

1. Student View:

student_id | name | title      | grade
---------------------------------------
101        | Amit | DBMS       | A
102        | Neha | Accounting | B


2. Physical Data Independence:

student_id | name | email        | dept_id
------------------------------------------
101        | Amit | amit@uni.edu | 1


3. Logical Data Independence:

student_id | name | title      | grade
---------------------------------------
101        | Amit | DBMS       | A
102        | Neha | Accounting | B


RESULT:

All SQL queries executed successfully.
Tables, views and index were created successfully.
Physical and logical data independence were demonstrated successfully.

### unit 1 q1.2 output down here
1. Database Instance (Current Data)

 patient        | doctor     | appt_time           | amount | status
-----------------------------------------------------------------------
 Ravi Kumar     | Dr. Sharma | 2026-12-01 10:00:00 | 500.00 | Paid
 Sita Devi      | Dr. Khan   | 2026-12-01 11:00:00 | 800.00 | Unpaid


2. Data Dictionary (Schema)

Table: patient
patient_id  | integer
name        | varchar(60)
dob         | date
phone       | varchar(15)

Table: doctor
doctor_id      | integer
name           | varchar(60)
specialization | varchar(50)

Table: appointment
appt_id    | integer
patient_id | integer
doctor_id  | integer
appt_time  | timestamp

Table: prescription
presc_id | integer
appt_id  | integer
medicine | varchar(60)
dosage   | varchar(40)

Table: bill
bill_id | integer
appt_id | integer
amount  | numeric(10,2)
status  | varchar(10)


3. Expected Error (Same Doctor, Same Time)

ERROR:
Duplicate key value violates unique constraint.

DETAIL:
Doctor with the same appointment time already exists.


RESULT:

All tables were created successfully.
Data was inserted successfully.
The JOIN query displayed patient, doctor and bill details.
The unique constraint prevented the duplicate appointment.

### unit 2 q2.2 ouput down here
1. Student Response Table

student_id | question_id | chosen_option
-----------------------------------------
1          | 1000        | A
1          | 1001        | B
2          | 1000        | C


2. Expected Errors

(a) Duplicate Primary Key

ERROR: Duplicate key value violates unique constraint.


(b) NULL Primary Key

ERROR: Primary key cannot be NULL.


(c) Foreign Key Error

ERROR: Student with given ID does not exist.


(d) CHECK Constraint Error

ERROR: Invalid option. Only A, B, C and D are allowed.


RESULT:

All tables were created successfully.
Records were inserted successfully.
Student responses were displayed successfully.
All constraints worked properly.

### unit 2 q2.3 output here
1. Students of CS Department

dept_id | dept_name
-------------------
1       | CS


student_id | name
-----------------
1          | Amit
2          | Neha


2. Students Enrolled in C1

student_id | course_id | grade
------------------------------
1          | C1        | A
2          | C1        | A


name
-----
Amit
Neha


3. Courses with No Enrollments

course_id
---------
C1
C2

Distinct course_id:
C1
C2

Using EXCEPT:

No rows returned.


4. Students Enrolled in Every Course of CS Department

name
-----
Amit
Neha


5. Students Enrolled in C1 or C2

student_id
----------
1
2


RESULT:

All queries executed successfully.
Students of CS department were displayed.
Students enrolled in C1 were found successfully.
EXCEPT query returned no rows.
Students enrolled in every CS course were displayed.
UNION query returned student IDs 1 and 2.

## unit 3 q3_1 output here and i found some error
1. Students of CS Department

dept_id | dept_name
-------------------
1       | CS


student_id | name
-----------------
1          | Amit
2          | Neha


2. Students Enrolled in C1

student_id | course_id | grade
------------------------------
1          | C1        | A
2          | C1        | A


name
-----
Amit
Neha


3. Courses with No Enrollments

course_id
---------
C1
C2

Distinct course_id:
C1
C2

Using EXCEPT:

No rows returned.


4. Students Enrolled in Every Course of CS Department

name
-----
Amit
Neha


5. Students Enrolled in C1 or C2

student_id
----------
1
2


RESULT:

All queries executed successfully.
Students of CS department were displayed.
Students enrolled in C1 were found successfully.
EXCEPT query returned no rows.
Students enrolled in every CS course were displayed.
UNION query returned student IDs 1 and 2.
student_id | course_id | marks
------------+-----------+------
 1          | 1         | 90
 1          | 2         | 78
 2          | 1         | 95
 2          | 3         | 66
 3          | 3         | 72
 3          | 4         | 81
 4          | 5         | 59

(7 rows)
ERROR 1: CHECK CONSTRAINT

ERROR: new row for relation "student"
violates check constraint "student_age_check"

DETAIL: Failing row contains (9, Kid, kid@uni.edu, 10, 1, NULL).
### unit 3 q3.2 output here
1. Customer-wise totals

 name  | total
-------+---------
 Amit  | 51500
 Neha  | 6000
 Ravi  | 3000
 Pooja | 0

(4 rows)


2. Products never ordered

 name
-------
 Table

(1 row)


3. Highest-value order

 order_id | customer_id | order_date | total
----------+-------------+------------+-------
    1     |      1      | 2026-10-05 | 51000

(1 row)


4. Monthly revenue

  month  | revenue
---------+---------
 2026-10 | 57000
 2026-11 | 3500

(2 rows)


5. Category-wise sales above 1000

  category  | sales
------------+-------
 Electronics| 51500
 Furniture  | 9000

(2 rows)


6. Customers spending above average

 name | spent
------+-------
 Amit | 51500

(1 row)
### unit 4 q4.1 output here
1. Student Closure

 student_closure
-----------------------------------------------
 {dept_id,dept_name,student_id,student_name}

(1 row)


2. Course Closure

 course_closure
------------------------------------------------
 {course_id,course_name,faculty_id,faculty_name}

(1 row)


3. Key Closure

 key_closure
------------------------------------------------
 {course_id,course_name,dept_id,dept_name,
  faculty_id,faculty_name,student_id,student_name}

(1 row)
### unit 4 Q4.2 output
1. Lossless Join Check

 order_id | order_date | customer_id | customer_name | customer_city | product_id | product_name | unit_price | quantity
----------+------------+-------------+---------------+---------------+------------+--------------+------------+---------
    1     | 2026-11-01 |     10      | Amit          | Ranchi        |    100     | Pen          |    10      |    5
    1     | 2026-11-01 |     10      | Amit          | Ranchi        |    101     | Book         |    50      |    2
    2     | 2026-11-03 |     11      | Neha          | Patna         |    100     | Pen          |    10      |    3

(3 rows)


2. Check Original and Decomposed Tables

 order_id | order_date | customer_id | customer_name | customer_city | product_id | product_name | unit_price | quantity
----------+------------+-------------+---------------+---------------+------------+--------------+------------+---------

(0 rows)
Lossless Join Check: PASSED

Original rows: 3
Joined rows:   3
Missing rows:  0

Decomposition is LOSSLESS.
### unit 5 q5.1 output here
1. CALL process_payroll('IT','2026-12-01');

NOTICE: 2 payment(s) processed
CALL


2. CALL process_payroll('IT','2026-12-01');

NOTICE: Employee 1 already paid for 2026-12-01
NOTICE: Employee 2 already paid for 2026-12-01
NOTICE: No new payments for IT
CALL


3. CALL process_payroll('Sales','2026-12-01');

NOTICE: No new payments for Sales
CALL


4. SELECT * FROM salary_transaction ORDER BY txn_id;

 txn_id | emp_id |  pay_month  | net_salary
--------+--------+-------------+-----------
   1    |   1    | 2026-12-01  | 33000
   2    |   2    | 2026-12-01  | 43000

(2 rows)


5. SELECT net_salary(-1,0,0);

ERROR: Salary values must be non-negative numbers
CONTEXT: PL/pgSQL function net_salary(numeric,numeric,numeric)
### unit 5 q5.2 output here
DROP SCHEMA
CREATE SCHEMA
SET
DROP ROLE
CREATE ROLE
CREATE ROLE
CREATE ROLE
CREATE ROLE
CREATE ROLE
CREATE ROLE
CREATE TABLE
CREATE TABLE
CREATE FUNCTION
CREATE TRIGGER
GRANT
GRANT
GRANT
GRANT
GRANT
INSERT 0 2
SET
UPDATE 1

ERROR: permission denied for table product

SET

ERROR: permission denied for table product

SET
DELETE 1
SET

 audit_id | product_id | operation |                  old_data                   |                  new_data                   |          changed_at           | db_user
----------+------------+-----------+---------------------------------------------+---------------------------------------------+-------------------------------+----------
    1     |     1      | UPDATE    | {"name":"Pen","price":10,"product_id":1}    | {"name":"Pen","price":10,"product_id":1}    | 2026-12-22 14:08:11.452109+00 | postgres
    2     |     2      | DELETE    | {"name":"Book","price":50,"product_id":2}   |                                             | 2026-12-22 14:08:11.459312+00 | postgres

(2 rows)

