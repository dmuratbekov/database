# Database Course

This repository contains all 17 laboratory works completed during the Database course.
Throughout the semester, I worked with PostgreSQL as the primary relational database management system. The labs gradually progressed from basic theoretical concepts to advanced SQL querying, transaction management, and database backup strategies.
The course combined theory and hands-on practice. I worked both with the psql command-line interface and pgAdmin 4 graphical tool, which allowed me to understand how PostgreSQL functions internally as well as how to manage it in a more visual environment.

---

## Lab 1 – Introduction to Relational Databases

In the first lab, I studied the fundamental concepts of databases and database management systems (DBMS). I learned what a database actually represents — an organized collection of structured data — and how a DBMS controls operations such as creating, reading, updating, and deleting data (CRUD operations).

I explored:
- The structure of relational databases
- Tables, rows, and columns
- Primary keys and foreign keys
- Relationship types (one-to-one, one-to-many, many-to-many)
- ACID properties
- Differences between SQL and NoSQL systems

---
## Lab 2 – Installing PostgreSQL and pgAdmin

In this lab, I installed PostgreSQL and configured the local server environment. I worked through:
- Installing PostgreSQL server
- Starting and managing the service
- Configuring user passwords
- Registering a server in pgAdmin
- Connecting via both GUI and command line

---
## Lab 3 – Working with psql

Here I began working directly with the PostgreSQL command-line interface (psql). I practiced:
- Connecting using connection parameters
- Using meta-commands like \l, \dt, \d
- Creating tables
- Inserting and selecting data
- Dropping tables

---
## Lab 4 – First SQL Queries

In this lab, I wrote my first structured queries. I worked with:
- SELECT statements
- WHERE filtering
- ORDER BY sorting
- LIMIT clause
- SQL comments

---
## Lab 5 – Managing Databases

This lab focused on database-level operations:
- CREATE DATABASE
- DROP DATABASE
- Switching databases
- Naming conventions
- Avoiding reserved keywords

---
## Lab 6 – Tables, Data Types and Constraints

Here I started designing real schemas. I practiced:
- Creating tables with CREATE TABLE
- Choosing correct data types (INTEGER, VARCHAR, DATE, BOOLEAN, SERIAL)
- Defining constraints (PRIMARY KEY, NOT NULL, UNIQUE, CHECK, FOREIGN KEY)
- Altering tables with ALTER TABLE

---
## Lab 7 – Primary Keys

In this lab, I studied primary keys in depth:
- Single-column primary keys
- Composite primary keys
- SERIAL and BIGSERIAL
- IDENTITY columns
- Adding primary keys to existing tables

---
## Lab 8 – Foreign Keys and Relationships

This lab focused on relationships between tables and referential integrity.
I worked with:
- Foreign key constraints
- ON DELETE CASCADE
- ON UPDATE CASCADE
- RESTRICT and SET NULL options
- One-to-one relationships
- One-to-many relationships
- Many-to-many relationships with junction tables

---
## Lab 9 – Database Design and Normalization

This was one of the most conceptual labs. I studied:
- Entity-Relationship modeling
- Identifying entities and attributes
- Normal forms (1NF, 2NF, 3NF)
- Eliminating redundancy
- Logical vs physical design

---
## Lab 10 – Viewing Database Structure

In this lab, I explored tools for analyzing schema structure:
- \dt and \d commands
- Viewing column metadata
- Understanding indexes
- Using ER diagrams in pgAdmin

---
## Lab 11 – Basic Data Operations

This lab focused on manipulating data:
- INSERT (single and multiple rows)
- UPDATE with conditions
- DELETE with WHERE
- Bulk insert
- COPY command basics

---
## Lab 12 – Querying Data in Depth

This lab expanded SQL capabilities:
- Advanced WHERE clauses
- Logical operators (AND, OR, NOT)
- BETWEEN
- IN and EXISTS
- LIKE and ILIKE
- Regular expressions
- CASE statements
- Common Table Expressions (CTE)

---
## Lab 13 – Aggregate Functions

Here I focused on data summarization:
- COUNT, SUM, AVG
- MIN and MAX
- GROUP BY
- HAVING
- STRING_AGG and ARRAY_AGG
- Handling NULL values
- Statistical aggregates
  
---
## Lab 14 – Joining Tables

This lab strengthened relational understanding. I practiced:
= INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- FULL OUTER JOIN
- CROSS JOIN
- Self joins
- Multi-table joins

---
## Lab 15 – Advanced Querying

This was one of the most complex labs. I studied:
- Subqueries (scalar, table, row)
- CTEs and recursive queries
- Set operations (UNION, INTERSECT, EXCEPT)
- Window functions (RANK, ROW_NUMBER, PARTITION BY)
- Pivot and unpivot logic
- Query optimization using EXPLAIN
- This lab significantly improved my SQL problem-solving skills.

---
## Lab 16 – Transactions and ACID

In this lab, I studied transaction management:
- BEGIN, COMMIT, ROLLBACK
- Savepoints
- Isolation levels
- Concurrency control
- ACID guarantees

---
## Lab 17 – Backup, Recovery and Data Migration

The final lab covered production-level topics:
- COPY for CSV import/export
- pg_dump and pg_restore
- Full backups
- Incremental backups (WAL)
- Point-in-Time Recovery (PITR)
- Logical and physical replication
- Migration strategies
