-- Name: Bipin Pandey
-- Roll Number: 10409
-- Unit Number: 5
-- Question Number: 5.2
-- Practical Title: Automated Audit Trail Using Triggers

DROP SCHEMA IF EXISTS q5_2 CASCADE;
CREATE SCHEMA q5_2;
SET search_path TO q5_2;

DROP ROLE IF EXISTS app_admin, inventory_manager, readonly_auditor;
CREATE ROLE app_admin; CREATE ROLE inventory_manager; CREATE ROLE readonly_auditor;

CREATE TABLE product (product_id INT PRIMARY KEY, name TEXT, price NUMERIC CHECK (price>=0), stock INT CHECK (stock>=0));
CREATE TABLE product_audit (audit_id SERIAL PRIMARY KEY, product_id INT, operation TEXT,
  old_data JSONB, new_data JSONB, changed_at TIMESTAMPTZ DEFAULT now(), db_user TEXT);

CREATE FUNCTION audit_product() RETURNS trigger LANGUAGE plpgsql SECURITY DEFINER SET search_path = q5_2 AS $$
BEGIN
  INSERT INTO product_audit(product_id, operation, old_data, new_data, db_user)
  VALUES (OLD.product_id, TG_OP, to_jsonb(OLD),
          CASE WHEN TG_OP = 'UPDATE' THEN to_jsonb(NEW) END,
          COALESCE(NULLIF(current_setting('role'),'none'), session_user));
  RETURN NULL;
END $$;
CREATE TRIGGER trg_audit AFTER UPDATE OF price, stock OR DELETE ON product
  FOR EACH ROW EXECUTE FUNCTION audit_product();

GRANT USAGE ON SCHEMA q5_2 TO app_admin, inventory_manager, readonly_auditor;
GRANT ALL ON product TO app_admin;
GRANT SELECT ON product_audit TO app_admin, readonly_auditor;
GRANT SELECT, UPDATE (price, stock) ON product TO inventory_manager;
GRANT SELECT ON product TO readonly_auditor;

INSERT INTO product VALUES (1,'Pen',10,100),(2,'Book',50,40);

SET ROLE inventory_manager;
UPDATE product SET stock = 90 WHERE product_id = 1;  -- allowed
DELETE FROM product WHERE product_id = 2;            -- Expected ERROR
SET ROLE readonly_auditor;
UPDATE product SET price = 1;                        -- Expected ERROR
SET ROLE app_admin;
DELETE FROM product WHERE product_id = 2;            -- allowed
SET ROLE readonly_auditor;
SELECT * FROM product_audit ORDER BY audit_id;       -- allowed
RESET ROLE;
