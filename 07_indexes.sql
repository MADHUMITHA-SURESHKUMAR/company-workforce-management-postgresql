-- 1. Create an index on employee email
CREATE INDEX IF NOT EXISTS idx_employees_email
ON employees(email);


-- 2. Create an index on employee department ID
CREATE INDEX IF NOT EXISTS idx_employees_department_id
ON employees(department_id);


-- 3. Create an index on employee salary
CREATE INDEX IF NOT EXISTS idx_employees_salary
ON employees(salary);


-- 4. Create an index on attendance employee ID and date
CREATE INDEX IF NOT EXISTS idx_attendance_employee_date
ON attendance(employee_id, attendance_date);


-- 5. Create an index on salary records employee ID
CREATE INDEX IF NOT EXISTS idx_salary_records_employee_id
ON salary_records(employee_id);


-- 6. Examine a query execution plan
EXPLAIN
SELECT employee_name, salary
FROM employees
WHERE department_id = 1;