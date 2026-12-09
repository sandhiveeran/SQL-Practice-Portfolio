USE employee_portfolio;

INSERT INTO departments (department_id, department_name, location) VALUES
(1, 'IT', 'Chennai'),
(2, 'HR', 'Bengaluru'),
(3, 'Finance', 'Hyderabad'),
(4, 'Marketing', 'Chennai');

-- Insert managers first because manager_id references employees
INSERT INTO employees
(employee_id, employee_name, email, salary, hire_date, department_id, manager_id)
VALUES
(101, 'Arun Kumar', 'arun@example.com', 65000, '2022-04-11', 1, NULL),
(102, 'Meena Raj', 'meena@example.com', 60000, '2021-08-19', 2, NULL),
(103, 'Karthik S', 'karthik@example.com', 72000, '2020-02-03', 3, NULL);

INSERT INTO employees
(employee_id, employee_name, email, salary, hire_date, department_id, manager_id)
VALUES
(104, 'Priya M', 'priya@example.com', 42000, '2023-01-16', 1, 101),
(105, 'Rahul P', 'rahul@example.com', 38000, '2023-06-20', 1, 101),
(106, 'Divya R', 'divya@example.com', 40000, '2022-11-07', 2, 102),
(107, 'Sanjay V', 'sanjay@example.com', 45000, '2024-03-12', 4, NULL),
(108, 'Nisha K', 'nisha@example.com', 50000, '2021-12-01', 3, 103);
