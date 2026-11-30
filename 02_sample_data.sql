-- ==========================================
-- 1. DEPARTMENTS
-- ==========================================

INSERT INTO departments
(department_id, department_name, location)
VALUES
(1, 'Information Technology', 'Chennai'),
(2, 'Human Resources', 'Bangalore'),
(3, 'Finance', 'Chennai'),
(4, 'Marketing', 'Hyderabad'),
(5, 'Operations', 'Mumbai'),
(6, 'Data Analytics', 'Chennai');



-- ==========================================
-- 2. EMPLOYEES
-- ==========================================

INSERT INTO employees
(employee_id, employee_name, email, phone, date_of_birth,
 joining_date, salary, department_id, manager_id, employment_status)
VALUES
(1, 'Priya Sharma', 'priya@company.com', '9000000001', '1990-05-12', '2020-01-10', 85000, 1, NULL, 'Active'),
(2, 'Arun Kumar', 'arun@company.com', '9000000002', '1988-08-20', '2019-03-15', 90000, 2, NULL, 'Active'),
(3, 'Divya Raj', 'divya@company.com', '9000000003', '1992-02-18', '2021-06-01', 75000, 3, NULL, 'Active'),
(4, 'Rahul Das', 'rahul@company.com', '9000000004', '1989-11-25', '2020-09-12', 80000, 4, NULL, 'Active'),
(5, 'Karthik S', 'karthik@company.com', '9000000005', '1987-04-14', '2018-07-20', 95000, 5, NULL, 'Active'),
(6, 'Meena Joseph', 'meena@company.com', '9000000006', '1991-09-09', '2022-02-01', 88000, 6, NULL, 'Active'),
(7, 'Ananya', 'ananya@company.com', '9000000011', '1998-03-12', '2023-01-10', 53000, 1, 1, 'Active'),
(8, 'Vijay', 'vijay@company.com', '9000000012', '1997-07-15', '2022-06-20', 50000, 1, 1, 'Inactive'),
(9, 'Manoj', 'manoj@company.com', '9000000018', '1997-11-11', '2022-09-01', 47000, 1, 1, 'Active'),
(10, 'Sneha', 'sneha@company.com', '9000000013', '1999-01-25', '2024-02-01', 38000, 2, 2, 'Active'),
(11, 'Naveen', 'naveen@company.com', '9000000014', '1996-09-18', '2021-04-12', 48000, 3, 3, 'Active'),
(12, 'Lakshmi', 'lakshmi@company.com', '9000000019', '1998-08-19', '2023-03-20', 43000, 3, 3, 'Active'),
(13, 'Asha', 'asha@company.com', '9000000015', '1998-12-05', '2023-05-15', 42000, 4, 4, 'Active'),
(14, 'Sanjay', 'sanjay@company.com', '9000000016', '1995-06-22', '2020-08-10', 55000, 5, 5, 'Active'),
(15, 'Keerthi', 'keerthi@company.com', '9000000017', '1999-04-08', '2024-01-15', 40000, 6, 6, 'Active');


-- ==========================================
-- 3. PROJECTS
-- ==========================================

INSERT INTO projects
(project_id, project_name, description, start_date, end_date,
 budget, project_status, department_id)
VALUES
(1, 'Website Development', 'Develop and maintain company website',
 '2025-01-10', '2025-06-30', 350000, 'Completed', 1),

(2, 'Employee Management System', 'Manage employee information and records',
 '2026-01-10', '2026-12-30', 500000, 'In Progress', 1),

(3, 'Recruitment Portal', 'Develop an internal recruitment platform',
 '2026-04-01', '2026-12-15', 200000, 'In Progress', 2),

(4, 'Financial Reporting System', 'Automate financial reporting',
 '2026-03-01', '2026-09-30', 275000, 'Completed', 3),

(5, 'Payroll Automation', 'Automate employee salary processing',
 '2026-02-01', '2026-11-30', 250000, 'In Progress', 3),

(6, 'Digital Marketing Campaign', 'Improve company online presence',
 '2025-05-01', '2025-10-30', 150000, 'Completed', 4),

(7, 'Inventory Management', 'Track company inventory and stock',
 '2026-06-01', '2027-03-30', 400000, 'In Progress', 5),

(8, 'Sales Analytics', 'Analyse sales performance and trends',
 '2026-11-01', NULL, 300000, 'Planned', 6);




-- ==========================================
-- 4. EMPLOYEE PROJECT ASSIGNMENTS
-- ==========================================

INSERT INTO employee_projects
(employee_id, project_id, assigned_date, role, allocation_percentage)
VALUES
(1, 2, '2026-01-10', 'Project Manager', 30),
(3, 4, '2026-03-01', 'Finance Manager', 50),
(3, 5, '2026-02-01', 'Finance Lead', 30),
(4, 6, '2025-05-01', 'Marketing Manager', 20),
(6, 8, '2026-11-01', 'Analytics Lead', 30),
(7, 2, '2026-01-15', 'Java Developer', 60),
(8, 2, '2026-01-15', 'Database Developer', 40),
(10, 3, '2026-04-05', 'HR Analyst', 50),
(11, 5, '2026-02-05', 'Financial Analyst', 70),
(12, 4, '2026-03-05', 'Financial Analyst', 50),
(13, 6, '2025-05-05', 'Marketing Executive', 80),
(14, 7, '2026-06-05', 'Operations Analyst', 60),
(15, 8, '2026-11-05', 'Data Analyst', 70);






