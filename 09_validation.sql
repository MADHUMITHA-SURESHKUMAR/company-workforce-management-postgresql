-- Verify record counts in all main project tables

SELECT 'departments' AS table_name, COUNT(*) AS total_records FROM departments
UNION ALL
SELECT 'employees', COUNT(*) FROM employees
UNION ALL
SELECT 'projects', COUNT(*) FROM projects
UNION ALL
SELECT 'employee_projects', COUNT(*) FROM employee_projects
UNION ALL
SELECT 'attendance', COUNT(*) FROM attendance
UNION ALL
SELECT 'salary_records', COUNT(*) FROM salary_records
UNION ALL
SELECT 'performance_records', COUNT(*) FROM performance_records;