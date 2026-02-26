-- Keep transactions short and focused:
-- Good: Short, focused transaction
BEGIN;
UPDATE inventory SET stock = stock - 1 WHERE product_id = 101;
INSERT INTO order_items (order_id, product_id, quantity) VALUES (1, 101, 1);
COMMIT;
-- Avoid: Long-running transactions that lock resources


-- Handle errors properly:
BEGIN;
DO $$
DECLARE
    insufficient_funds EXCEPTION;
    current_balance DECIMAL;
BEGIN
    SELECT balance INTO current_balance FROM accounts WHERE account_id = 1;
    
    IF current_balance < 100 THEN
        RAISE insufficient_funds;
    END IF;
    
    UPDATE accounts SET balance = balance - 100 WHERE account_id = 1;
    UPDATE accounts SET balance = balance + 100 WHERE account_id = 2;
    
EXCEPTION
    WHEN insufficient_funds THEN
        RAISE NOTICE 'Transaction failed: Insufficient funds';
        ROLLBACK;
END $$;


-- Use appropriate isolation levels:
-- For financial operations, use higher isolation
BEGIN TRANSACTION ISOLATION LEVEL SERIALIZABLE;
-- Critical financial operations here
COMMIT;
-- For reporting, READ COMMITTED is usually sufficient
BEGIN TRANSACTION ISOLATION LEVEL READ COMMITTED;
-- Generate reports here
COMMIT;


-- Use savepoints for complex operations
BEGIN;

INSERT INTO orders (customer_id, total) VALUES (1, 1000.00);

SAVEPOINT before_items;

INSERT INTO order_items (order_id, product_id, quantity) 
VALUES (currval('orders_id_seq'), 101, 2);

INSERT INTO order_items (order_id, product_id, quantity) 
VALUES (currval('orders_id_seq'), 102, 1);

COMMIT;


-- Monitor transaction locks and deadlocks:
-- Check for blocking transactions
SELECT 
    blocked_locks.pid AS blocked_pid,
    blocked_activity.usename AS blocked_user,
    blocking_locks.pid AS blocking_pid,
    blocking_activity.usename AS blocking_user,
    blocked_activity.query AS blocked_statement
FROM pg_catalog.pg_locks blocked_locks
JOIN pg_catalog.pg_stat_activity blocked_activity 
    ON blocked_activity.pid = blocked_locks.pid
JOIN pg_catalog.pg_locks blocking_locks 
    ON blocking_locks.locktype = blocked_locks.locktype
WHERE NOT blocked_locks.granted;


-- Use explicit transactions for multiple operations:
-- Good: Explicit transaction control
BEGIN;
INSERT INTO audit_log (action, timestamp) VALUES ('user_creation', NOW());
INSERT INTO users (name, email) VALUES ('John Doe', 'john@example.com');
INSERT INTO user_preferences (user_id, theme) VALUES (currval('users_id_seq'), 'dark');
COMMIT;

-- Avoid: Relying on autocommit for related operations
INSERT INTO audit_log (action, timestamp) VALUES ('user_creation', NOW());
-- If this fails, the audit log entry above is already committed
INSERT INTO users (name, email) VALUES ('John Doe', 'john@example.com');