-- ==========================================
-- 5. ATTENDANCE
-- ==========================================

INSERT INTO attendance
(attendance_id, employee_id, attendance_date, check_in, check_out, attendance_status)
VALUES
(3, 1, '2026-11-25', '09:00:00', '18:00:00', 'Present'),
(6, 3, '2026-11-25', '09:05:00', '18:00:00', 'Present'),
(9, 7, '2026-11-25', '09:15:00', '18:10:00', 'Present'),
(12, 8, '2026-11-25', '09:00:00', '18:00:00', 'Present'),
(15, 11, '2026-11-25', '09:10:00', '18:00:00', 'Present'),
(18, 15, '2026-11-25', '09:00:00', '18:00:00', 'Present'),
(2, 1, '2026-11-26', '09:10:00', '18:00:00', 'Present'),
(5, 3, '2026-11-26', NULL, NULL, 'Leave'),
(8, 7, '2026-11-26', '09:05:00', '18:00:00', 'Present'),
(11, 8, '2026-11-26', NULL, NULL, 'Work From Home'),
(14, 11, '2026-11-26', '09:00:00', '18:00:00', 'Present'),
(17, 15, '2026-11-26', '09:15:00', '18:00:00', 'Present'),
(1, 1, '2026-11-27', NULL, NULL, 'Leave'),
(4, 3, '2026-11-27', '09:00:00', '18:00:00', 'Present'),
(7, 7, '2026-11-27', NULL, NULL, 'Absent'),
(10, 8, '2026-11-27', '09:20:00', '18:15:00', 'Present'),
(13, 11, '2026-11-27', NULL, NULL, 'Absent'),
(16, 15, '2026-11-27', NULL, NULL, 'Work From Home');




-- ==========================================
-- 6. SALARY RECORDS
-- ==========================================

INSERT INTO salary_records
(salary_record_id, employee_id, salary, effective_from,
 effective_to, revision_reason)
VALUES
(1, 1, 85000, '2026-01-01', NULL, 'Annual increment'),
(2, 1, 75000, '2024-01-01', '2025-12-31', 'Previous salary'),
(3, 3, 75000, '2026-01-01', NULL, 'Annual increment'),
(4, 3, 65000, '2025-01-01', '2025-12-31', 'Previous salary'),
(5, 4, 80000, '2026-01-01', NULL, 'Annual increment'),
(6, 4, 70000, '2025-01-01', '2025-12-31', 'Previous salary'),
(7, 7, 45000, '2026-01-01', NULL, 'Annual increment'),
(8, 7, 40000, '2025-01-01', '2025-12-31', 'Previous salary'),
(9, 8, 50000, '2026-01-01', NULL, 'Promotion'),
(10, 8, 45000, '2025-01-01', '2025-12-31', 'Previous salary'),
(11, 11, 48000, '2026-01-01', NULL, 'Annual increment'),
(12, 11, 43000, '2025-01-01', '2025-12-31', 'Previous salary'),
(13, 15, 40000, '2026-01-01', NULL, 'Annual increment'),
(14, 15, 35000, '2025-01-01', '2025-12-31', 'Previous salary');




-- ==========================================
-- 7. PERFORMANCE RECORDS
-- ==========================================

INSERT INTO performance_records
(performance_id, employee_id, review_date, review_period,
 performance_score, feedback, reviewed_by)
VALUES
(1, 9, '2026-03-31', 'Q1 2026', 82.00, 'Consistent development contributions', 1),
(2, 8, '2026-03-31', 'Q1 2026', 88.00, 'Strong database development skills', 1),
(3, 7, '2026-03-31', 'Q1 2026', 92.50, 'Excellent coding skills and teamwork', 1),
(4, 10, '2026-03-31', 'Q1 2026', 85.50, 'Good recruitment coordination', 2),
(5, 12, '2026-03-31', 'Q1 2026', 89.50, 'Accurate financial reporting', 3),
(6, 11, '2026-03-31', 'Q1 2026', 90.00, 'Excellent financial analysis', 3),
(7, 13, '2026-03-31', 'Q1 2026', 78.50, 'Needs improvement in campaign reporting', 4),
(8, 14, '2026-03-31', 'Q1 2026', 86.00, 'Good operational performance', 5),
(9, 15, '2026-03-31', 'Q1 2026', 95.00, 'Outstanding analytical performance', 6);








-- ==========================================
-- 8. RESET SERIAL ID SEQUENCES
-- ==========================================

SELECT setval(pg_get_serial_sequence('departments', 'department_id'),
              (SELECT MAX(department_id) FROM departments));

SELECT setval(pg_get_serial_sequence('employees', 'employee_id'),
              (SELECT MAX(employee_id) FROM employees));

SELECT setval(pg_get_serial_sequence('projects', 'project_id'),
              (SELECT MAX(project_id) FROM projects));

SELECT setval(pg_get_serial_sequence('attendance', 'attendance_id'),
              (SELECT MAX(attendance_id) FROM attendance));

SELECT setval(pg_get_serial_sequence('salary_records', 'salary_record_id'),
              (SELECT MAX(salary_record_id) FROM salary_records));

SELECT setval(pg_get_serial_sequence('performance_records', 'performance_id'),
              (SELECT MAX(performance_id) FROM performance_records));