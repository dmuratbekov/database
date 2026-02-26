-- One-to-many relationships
-- Parent table (one side)
CREATE TABLE departments (
	dept_id SERIAL PRIMARY KEY,
	dept_name VARCHAR (100) NOT NULL,
	manager_name VARCHAR (100),
	budget DECIMAL (10,2)
);

-- Child table (many side)
CREATE TABLE employees (
	emp_id SERIAL PRIMARY KEY,
	first_name VARCHAR (50) NOT NULL,
	last_name VARCHAR (50) NOT NULL,
	position VARCHAR(100),
	salary DECIMAL(10,2),
	hire_date DATE DEFAULT CURRENT_DATE,
	dept_id INTEGER NOT NULL, -- Foreign key
	FOREIGN KEY (dept_id) REFERENCES departments (dept_id) ON DELETE RESTRICT
);

-- 
-- Parent table
CREATE TABLE blog posts (
	post_id SERIAL PRIMARY KEY,
	title VARCHAR (200) NOT NULL,
	content TEXT,
	author VARCHAR(100),
	published_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

--Child table
CREATE TABLE comments (
	comment_id SERIAL PRIMARY KEY,
	post_id INTEGER NOT NULL, Foreign key
	commenter_name VARCHAR (100),
	comment_text TEXT NOT NULL,
	comment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
	FOREIGN KEY (post_id) REFERENCES blog_posts (post_id) ON DELETE CASCADE
);


-- Another example usage:
-- -Insert departments.
INSERT INTO departments (dept_name, manager_name, budget) VALUES
	('Engineering', 'Alice Johnson', 500000.00),
	('Marketing', 'Bob Wilson', 200000.00);

-- Insert multiple employees for one department.
INSERT INTO employees (first_name, last name, position, salary, dept_id) VALUES
	('John', 'Smith', 'Software Engineer', 75000.00, 1),
	('Jane', 'Doe', 'Senior Developer', 85000.00, 1),
	('Mike', 'Brown', 'DevOps Engineer', 80000.00, 1),
	('Sarah', 'Davis', 'Marketing Specialist', 55000.00, 2);

-- Query to see the relationship
SELECT d.dept_name, e.first_name, e.last_name, e.position
FROM departments d
JOIN employees e ON d.dept_id = e.dept_id
ORDER BY d.dept_name, e.last_name;