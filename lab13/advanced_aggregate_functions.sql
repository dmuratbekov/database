-- Advanced Aggregate Functions

-- STRING_AGG() - Concatenating Strings:

-- List all employees in each department as a comma-separated string
SELECT department, STRING_AGG(first_name, ', ') AS employee_names
FROM employees
GROUP BY department;

-- Create a list of skills per employee (ordered alphabetically)
SELECT employee_id, STRING_AGG(skill_name, ', ' ORDER BY skill_name) AS skills
FROM employee_skills
GROUP BY employee_id;


-- ARRAY_AGG() - Creating Arrays:

-- Create an array of all salaries in each department
SELECT department, ARRAY_AGG(salary) AS salary_array
FROM employees
GROUP BY department;

-- Create ordered array of employee names
SELECT department, ARRAY_AGG(first_name ORDER BY last_name) AS employees
FROM employees
GROUP BY department;