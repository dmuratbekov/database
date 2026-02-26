-- Bulk Operation
-- Example:
COPY Students(first_name, last_name, birth_date)
FROM '/path/to/students.csv'
DELIMITER ','
CSV HEADER;

-- Bulk Update
UPDATE Students
SET last_name = 'Bekov'
WHERE last_name IN ('Uulu', 'Isakov');

-- Bulk Delete
DELETE FROM Students
WHERE student_id IN (2, 3, 5)
