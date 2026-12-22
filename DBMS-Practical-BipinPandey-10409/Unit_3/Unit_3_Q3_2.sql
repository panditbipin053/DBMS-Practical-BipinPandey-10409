-- Name: Bipin Pandey
-- Roll Number: 10409
-- Unit Number: 3
-- Question Number: 3.2
-- Practical Title: Retail Analytics: Joins, Subqueries and Aggregates

DROP SCHEMA IF EXISTS q3_2 CASCADE;
CREATE SCHEMA q3_2;
SET search_path TO q3_2;

CREATE TABLE customer (customer_id INT PRIMARY KEY, name VARCHAR(30));
CREATE TABLE product (product_id INT PRIMARY KEY, name VARCHAR(30), category VARCHAR(30), price NUMERIC(10,2));
CREATE TABLE orders (order_id INT PRIMARY KEY, customer_id INT REFERENCES customer, order_date DATE);
CREATE TABLE order_item (order_id INT REFERENCES orders, product_id INT REFERENCES product, quantity INT CHECK (quantity>0),
  PRIMARY KEY (order_id, product_id));
INSERT INTO customer VALUES (1,'Amit'),(2,'Neha'),(3,'Ravi'),(4,'Pooja');
INSERT INTO product VALUES (1,'Laptop','Electronics',50000),(2,'Mouse','Electronics',500),(3,'Chair','Furniture',3000),(4,'Table','Furniture',5000);
INSERT INTO orders VALUES (1,1,'2026-10-05'),(2,2,'2026-10-20'),(3,1,'2026-11-02'),(4,3,'2026-11-15');
INSERT INTO order_item VALUES (1,1,1),(1,2,2),(2,3,2),(3,2,1),(4,3,1);

CREATE VIEW order_total AS SELECT o.order_id, o.customer_id, o.order_date, SUM(i.quantity*p.price) AS total
  FROM orders o JOIN order_item i USING (order_id) JOIN product p USING (product_id) GROUP BY o.order_id;

-- Customer-wise totals
SELECT c.name, COALESCE(SUM(t.total),0) AS total FROM customer c LEFT JOIN order_total t USING (customer_id)
GROUP BY c.customer_id ORDER BY total DESC;
-- Products never ordered
SELECT name FROM product p WHERE NOT EXISTS (SELECT 1 FROM order_item i WHERE i.product_id = p.product_id);
-- Highest-value order
SELECT * FROM order_total WHERE total = (SELECT MAX(total) FROM order_total);
-- Monthly revenue
SELECT to_char(order_date,'YYYY-MM') AS month, SUM(total) AS revenue FROM order_total GROUP BY 1 ORDER BY 1;
-- Category-wise sales above 1000
SELECT p.category, SUM(i.quantity*p.price) AS sales FROM order_item i JOIN product p USING (product_id)
GROUP BY p.category HAVING SUM(i.quantity*p.price) > 1000 ORDER BY sales DESC;
-- Customers spending above average (average over customers who ordered)
SELECT c.name, SUM(t.total) AS spent FROM customer c JOIN order_total t USING (customer_id)
GROUP BY c.customer_id HAVING SUM(t.total) > (SELECT AVG(s) FROM
  (SELECT SUM(total) AS s FROM order_total GROUP BY customer_id) x);
