-- ============================================================
-- COMPLETE MYSQL BASIC SQL DEMONSTRATION FILE
-- Covers:
-- 1. CREATE DATABASE / SHOW DATABASES / USE
-- 2. CREATE TABLE (with primary keys)
-- 3. INSERT / SELECT / UPDATE / DELETE
-- 4. TRUNCATE TABLE
-- 5. DROP TABLE
-- 6. ADD / MODIFY / DROP COLUMNS
-- 7. ADD / DROP KEYS (PRIMARY KEY, UNIQUE, FOREIGN KEY)
-- 8. FOREIGN KEY RELATIONSHIPS
-- 9. JOIN OPERATIONS
-- ============================================================


-- --------------------------------
-- 1. DATABASE CREATION
-- --------------------------------

SHOW DATABASES;

CREATE DATABASE IF NOT EXISTS company_db;

SHOW CREATE DATABASE company_db;

USE company_db;


-- --------------------------------
-- 2. FIRST TABLE: employees
-- --------------------------------

CREATE TABLE employees (
    emp_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_name VARCHAR(100) NOT NULL,
    department VARCHAR(50),
    salary INT NOT NULL,
    hire_date DATE
);

DESCRIBE employees;

SHOW CREATE TABLE employees;


-- --------------------------------
-- 3. INSERT DATA INTO employees
-- --------------------------------

INSERT INTO employees (emp_name, department, salary, hire_date)
VALUES
('Alice Johnson', 'HR', 45000, '2020-06-10'),
('Bob Williams', 'Engineering', 70000, '2019-03-15'),
('Charlie Brown', 'Engineering', 65000, '2021-09-20'),
('Diana Smith', 'Marketing', 50000, '2022-01-11');


-- --------------------------------
-- 4. SELECT (READ)
-- --------------------------------

SELECT * FROM employees;

SELECT emp_name, salary FROM employees;

SELECT * FROM employees WHERE salary > 50000;


-- --------------------------------
-- 5. UPDATE
-- --------------------------------

UPDATE employees
SET salary = 72000
WHERE emp_name = 'Charlie Brown';

SELECT * FROM employees WHERE emp_name = 'Charlie Brown';


-- --------------------------------
-- 6. DELETE
-- --------------------------------

DELETE FROM employees
WHERE emp_id = 4;

SELECT * FROM employees;


-- --------------------------------
-- 7. TRUNCATE TABLE
-- (Deletes all rows but keeps the structure)
-- --------------------------------

-- Example (commented so you don't accidentally erase data):
-- TRUNCATE TABLE employees;


-- --------------------------------
-- 8. DROP TABLE
-- (Deletes table and structure entirely)
-- --------------------------------

-- Example (commented):
-- DROP TABLE employees;


-- --------------------------------
-- 9. ALTER TABLE – ADD / UPDATE / REMOVE COLUMNS
-- --------------------------------

-- Add a new column
ALTER TABLE employees
ADD COLUMN email VARCHAR(150);

-- Modify an existing column datatype
ALTER TABLE employees
MODIFY COLUMN salary BIGINT;

-- Rename a column
ALTER TABLE employees
CHANGE COLUMN department dept_name VARCHAR(100);

-- Drop a column
ALTER TABLE employees
DROP COLUMN email;


-- --------------------------------
-- 10. ALTER TABLE – ADD / REMOVE KEYS
-- --------------------------------

-- Add UNIQUE KEY
ALTER TABLE employees
ADD UNIQUE(emp_name);

-- Drop UNIQUE KEY
ALTER TABLE employees
DROP INDEX emp_name;

-- Add new PRIMARY KEY (only if none exists)
-- ALTER TABLE employees ADD PRIMARY KEY(emp_id);

-- Add NEW FOREIGN KEY
-- (Example foreign key added later using 'projects' table)

-- Drop FOREIGN KEY
-- ALTER TABLE projects DROP FOREIGN KEY fk_project_emp;


-- --------------------------------
-- 11. SECOND TABLE: projects (FOREIGN KEY DEMO)
-- --------------------------------

CREATE TABLE projects (
    project_id INT PRIMARY KEY AUTO_INCREMENT,
    project_name VARCHAR(100),
    budget INT,
    emp_id INT
);

-- Add foreign key AFTER table creation
ALTER TABLE projects
ADD CONSTRAINT fk_project_emp
FOREIGN KEY (emp_id) REFERENCES employees(emp_id);

SHOW CREATE TABLE projects;


-- --------------------------------
-- 12. INSERT DATA INTO projects
-- --------------------------------

INSERT INTO projects (project_name, budget, emp_id)
VALUES
('AI Research Project', 150000, 2),
('Marketing Campaign 2025', 50000, 1),
('Backend System Upgrade', 100000, 3);


-- --------------------------------
-- 13. JOINS
-- --------------------------------

-- INNER JOIN: Only matching rows
SELECT 
    employees.emp_id,
    employees.emp_name,
    projects.project_name,
    projects.budget
FROM employees
INNER JOIN projects 
ON employees.emp_id = projects.emp_id;

-- LEFT JOIN: All employees + their projects (if any)
SELECT 
    employees.emp_name,
    projects.project_name
FROM employees
LEFT JOIN projects
ON employees.emp_id = projects.emp_id;

-- RIGHT JOIN: All projects + employee info (if any)
SELECT 
    employees.emp_name,
    projects.project_name
FROM employees
RIGHT JOIN projects
ON employees.emp_id = projects.emp_id;

-- FULL OUTER JOIN simulation (MySQL workaround)
SELECT * FROM employees
LEFT JOIN projects ON employees.emp_id = projects.emp_id

UNION

SELECT * FROM employees
RIGHT JOIN projects ON employees.emp_id = projects.emp_id;


-- --------------------------------
-- END OF SQL DEMONSTRATION FILE
-- --------------------------------
