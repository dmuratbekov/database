-- SELECT statements
-- Select all columns from the employees table:
SELECT * FROM employees;

-- Select specific columns (name and department):
SELECT name, department FROM employees;

-- Perform calculations on the fly. This query calculates a 10% bonus for each employee:
SELECT name, salary, salary * 0.10 AS potential_bonus
FROM employees;


-- WHERE clause conditions
-- Find all employees in the 'Sales' department:44
SELECT name, salary
FROM employees
WHERE department = 'Sales';

-- Find employees with a salary greater than 75,000 in the 'Engineering' department:
SELECT name
FROM employees
WHERE salary > 75000 AND department = 'Engineering';

-- Find products with a price between 20 and 50 dollars:
SELECT product_name, price
FROM products
WHERE price BETWEEN 20 AND 50;


-- Pattern matching (LIKE, ILIKE)
-- Find customers whose name starts with 'Bra' (e.g., Brad, Brandon):
SELECT customer_name
FROM customers
WHERE customer_name LIKE 'Bra%';

-- Find products whose name ends with 'berry' (e.g., Strawberry, Blueberry):
SELECT product_name
FROM products
WHERE product_name LIKE '%berry';

-- Find email addresses from Gmail (case-insensitive):
SELECT email
FROM users
WHERE email ILIKE '%@gmail.com';


-- Regular expressions
-- Find names that start with 'A' or 'B':
SELECT name
FROM employees
WHERE name ~ '^[AB]';

-- Find email addresses that are valid (a simple check):
SELECT email
FROM users
WHERE email ~* '^[A-Z0-9._%+-]+@[A-Z0-9.-]+\.[A-Z]{2,}$';


-- IN operator
SELECT name, department
FROM employees
WHERE department_id IN (3, 5, 7);

-- Or with a subquery
SELECT name
FROM employees
WHERE id IN (SELECT employee_id FROM sales WHERE amount > 1000);

-- EXISTS operator
SELECT name
FROM employees e
WHERE EXISTS (
  SELECT 1
  FROM sales s
  WHERE s.employee_id = e.id AND s.amount > 1000
);


-- CASE statements
SELECT name, salary,
  CASE
    WHEN salary > 100000 THEN 'Senior'
    WHEN salary BETWEEN 60000 AND 100000 THEN 'Mid-Level'
    ELSE 'Junior'
  END AS employee_level
FROM employees;


-- Common Table Expressions (CTEs)
WITH department_averages AS (
  SELECT
    department,
    AVG(salary) AS avg_salary
  FROM employees
  GROUP BY department
)

SELECT
  e.name,
  e.salary,
  e.department,
  da.avg_salary
FROM employees e
JOIN department_averages da ON e.department = da.department
WHERE e.salary > da.avg_salary;

