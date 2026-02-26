-- 1: Inline constraint during table creation
-- parent table
CREATE TABLE department (
	dept_id SERIAL PRIMARY KEY,
	dept_name VARCHAR(100) NOT NULL,
	location varchar(100)
);

-- child table
CREATE TABLE employees (
	emp_id SERIAL PRIMARY KEY,
	first_name VARCHAR(50) NOT NULL,
	last_name VARCHAR(50) NOT NULL,
	dept_id INTEGER REFERENCES department(dept_id)
)

-- 2: Table-level constraint during creation
CREATE TABLE employees (
	emp_id SERIAL PRIMARY KEY,
	first_name VARCHAR(50) NOT NULL,
	last_name VARCHAR(50) NOT NULL,
	dept_id INTEGER
	FOREIGN KEY (dept_id) REFERENCES department(dept_id)
)

-- 3: Adding constraint to existing table
ALTER TABLE employees
ADD CONSTRAINT fk_employee_department
FOREIGN KEY (dept_id) REFERENCES departments(dept_id)

-- 4: Named constraint during table creation
CREATE TABLE employees (
	emp_id SERIAL PRIMARY KEY,
	first_name VARCHAR(50) NOT NULL,
	last_name VARCHAR(50) NOT NULL,
	dept_id INTEGER,
	CONSTRAINT fk_employee_department
		FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
)

