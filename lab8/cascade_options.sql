-- ON DELETE Options:
-- CASCADE - Automatically delete child records when parent is deleted
CREATE TABLE employees (
	emp_id SERIAL PRIMARY KEY,
	first_name VARCHAR(50) NOT NULL,
	last_name VARCHAR(50) NOT NULL,
	dept_id INTEGER REFERENCES departments(dept_id) ON DELETE CASCADE
);

DELETE FROM departments WHERE dept_id = 1;


-- SET NULL - Set foreign key to NULL when parent is deleted
CREATE TABLE employees (
	emp_id SERIAL PRIMARY KEY,
	first_name VARCHAR(50) NOT NULL,
	last_name VARCHAR(50) NOT NULL,
	dept_id INTEGER REFERENCES departments(dept_id) ON DELETE SET NULL
);

DELETE FROM departments WHERE dept_id = 1;


-- SET DEFAULT - Set foreign key to its default value when parent is deleted
CREATE TABLE employees (
	emp_id SERIAL PRIMARY KEY,
	first_name VARCHAR(50) NOT NULL,
	last_name VARCHAR(50) NOT NULL,
	dept_id INTEGER DEFAULT 0 REFERENCES departments(dept_id) ON DELETE SET DEFAULT
);


-- RESTRICT (default) - Prevent deletion of parent if child records exist
CREATE TABLE employees (
	emp_id SERIAL PRIMARY KEY,
	first_name VARCHAR(50) NOT NULL,
	last_name VARCHAR(50) NOT NULL,
	dept_id INTEGER REFERENCES departments(dept_id) ON DELETE RESTRICT
);

DELETE FROM departments WHERE dept_id = 1;


-- ON UPDATE Options:
-- CASCADE - Update foreign key values when parent key changes
CREATE TABLE employees (
	emp_id SERIAL PRIMARY KEY,
	first_name VARCHAR(50) NOT NULL,
	last_name VARCHAR(50) NOT NULL,
	dept_id INTEGER REFERENCES departments(dept_id) ON UPDATE CASCADE
);

UPDATE departments SET dept_id = 100 WHERE dept_id = 1;


-- Combined CASCADE options:
CREATE TABLE employees (
	emp_id SERIAL PRIMARY KEY,
	first_name VARCHAR(50) NOT NULL,
	last_name VARCHAR(50) NOT NULL,
	dept_id INTEGER REFERENCES departments(dept_id)
		ON DELETE CASCADE
		ON UPDATE CASCADE
);