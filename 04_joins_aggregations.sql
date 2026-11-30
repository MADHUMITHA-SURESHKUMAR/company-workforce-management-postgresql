-- 1. INNER JOIN: Display employees with their department names
SELECT
    e.employee_name,
    d.department_name
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id;


-- 2. LEFT JOIN: Display all departments and their employees
SELECT
    d.department_name,
    e.employee_name
FROM departments d
LEFT JOIN employees e
ON d.department_id = e.department_id;


-- 3. COUNT: Count employees in each department
SELECT
    d.department_name,
    COUNT(e.employee_id) AS total_employees
FROM departments d
LEFT JOIN employees e
ON d.department_id = e.department_id
GROUP BY d.department_name;


-- 4. AVG: Find the average salary in each department
SELECT
    d.department_name,
    AVG(e.salary) AS average_salary
FROM departments d
INNER JOIN employees e
ON d.department_id = e.department_id
GROUP BY d.department_name;


-- 5. HAVING: Find departments with more than 2 employees
SELECT
    department_id,
    COUNT(*) AS total_employees
FROM employees
GROUP BY department_id
HAVING COUNT(*) > 2;


-- 6. SUM: Calculate total salary expenditure by department
SELECT
    d.department_name,
    SUM(e.salary) AS total_salary
FROM departments d
INNER JOIN employees e
ON d.department_id = e.department_id
GROUP BY d.department_name;