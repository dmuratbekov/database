-- CSV Export Examples:
-- Basic CSV export with headers
COPY products TO '/tmp/products.csv' WITH CSV HEADER;

-- CSV export with custom quote character and delimiter
COPY customers TO '/tmp/customers.csv' 
WITH CSV HEADER DELIMITER ';' QUOTE '"';

-- Export with custom date format
COPY orders TO '/tmp/orders.csv' 
WITH CSV HEADER FORCE_QUOTE (order_date);



-- CSV Import Examples:
-- Basic CSV import (assuming table already exists)
COPY products FROM '/tmp/products.csv' WITH CSV HEADER;

-- Import with error handling - skip bad rows
COPY products FROM '/tmp/products_with_errors.csv' 
WITH CSV HEADER ON_ERROR IGNORE;

-- Import with specific encoding
COPY products FROM '/tmp/products_utf8.csv' 
WITH CSV HEADER ENCODING 'UTF8';



-- Handling special cases:
-- Deal with embedded commas and quotes
COPY customer_feedback TO '/tmp/feedback.csv' 
WITH CSV HEADER DELIMITER ',' QUOTE '"' ESCAPE '"';

-- Custom NULL representation
COPY sales_data FROM '/tmp/sales.csv' 
WITH CSV HEADER NULL 'NULL';


