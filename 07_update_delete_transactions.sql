USE employee_portfolio;

-- Example UPDATE: run this to increase one employee's salary
UPDATE employees
SET salary = salary + 2000
WHERE employee_id = 105;

-- Verify the updated row
SELECT employee_id, employee_name, salary
FROM employees
WHERE employee_id = 105;

-- Safe transaction example: demonstrate rollback
START TRANSACTION;

UPDATE employees
SET salary = salary + 500
WHERE employee_id = 104;

-- Check the temporary value before deciding
SELECT employee_id, employee_name, salary
FROM employees
WHERE employee_id = 104;

-- ROLLBACK cancels the change. Use COMMIT instead only when
-- you intentionally want to save a transaction.
ROLLBACK;

-- Example DELETE statement (commented out to protect sample data).
-- Uncomment only if you want to practise deleting a record:
-- DELETE FROM employees WHERE employee_id = 108;
