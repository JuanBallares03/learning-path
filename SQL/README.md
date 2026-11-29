# SQL

My notes and practice scripts from the SQL course by **MoureDev** (Brais Moure). This folder is part of my [learning-path](../) repository, where I document everything I study on my way to becoming a Full Stack Developer.

> The notes and code comments are written in Spanish, my native language. The rest of the repository documentation is in English.

> **Note:** These files are study notes, not a production-ready project. I organized them by topic to make each concept easier to understand, not to be run from start to finish. Some scripts depend on tables created in other files, and a few examples may not run as they are. They are meant to be read and run query by query.

## Tools

- **MySQL** as the database engine
- **MySQL Workbench** to write and run queries
- **Python** with `mysql-connector-python` to connect an application to the database

## Folder structure

```
SQL/
├── notes/      Theory: what SQL is, relational concepts, DBMS, keys and relationships
├── commands/   Useful MySQL terminal commands
├── ddl/        Data Definition Language: databases, tables, constraints and relationships
├── dml/        Data Manipulation Language: inserting, updating and deleting data
├── dql/        Data Query Language: queries, filters, aggregate functions and joins
├── advanced/   Indexes, triggers, views, stored procedures, transactions, concurrency and connectors
└── scripts/    Scripts to set up the database used in the exercises
```

Files inside each folder are numbered in the order I studied them.

## Topics covered

**Fundamentals**
- Relational databases, entities and attributes
- DBMS vs. RDBMS
- Primary keys and foreign keys
- SQL command categories (DDL, DML, DQL)

**Database design (DDL)**
- `CREATE`, `ALTER` and `DROP` for databases and tables
- Data types and constraints: `NOT NULL`, `UNIQUE`, `PRIMARY KEY`, `CHECK`, `DEFAULT`, `AUTO_INCREMENT`
- Relationships: one-to-one, one-to-many, many-to-many and self-referencing

**Data manipulation (DML)**
- `INSERT`, `UPDATE` and `DELETE`

**Queries (DQL)**
- `SELECT`, `DISTINCT`, `WHERE`, `ORDER BY`, `LIMIT`
- Operators: `LIKE`, `AND`, `OR`, `NOT`, `IN`, `BETWEEN`, `IS NULL`
- Aggregate functions: `COUNT`, `SUM`, `AVG`, `MIN`, `MAX`
- `GROUP BY`, `HAVING`, `CASE` and aliases
- Joins: `INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN` and `UNION`

**Advanced**
- Indexes
- Triggers
- Views
- Stored procedures
- Transactions (`COMMIT` and `ROLLBACK`)
- Concurrency, deadlocks and dirty reads
- Connecting from Python and preventing SQL injection with parameterized queries

## How to use

1. Install MySQL and open MySQL Workbench (or the MySQL terminal).
2. Run the scripts in `scripts/` to create the database and its tables.
3. Open any file and run the queries one by one to see the results.

Most examples use a database called `hello_mysql`.
