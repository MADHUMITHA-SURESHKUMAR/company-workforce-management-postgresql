# Company Workforce Management System – PostgreSQL

A practical relational database project built using **PostgreSQL** to manage company workforce information, including employees, departments, projects, attendance, salaries, and performance records.

This project demonstrates database design and hands-on SQL skills through realistic business scenarios.

## Project Objectives

- Design a relational database with appropriate relationships and constraints.
- Store and manage company workforce information.
- Retrieve and analyse data using SQL queries.
- Demonstrate intermediate and advanced PostgreSQL concepts.
- Implement stored procedures and triggers.

## Database Tables

The database contains seven main tables:

| Table | Purpose |
|---|---|
| departments | Stores department information |
| employees | Stores employee details |
| projects | Stores company projects |
| employee_projects | Maps employees to projects |
| attendance | Records employee attendance |
| salary_records | Stores salary information |
| performance_records | Stores employee performance details |

## SQL Concepts Demonstrated

- Database and table creation
- Data types and constraints
- INSERT, UPDATE, DELETE and SELECT
- Filtering, sorting and DISTINCT
- Aggregate functions and GROUP BY
- INNER, LEFT, RIGHT and FULL JOIN
- Subqueries and Common Table Expressions (CTEs)
- Recursive CTEs
- Window functions: ROW_NUMBER, RANK, DENSE_RANK, LAG, LEAD, NTILE and more
- Index creation and query analysis using EXPLAIN
- Stored procedures
- Trigger functions and triggers
- Transactions and data validation

## Project Structure

```text
company-workforce-management-postgresql/
│
├── README.md
├── LICENSE
├── .gitignore
│
├── sql/
│   ├── 01_schema.sql
│   ├── 02_sample_data.sql
│   ├── 03_basic_queries.sql
│   ├── 04_joins_aggregations.sql
│   ├── 05_subqueries_ctes.sql
│   ├── 06_window_functions.sql
│   ├── 07_indexes.sql
│   ├── 08_procedures_triggers.sql
│   └── 09_validation.sql
│
└── docs/
    └── schema_relationships.md
```

## Technologies Used

- PostgreSQL 18
- pgAdmin 4
- SQL
- Git and GitHub

## How to Run the Project

1. Install PostgreSQL and open pgAdmin 4.
2. Create a new database.
3. Open the Query Tool for that database.
4. Execute the SQL scripts in the following order:

   1. `01_schema.sql`
   2. `02_sample_data.sql`
   3. `03_basic_queries.sql`
   4. `04_joins_aggregations.sql`
   5. `05_subqueries_ctes.sql`
   6. `06_window_functions.sql`
   7. `07_indexes.sql`
   8. `08_procedures_triggers.sql`
   9. `09_validation.sql`

## Project Validation

The project includes validation queries to check the records stored across all seven tables.

The sample dataset contains **83 records** across the seven tables.

## Author

**Madhumitha S.**

B.E. Computer Science and Engineering

[GitHub Profile](https://github.com/MADHUMITHA-SURESHKUMAR)
