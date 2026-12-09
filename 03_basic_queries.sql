USE employee_portfolio;

-- Display all employees
SELECT * FROM employees;

-- Select only required columns
SELECT employee_name, salary FROM employees;

-- Filter employees whose salary is above 40000
SELECT * FROM employees
WHERE salary > 40000;

-- Employees hired on or after 1 January 2023
SELECT * FROM employees
WHERE hire_date >= '2023-01-01';

-- Sort employees by salary, highest first
SELECT employee_name, salary
FROM employees
ORDER BY salary DESC;

-- Display unique department IDs
SELECT DISTINCT department_id
FROM employees;

-- Search names beginning with 'P'
SELECT * FROM employees
WHERE employee_name LIKE 'P%';

-- Display employees within a salary range
SELECT * FROM employees
WHERE salary BETWEEN 40000 AND 60000;
