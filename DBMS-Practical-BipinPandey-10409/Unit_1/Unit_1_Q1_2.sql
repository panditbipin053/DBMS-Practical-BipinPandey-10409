-- Name: Bipin Pandey
-- Roll Number: 10409
-- Unit Number: 1
-- Question Number: 1.2
-- Practical Title: Relational Database Design for a Clinic

DROP SCHEMA IF EXISTS q1_2 CASCADE;
CREATE SCHEMA q1_2;
SET search_path TO q1_2;

CREATE TABLE patient (patient_id SERIAL PRIMARY KEY, name VARCHAR(60) NOT NULL, dob DATE, phone VARCHAR(15) UNIQUE);
CREATE TABLE doctor (doctor_id SERIAL PRIMARY KEY, name VARCHAR(60) NOT NULL, specialization VARCHAR(40));
CREATE TABLE appointment (appt_id SERIAL PRIMARY KEY, patient_id INT NOT NULL REFERENCES patient,
  doctor_id INT NOT NULL REFERENCES doctor, appt_time TIMESTAMP NOT NULL, UNIQUE (doctor_id, appt_time));
CREATE TABLE prescription (presc_id SERIAL PRIMARY KEY, appt_id INT NOT NULL REFERENCES appointment,
  medicine VARCHAR(60) NOT NULL, dosage VARCHAR(40));
CREATE TABLE bill (bill_id SERIAL PRIMARY KEY, appt_id INT NOT NULL UNIQUE REFERENCES appointment,
  amount NUMERIC(10,2) CHECK (amount >= 0), status VARCHAR(10) CHECK (status IN ('Paid','Unpaid')));

INSERT INTO patient(name,dob,phone) VALUES ('Ravi Kumar','1990-05-10','9000000001'),('Sita Devi','1985-08-21','9000000002');
INSERT INTO doctor(name,specialization) VALUES ('Dr. Sharma','General'),('Dr. Khan','Orthopedic');
INSERT INTO appointment(patient_id,doctor_id,appt_time) VALUES (1,1,'2026-12-01 10:00'),(2,2,'2026-12-01 11:00');
INSERT INTO prescription(appt_id,medicine,dosage) VALUES (1,'Sample Medicine A','As advised'),(2,'Sample Medicine B','As advised');
INSERT INTO bill(appt_id,amount,status) VALUES (1,500,'Paid'),(2,800,'Unpaid');

-- Database instance (current data)
SELECT p.name AS patient, d.name AS doctor, a.appt_time, b.amount, b.status
FROM appointment a JOIN patient p USING (patient_id) JOIN doctor d USING (doctor_id) JOIN bill b USING (appt_id)
ORDER BY a.appt_id;

-- Data dictionary (schema)
SELECT table_name, column_name, data_type, is_nullable FROM information_schema.columns
WHERE table_schema = 'q1_2' ORDER BY table_name, ordinal_position;

-- Expected ERROR: same doctor, same time
INSERT INTO appointment(patient_id,doctor_id,appt_time) VALUES (2,1,'2026-12-01 10:00');
