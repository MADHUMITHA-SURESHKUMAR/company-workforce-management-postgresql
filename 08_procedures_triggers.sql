-- 1. Stored Procedure: Update employee employment status

CREATE OR REPLACE PROCEDURE update_employee_status(
    p_employee_id INT,
    p_status VARCHAR(20)
)
LANGUAGE SQL
AS $$
    UPDATE employees
    SET employment_status = p_status
    WHERE employee_id = p_employee_id;
$$;


-- 2. Add updated_at column if it does not exist

ALTER TABLE employees
ADD COLUMN IF NOT EXISTS updated_at TIMESTAMP;


-- 3. Trigger Function: Automatically update employee timestamp

CREATE OR REPLACE FUNCTION update_employee_timestamp()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$;


-- 4. Create Trigger for employee updates

DROP TRIGGER IF EXISTS trg_update_employee_timestamp ON employees;

CREATE TRIGGER trg_update_employee_timestamp
BEFORE UPDATE ON employees
FOR EACH ROW
EXECUTE FUNCTION update_employee_timestamp();


-- 5. Create salary audit table

CREATE TABLE IF NOT EXISTS salary_audit (
    audit_id SERIAL PRIMARY KEY,
    employee_id INT,
    old_salary NUMERIC(10,2),
    new_salary NUMERIC(10,2),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


-- 6. Trigger Function: Record salary changes

CREATE OR REPLACE FUNCTION log_salary_changes()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    IF OLD.salary IS DISTINCT FROM NEW.salary THEN
        INSERT INTO salary_audit (
            employee_id,
            old_salary,
            new_salary
        )
        VALUES (
            OLD.employee_id,
            OLD.salary,
            NEW.salary
        );
    END IF;

    RETURN NEW;
END;
$$;


-- 7. Create salary audit trigger

DROP TRIGGER IF EXISTS trg_salary_audit ON employees;

CREATE TRIGGER trg_salary_audit
AFTER UPDATE ON employees
FOR EACH ROW
EXECUTE FUNCTION log_salary_changes();