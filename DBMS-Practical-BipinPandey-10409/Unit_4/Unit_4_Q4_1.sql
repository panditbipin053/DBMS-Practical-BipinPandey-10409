-- Name: Bipin Pandey
-- Roll Number: 10409
-- Unit Number: 4
-- Question Number: 4.1
-- Practical Title: Functional Dependency and Candidate-Key Analyzer

DROP SCHEMA IF EXISTS q4_1 CASCADE;
CREATE SCHEMA q4_1;
SET search_path TO q4_1;

CREATE TABLE fd (lhs TEXT[], rhs TEXT[]);
INSERT INTO fd VALUES ('{student_id}','{student_name,dept_id}'), ('{dept_id}','{dept_name}'),
 ('{course_id}','{course_name,faculty_id}'), ('{faculty_id}','{faculty_name}'), ('{student_id,course_id}','{grade}');

CREATE FUNCTION closure(attrs TEXT[]) RETURNS TEXT[] LANGUAGE plpgsql AS $$
DECLARE result TEXT[] := attrs; f RECORD; changed BOOLEAN := TRUE;
BEGIN
  WHILE changed LOOP
    changed := FALSE;
    FOR f IN SELECT * FROM q4_1.fd LOOP
      IF f.lhs <@ result AND NOT f.rhs <@ result THEN
        result := ARRAY(SELECT DISTINCT unnest(result || f.rhs) ORDER BY 1);
        changed := TRUE;
      END IF;
    END LOOP;
  END LOOP;
  RETURN result;
END $$;

SELECT closure('{student_id}') AS student_closure;
SELECT closure('{course_id}') AS course_closure;
SELECT closure('{student_id,course_id}') AS key_closure;  -- all 9 attributes
