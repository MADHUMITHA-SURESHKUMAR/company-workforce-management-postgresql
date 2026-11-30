
-- 1. Departments
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) UNIQUE NOT NULL,
    location VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Employees
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    phone VARCHAR(15) UNIQUE,
    date_of_birth DATE NOT NULL,
    joining_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(10,2) NOT NULL CHECK (salary > 0),
    department_id INT REFERENCES departments(department_id),
    manager_id INT REFERENCES employees(employee_id),
    employment_status VARCHAR(20) DEFAULT 'Active'
        CHECK (employment_status IN ('Active', 'Inactive')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 3. Projects
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) UNIQUE NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(12,2) NOT NULL CHECK (budget > 0),
    project_status VARCHAR(30) DEFAULT 'Planned'
        CHECK (project_status IN ('Planned', 'In Progress', 'Completed', 'On Hold')),
    department_id INT REFERENCES departments(department_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CHECK (end_date IS NULL OR end_date >= start_date)
);

-- 4. Employee Projects
CREATE TABLE employee_projects (
    employee_id INT REFERENCES employees(employee_id),
    project_id INT REFERENCES projects(project_id),
    assigned_date DATE DEFAULT CURRENT_DATE,
    role VARCHAR(100) NOT NULL,
    allocation_percentage NUMERIC(5,2)
        CHECK (allocation_percentage > 0 AND allocation_percentage <= 100),
    PRIMARY KEY (employee_id, project_id)
);

-- 5. Attendance
CREATE TABLE attendance (
    attendance_id SERIAL PRIMARY KEY,
    employee_id INT NOT NULL REFERENCES employees(employee_id),
    attendance_date DATE NOT NULL DEFAULT CURRENT_DATE,
    check_in TIME,
    check_out TIME,
    attendance_status VARCHAR(20) NOT NULL
        CHECK (attendance_status IN ('Present', 'Absent', 'Leave', 'Work From Home')),
    UNIQUE (employee_id, attendance_date),
    CHECK (check_out IS NULL OR check_in IS NULL OR check_out > check_in)
);

-- 6. Salary Records
CREATE TABLE salary_records (
    salary_record_id SERIAL PRIMARY KEY,
    employee_id INT NOT NULL REFERENCES employees(employee_id),
    salary NUMERIC(10,2) NOT NULL CHECK (salary > 0),
    effective_from DATE NOT NULL,
    effective_to DATE,
    revision_reason VARCHAR(150),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CHECK (effective_to IS NULL OR effective_to >= effective_from),
    UNIQUE (employee_id, effective_from)
);

-- 7. Performance Records
CREATE TABLE performance_records (
    performance_id SERIAL PRIMARY KEY,
    employee_id INT NOT NULL REFERENCES employees(employee_id),
    review_date DATE NOT NULL,
    review_period VARCHAR(50) NOT NULL,
    performance_score NUMERIC(4,2) NOT NULL
        CHECK (performance_score BETWEEN 0 AND 100),
    feedback TEXT,
    reviewed_by INT REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (employee_id, review_period)
);
