-- Basic COPY syntax:
-- Export data to file
COPY table_name TO '/path/to/file.csv' WITH CSV HEADER;

-- Import data from file
COPY table_name FROM '/path/to/file.csv' WITH CSV HEADER;


-- Advanced COPY options:
-- Export with custom delimiter and null representation
COPY employees TO '/tmp/employees.txt' 
WITH DELIMITER '|' NULL 'N/A' CSV HEADER;

-- Import specific columns only
COPY employees(first_name, last_name, email) 
FROM '/tmp/new_employees.csv' WITH CSV HEADER;

-- Export query results
COPY (SELECT * FROM employees WHERE department = 'IT') 
TO '/tmp/it_employees.csv' WITH CSV HEADER;