-- 1. Display all employees
SELECT *
FROM employees;

-- 2. Display selected employee details
SELECT employee_id, employee_name, email, salary
FROM employees;

-- 3. Find employees earning more than 50000
SELECT employee_name, salary
FROM employees
WHERE salary > 50000;

-- 4. Display employees in descending salary order
SELECT employee_name, salary
FROM employees
ORDER BY salary DESC;

-- 5. Display unique employment statuses
SELECT DISTINCT employment_status
FROM employees;

-- 6. Display the five highest-paid employees
SELECT employee_name, salary
FROM employees
ORDER BY salary DESC
LIMIT 5;