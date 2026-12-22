-- Name: Bipin Pandey
-- Roll Number: 10409
-- Unit Number: 5
-- Question Number: 5.1
-- Practical Title: PL/pgSQL Stored Procedure and Function Toolkit

DROP SCHEMA IF EXISTS q5_1 CASCADE;
CREATE SCHEMA q5_1;
SET search_path TO q5_1;

CREATE TABLE employee (emp_id INT PRIMARY KEY, name TEXT NOT NULL, dept TEXT NOT NULL,
  basic NUMERIC(10,2), allowance NUMERIC(10,2), deduction NUMERIC(10,2));
CREATE TABLE salary_transaction (txn_id SERIAL PRIMARY KEY, emp_id INT REFERENCES employee,
  pay_month DATE, net_salary NUMERIC(10,2), UNIQUE (emp_id, pay_month));
INSERT INTO employee VALUES (1,'Amit','IT',30000,5000,2000),(2,'Neha','IT',40000,6000,3000),(3,'Ravi','HR',25000,3000,1000);

CREATE FUNCTION net_salary(b NUMERIC, a NUMERIC, d NUMERIC) RETURNS NUMERIC LANGUAGE plpgsql AS $$
BEGIN
  IF b IS NULL OR a IS NULL OR d IS NULL OR b < 0 OR a < 0 OR d < 0 THEN
    RAISE EXCEPTION 'Salary values must be non-negative numbers';
  END IF;
  RETURN b + a - d;
END $$;

CREATE PROCEDURE process_payroll(p_dept TEXT, p_month DATE) LANGUAGE plpgsql AS $$
DECLARE cur CURSOR FOR SELECT * FROM q5_1.employee WHERE dept = p_dept;
        cnt INT := 0;
BEGIN
  FOR r IN cur LOOP
    BEGIN
      INSERT INTO q5_1.salary_transaction(emp_id, pay_month, net_salary)
      VALUES (r.emp_id, p_month, q5_1.net_salary(r.basic, r.allowance, r.deduction));
      cnt := cnt + 1;
    EXCEPTION WHEN unique_violation THEN
      RAISE NOTICE 'Employee % already paid for %', r.emp_id, p_month;
    END;
  END LOOP;
  IF cnt = 0 THEN RAISE NOTICE 'No new payments for %', p_dept;
  ELSE RAISE NOTICE '% payment(s) processed', cnt;
  END IF;
END $$;

CALL process_payroll('IT','2026-12-01');     -- valid
CALL process_payroll('IT','2026-12-01');     -- duplicate, handled
CALL process_payroll('Sales','2026-12-01');  -- no employees
SELECT * FROM salary_transaction ORDER BY txn_id;
SELECT net_salary(-1,0,0);                   -- Expected ERROR
