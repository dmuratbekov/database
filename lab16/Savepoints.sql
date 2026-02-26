-- Creating and using savepoints:
BEGIN;

INSERT INTO customers (name, email) VALUES ('Alice', 'alice@email.com');

SAVEPOINT after_customer_insert;

INSERT INTO orders (customer_id, total) VALUES (1, 500.00);

-- Something went wrong with the order, rollback to savepoint
ROLLBACK TO SAVEPOINT after_customer_insert;

INSERT INTO orders (customer_id, total) VALUES (1, 300.00);

COMMIT;


-- Multiple savepoints:
BEGIN;

INSERT INTO products (name, price) VALUES ('Laptop', 999.99);
SAVEPOINT sp1;

INSERT INTO products (name, price) VALUES ('Mouse', 25.99);
SAVEPOINT sp2;

INSERT INTO products (name, price) VALUES ('Invalid Product', -50.00);

ROLLBACK TO SAVEPOINT sp2;

INSERT INTO products (name, price) VALUES ('Keyboard', 79.99);

COMMIT;


-- Releasing savepoints:
BEGIN;
INSERT INTO logs (message) VALUES ('Starting process');
SAVEPOINT process_start;

-- Do some work
INSERT INTO logs (message) VALUES ('Process completed');

-- If everything is OK, release the savepoint
RELEASE SAVEPOINT process_start;

COMMIT;
