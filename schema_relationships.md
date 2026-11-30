

\# Database Schema Relationships



This project uses a relational database design with seven main tables.



\## 1. Departments

\- Primary Key: department\_id

\- Stores department names and locations.

\- One department can have many employees and projects.



\## 2. Employees

\- Primary Key: employee\_id

\- Foreign Key: department\_id references departments.

\- Foreign Key: manager\_id references employees.

\- Stores employee details and reporting relationships.



\## 3. Projects

\- Primary Key: project\_id

\- Foreign Key: department\_id references departments.

\- Stores project information, budgets and status.



\## 4. Employee Projects

\- Composite Primary Key: employee\_id, project\_id

\- Foreign Keys reference employees and projects.

\- Connects employees with their assigned projects.



\## 5. Attendance

\- Primary Key: attendance\_id

\- Foreign Key: employee\_id references employees.

\- Stores employee attendance records.

\- Each employee can have one attendance record per date.



\## 6. Salary Records

\- Primary Key: salary\_record\_id

\- Foreign Key: employee\_id references employees.

\- Stores salary history and revision details.



\## 7. Performance Records

\- Primary Key: performance\_id

\- Foreign Keys: employee\_id and reviewed\_by reference employees.

\- Stores employee performance reviews.



\## Relationship Summary



\- Departments → Employees: One-to-Many

\- Departments → Projects: One-to-Many

\- Employees → Projects: Many-to-Many through employee\_projects

\- Employees → Attendance: One-to-Many

\- Employees → Salary Records: One-to-Many

\- Employees → Performance Records: One-to-Many

\- Employees → Employees: Self-referencing manager relationship



