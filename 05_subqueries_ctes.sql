-- 1. Subquery: Employees earning above the company average salary
SELECT employee_name, salary
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
);


-- 2. Subquery: Employees working in the Finance department
SELECT employee_name
FROM employees
WHERE department_id = (
    SELECT department_id
    FROM departments
    WHERE department_name = 'Finance'
);


-- 3. CTE: Calculate average salary by department
WITH department_salary AS (
    SELECT
        department_id,
        AVG(salary) AS average_salary
    FROM employees
    GROUP BY department_id
)
SELECT
    d.department_name,
    ds.average_salary
FROM department_salary ds
JOIN departments d
ON ds.department_id = d.department_id;


-- 4. CTE: Find employees earning above average salary
WITH salary_average AS (
    SELECT AVG(salary) AS average_salary
    FROM employees
)
SELECT
    employee_name,
    salary
FROM employees
WHERE salary > (
    SELECT average_salary
    FROM salary_average
);


-- 5. Recursive CTE: Display employee-manager hierarchy
WITH RECURSIVE employee_hierarchy AS (
    SELECT
        employee_id,
        employee_name,
        manager_id,
        1 AS hierarchy_level
    FROM employees
    WHERE manager_id IS NULL

    UNION ALL

    SELECT
        e.employee_id,
        e.employee_name,
        e.manager_id,
        eh.hierarchy_level + 1
    FROM employees e
    JOIN employee_hierarchy eh
    ON e.manager_id = eh.employee_id
)
SELECT *
FROM employee_hierarchy
ORDER BY hierarchy_level, employee_id;