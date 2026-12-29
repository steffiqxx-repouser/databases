-- MySQL LEFT OUTER JOIN example.
-- Assumes employee(id, name, age, department_id) and department(id, name),
-- with employee.department_id referencing department.id.

-- List adult employees and their department, including employees without one.
SELECT
    e.id AS employee_id,
    e.name AS employee_name,
    e.age,
    d.id AS department_id,
    d.name AS department_name
FROM employee AS e
LEFT OUTER JOIN department AS d ON d.id = e.department_id
WHERE e.age >= 18
ORDER BY e.name;
