-- Creating table
CREATE TABLE students (
	student_id SERIAL PRIMARY KEY,
	first_name VARCHAR(50) NOT NULL,
	last_name VARCHAR(50) NOT NULL,
	email VARCHAR(100) UNIQUE NOT NULL,
	faculty VARCHAR(100)
);

CREATE TABLE test_table (
	user_id SERIAL PRIMARY KEY,
	user_name VARCHAR(50) NOT NULL
)
-- Dropping table
DROP TABLE test_table;

-- To avoid errors if the table might not exist, use IF EXISTS:
DROP TABLE IF EXISTS non_existing_table;


-- Altering Table Structure
-- Common Use Cases and Syntax:

-- 1) Adding a Column:
ALTER TABLE students
ADD COLUMN date_of_birth DATE;

-- 2) Dropping a Column:
ALTER TABLE students
DROP COLUMN faculty;

-- 3) Changing a Column's Data Type:
ALTER TABLE students
ALTER COLUMN first_name TYPE TEXT;

-- 4) Adding a Constraint:
ALTER TABLE students
ADD CONSTRAINT unique_student_email UNIQUE (email);

-- 5) Renaming a Column or Table
ALTER TABLE students 
RENAME COLUMN email TO email_address;

ALTER TABLE students 
RENAME TO university_students;

-- Temporary Tables
-- Syntax:
-- CREATE TEMP TABLE temp_table_name (
--     column1 datatype,
--     ...
-- );


