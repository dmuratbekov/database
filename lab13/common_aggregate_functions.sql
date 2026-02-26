-- Common Aggregate Functions

-- COUNT() - Counting Rows:
-- Count total number of employees
SELECT COUNT(*) AS total_employees 
FROM employees;

-- Count employees with non-NULL email addresses
SELECT COUNT(email) AS employees_with_email 
FROM employees;

-- Count unique departments
SELECT COUNT(DISTINCT department) AS unique_departments 
FROM employees;


-- SUM() - Calculating Totals:
-- Calculate total salary expenditure
SELECT SUM(salary) AS total_salaries 
FROM employees;

-- Calculate total sales by department
SELECT department, SUM(sales_amount) AS total_sales
FROM sales_data
GROUP BY department;


-- AVG() - Calculating Averages
-- Calculate average salary
SELECT AVG(salary) AS average_salary 
FROM employees;

-- Calculate average age by department
SELECT department, AVG(age) AS avg_age
FROM employees
GROUP BY department;


-- MAX() and MIN() - Finding Extremes:
-- Find highest and lowest salaries
SELECT 
    MAX(salary) AS highest_salary,
    MIN(salary) AS lowest_salary
FROM employees;

-- Find the most recent hire date by department
SELECT department, MAX(hire_date) AS latest_hire
FROM employees
GROUP BY department;