-- MySQL queries for the employee and department tables.
-- Assumes employee(id, name, age, department_id) and
-- department(id, name, number_of_employees), with employee.department_id
-- referencing department.id.

-- Keep the denormalized department employee count in sync with employee rows.
-- Departments with no employees are set to zero.
UPDATE department AS d
LEFT JOIN (
    SELECT department_id, COUNT(*) AS employee_count
    FROM employee
    GROUP BY department_id
) AS e ON e.department_id = d.id
SET d.number_of_employees = COALESCE(e.employee_count, 0);

-- List employees with their department.
SELECT
    e.id AS employee_id,
    e.name AS employee_name,
    e.age,
    d.id AS department_id,
    d.name AS department_name
FROM employee AS e
JOIN department AS d ON d.id = e.department_id
ORDER BY d.name, e.name;

-- Return each department that currently has more than 557 employees.
-- The count is computed from employee rows rather than relying on a cached value.
SELECT
    d.id AS department_id,
    d.name AS department_name,
    COUNT(e.id) AS employee_count
FROM department AS d
JOIN employee AS e ON e.department_id = d.id
GROUP BY d.id, d.name
HAVING COUNT(e.id) > 557
ORDER BY employee_count DESC, d.name;
