-- MySQL RIGHT OUTER JOIN example.
-- Assumes employee(id, name, age, department_id) and department(id, name),
-- with employee.department_id referencing department.id.

-- List departments 2 through 4 and any employees assigned to them,
-- including departments that currently have no employees.
SELECT
    e.id AS employee_id,
    e.name AS employee_name,
    e.age,
    d.id AS department_id,
    d.name AS department_name
FROM employee AS e
RIGHT OUTER JOIN department AS d ON d.id = e.department_id
WHERE d.id BETWEEN 2 AND 4
ORDER BY d.id, e.name;
