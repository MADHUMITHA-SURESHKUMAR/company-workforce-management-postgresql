-- 1. ROW_NUMBER: Assign a unique number to employees by salary
SELECT
    employee_name,
    salary,
    ROW_NUMBER() OVER (ORDER BY salary DESC) AS row_num
FROM employees;


-- 2. RANK: Rank employees based on salary
SELECT
    employee_name,
    salary,
    RANK() OVER (ORDER BY salary DESC) AS salary_rank
FROM employees;


-- 3. DENSE_RANK: Rank employees without skipping rank numbers
SELECT
    employee_name,
    salary,
    DENSE_RANK() OVER (ORDER BY salary DESC) AS dense_salary_rank
FROM employees;


-- 4. PARTITION BY: Rank employees separately within each department
SELECT
    employee_name,
    department_id,
    salary,
    RANK() OVER (
        PARTITION BY department_id
        ORDER BY salary DESC
    ) AS department_rank
FROM employees;


-- 5. LAG: Compare salary with the previous employee's salary
SELECT
    employee_name,
    salary,
    LAG(salary) OVER (ORDER BY salary) AS previous_salary
FROM employees;


-- 6. LEAD: Display the next employee's salary
SELECT
    employee_name,
    salary,
    LEAD(salary) OVER (ORDER BY salary) AS next_salary
FROM employees;


-- 7. NTILE: Divide employees into four salary groups
SELECT
    employee_name,
    salary,
    NTILE(4) OVER (ORDER BY salary DESC) AS salary_group
FROM employees;


-- 8. PERCENT_RANK: Calculate relative salary ranking
SELECT
    employee_name,
    salary,
    PERCENT_RANK() OVER (ORDER BY salary) AS percent_rank
FROM employees;


-- 9. FIRST_VALUE: Find the highest salary in each department
SELECT
    employee_name,
    department_id,
    salary,
    FIRST_VALUE(salary) OVER (
        PARTITION BY department_id
        ORDER BY salary DESC
    ) AS highest_department_salary
FROM employees;


-- 10. LAST_VALUE: Find the lowest salary in each department
SELECT
    employee_name,
    department_id,
    salary,
    LAST_VALUE(salary) OVER (
        PARTITION BY department_id
        ORDER BY salary DESC
        ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
    ) AS lowest_department_salary
FROM employees;