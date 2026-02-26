-- First Normal Form
-- Example - Violating 1NF:
-- BAD: Multiple phone numbers in one column
CREATE TABLE students_bad (
	student_id INT PRIMARY KEY,
	name VARCHAR(100),
	phone_numbers TEXT 
); 


-- Example - Following 1NF:
-- GOOD: Atomic values
CREATE TABLE students (
	student_id INT PRIMARY KEY,
	name VARCHAR (100)
);

CREATE TABLE student_phones (
	student_id INT,
	phone_number VARCHAR (15),
	phone_type VARCHAR(20),
	PRIMARY KEY (student_id, phone_number),
	FOREIGN KEY (student_id) REFERENCES students (student_id)
);


-- Second Normal Form
-- Example - Violating 2NF:
-- BAD: course_name depends only on course id, not on the full primary key
CREATE TABLE enrollments_bad (
	student_id INT,
	course_id INT,
	course_name VARCHAR(106),
	grade CHAR(2),
	PRIMARY KEY (student id, course_id)
);

-- Example - Following 2NF:
-- GOOD: Separate tables
CREATE TABLE courses (
	course_id INT PRIMARY KEY,
	course_name VARCHAR(100),
	credits INT
);

CREATE TABLE enrollments (
	student_id INT,
	course_id INT,
	grade CHAR(2),
	PRIMARY KEY (student_id, course_id),
	FOREIGN KEY (student_id) REFERENCES students (student_id)
	FOREIGN KEY (course_id) REFERENCES courses (course_id)
);

-- Third Normal Form 
-- Example - Violating 3NF:
-- BAD: department_name depends on department_id, which depends on student_id
CREATE TABLE students_bad (
	student_id INT PRIMARY KEY,
	name VARCHAR(100),
	department_id INT,
	department_name VARCHAR(100)
);

-- Example - Following 3NF:
-- GOOD: Separate department information
CREATE TABLE departments (
	department_id INT PRIMARY KEY,
	department_name VARCHAR (100),
	department_head VARCHAR(100)
);

CREATE TABLE students (
	student_id INT PRIMARY KEY,
	name VARCHAR (100),
	department_id INT,
	FOREIGN KEY (department_id) REFERENCES departments (department_id)
);