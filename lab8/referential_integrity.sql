-- Insert sample data into parent table
INSERT INTO departments (dept_name, location) VALUES
('Engineering', 'Building A'),
('Marketing', 'Building B'),
('HR', 'Building C');

-- This INSERT will work - references existing department
INSERT INTO employees (first_name, last_name, dept_id) VALUES
('John', 'Smith', 1);

-- This INSERT will FAIL - references non-existent department
INSERT INTO employees (first_name, last_name, dept_id) VALUES
('Jane', 'Doe', 99);

-- This DELETE will FAIL if there are employees in this department
DELETE FROM departments WHERE dept_id = 1;