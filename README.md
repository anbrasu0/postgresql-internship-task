PostgreSQL Installation and Setup

Objective

To install PostgreSQL and connect it using pgAdmin 4.

Tools Used

- PostgreSQL 19
- pgAdmin 4
- SQL

Tasks Completed

1. Installed PostgreSQL.
2. Connected to PostgreSQL using pgAdmin 4.
3. Listed default databases.
4. Created a database named "my_db1".
5. Created a table named "employees".
6. Inserted employee records.
7. Practiced SELECT, UPDATE and DELETE commands.

SQL Commands

SELECT datname FROM pg_database;

CREATE DATABASE my_db1;

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    age INT,
    department VARCHAR(50)
);

SELECT * FROM employees;

Learning Outcome

Learned PostgreSQL installation, database connection, database creation, table creation and basic SQL operations.
