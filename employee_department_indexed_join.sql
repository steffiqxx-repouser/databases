-- MySQL indexed INNER JOIN example.
-- Assumes employee(id, name, age, department_id) and
-- department(id, name), with department.id as a primary key.

-- Index the employee foreign key used for filtering and joining.
CREATE INDEX idx_employee_department_id ON employee (department_id);

-- Inspect the optimizer plan; it can choose a table scan for very small tables.
EXPLAIN
SELECT
    e.id AS employee_id,
    e.name AS employee_name,
    d.id AS department_id,
    d.name AS department_name
FROM employee AS e
INNER JOIN department AS d ON d.id = e.department_id
WHERE e.department_id = 10
ORDER BY e.name;

-- Execute the same indexed join.
SELECT
    e.id AS employee_id,
    e.name AS employee_name,
    d.id AS department_id,
    d.name AS department_name
FROM employee AS e
INNER JOIN department AS d ON d.id = e.department_id
WHERE e.department_id = 10
ORDER BY e.name;
