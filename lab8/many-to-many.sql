-- Many-to-many relationships
-- Example:

-- First parent table
CREATE TABLE students (
	student_id SERIAL PRIMARY KEY,
	first_name VARCHAR (50) NOT NULL,
	last_name VARCHAR (50) NOT NULL,
	email VARCHAR(100) UNIQUE,
	enrollment_date DATE DEFAULT CURRENT_DATE
);

-- Second parent table
CREATE TABLE courses (
	course_id SERIAL PRIMARY KEY,
	course_code VARCHAR (10) UNIQUE NOT NULL,
	course_name VARCHAR (100) NOT NULL,
	credits INTEGER NOT NULL,
	instructor VARCHAR(100)
);

-- Junction table for many-to-many relationship
CREATE TABLE student_enrollments (
	enrollment_id SERIAL PRIMARY KEY,
	student_id INTEGER NOT NULL,
	course_id INTEGER NOT NULL,
	enrollment_date DATE DEFAULT CURRENT_DATE,
	grade CHAR(2),
	FOREIGN KEY (student_id) REFERENCES students (student_id) ON DELETE CASCADE,
	FOREIGN KEY (course_id) REFERENCES courses (course_id) ON DELETE CASCADE,
	UNIQUE (student_id, course_id)
);


-- Example usage:
-- Insert sample data
INSERT INTO students (first_name, last_name, email) VALUES
	('Alice', 'Johnson', 'alice@university.edu'),
	('Bob', 'Smith', 'bob@university.edu'),
	('Carol', 'Wilson', 'carol@university.edu');

INSERT INTO courses (course_code, course_name, credits, instructor) VALUES
	('CS101', 'Introduction to Programming', 3, 'Dr. Brown'),
	('CS201', 'Data Structures', 4, 'Dr. Davis'),
	('MATH181', 'Calculus I', 4, 'Dr. Wilson');

-- Enroll students in multiple courses
INSERT INTO student_enrollments (student_id, course_id, grade) VALUES
	(1, 1, 'A'), --Alice in CS101
	(1, 2, 'B+'), Alice in CS201
	(2, 1, 'A-'), Bob in CS101
	(2, 3, 'B'), Bob in MAΤΗ101
	(3, 2, 'A'), Carol in CS201
	(3, 3, 'A-'); Carol in MATH101

-- Complex query showing many-to-many relationships
SELECT
	s.first_name || || s.last_name AS student name,
	c.course_code,
	c.course_name,
	se.grade,
	se.enrollment_date
FROM students s
JOIN student_enrollments se ON s.student_id = se.student_id
JOIN courses c ON se.course_id=c.course_id
ORDER BY s.last_name, c.course_code;

-- Find all students in a specific course
SELECT s.first_name, s.last_name, se.grade
FROM students s
JOIN student_enrollments se ON s.student_id = se.student_id
JOIN courses c ON se.course_id=c.course_id
WHERE c.course_code = 'CS101';

-- Find all courses for a specific student
SELECT c.course_code, c.course_name, c.credits, se.grade
FROM courses c
JOIN student_enrollments se ON c.course_id se.course_id
JOIN students s ON se.student_ids.student_id
WHERE s.email = 'alice@university.edu';