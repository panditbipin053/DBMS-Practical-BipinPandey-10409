-- Name: Bipin Pandey
-- Roll Number: 10409
-- Unit Number: 4
-- Question Number: 4.2
-- Practical Title: Normalization Case Study: 1NF to BCNF

DROP SCHEMA IF EXISTS q4_2 CASCADE;
CREATE SCHEMA q4_2;
SET search_path TO q4_2;

CREATE TABLE flat_order (order_id INT, order_date DATE, customer_id INT, customer_name TEXT, customer_city TEXT,
  product_id INT, product_name TEXT, unit_price NUMERIC, quantity INT, PRIMARY KEY (order_id, product_id));
INSERT INTO flat_order VALUES
 (1,'2026-11-01',10,'Amit','Ranchi',100,'Pen',10,5),
 (1,'2026-11-01',10,'Amit','Ranchi',101,'Book',50,2),
 (2,'2026-11-03',11,'Neha','Patna',100,'Pen',10,3);

-- 3NF / BCNF tables
CREATE TABLE customer (customer_id INT PRIMARY KEY, customer_name TEXT, customer_city TEXT);
CREATE TABLE product (product_id INT PRIMARY KEY, product_name TEXT, unit_price NUMERIC);
CREATE TABLE orders (order_id INT PRIMARY KEY, order_date DATE, customer_id INT REFERENCES customer);
CREATE TABLE order_item (order_id INT REFERENCES orders, product_id INT REFERENCES product, quantity INT,
  PRIMARY KEY (order_id, product_id));
INSERT INTO customer SELECT DISTINCT customer_id, customer_name, customer_city FROM flat_order;
INSERT INTO product SELECT DISTINCT product_id, product_name, unit_price FROM flat_order;
INSERT INTO orders SELECT DISTINCT order_id, order_date, customer_id FROM flat_order;
INSERT INTO order_item SELECT order_id, product_id, quantity FROM flat_order;

-- Lossless join check: should return 3 rows, same as flat_order
SELECT order_id, order_date, customer_id, customer_name, customer_city, product_id, product_name, unit_price, quantity
FROM order_item JOIN orders USING (order_id) JOIN customer USING (customer_id) JOIN product USING (product_id)
ORDER BY order_id, product_id;
-- Should return 0 rows
SELECT * FROM flat_order EXCEPT
SELECT order_id, order_date, customer_id, customer_name, customer_city, product_id, product_name, unit_price, quantity
FROM order_item JOIN orders USING (order_id) JOIN customer USING (customer_id) JOIN product USING (product_id);
