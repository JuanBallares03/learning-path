-- =====================================================================
-- setup.sql
-- Creates the hello_mysql database with the tables used in the exercises
-- (users, dni, companies, languages and users_languages) and sample data.
-- All data is made up, for practice only.
-- =====================================================================

-- To start from scratch, uncomment the next line.
-- WARNING: it deletes the whole database and everything in it.
-- DROP DATABASE IF EXISTS hello_mysql;

CREATE DATABASE IF NOT EXISTS hello_mysql
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_0900_ai_ci;

USE hello_mysql;

-- ---------------------------------------------------------------------
-- TABLES
-- Order matters: tables referenced by a FOREIGN KEY are created first
-- (companies and languages before users_languages, and so on).
-- ---------------------------------------------------------------------

-- Companies ("one" side of the 1:N relationship with users)
CREATE TABLE IF NOT EXISTS companies (
    company_id   INT AUTO_INCREMENT PRIMARY KEY,
    name_company VARCHAR(100) NOT NULL
);

-- Users: the main table in almost every exercise
CREATE TABLE IF NOT EXISTS users (
    user_id    INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name  VARCHAR(100),
    age        INT,
    init_date  DATE,          -- date the user started programming
    email      VARCHAR(100),
    company_id INT,           -- can be NULL: user without a company
    CONSTRAINT fk_companies
        FOREIGN KEY (company_id) REFERENCES companies(company_id)
);

-- DNI (ID card): 1:1 relationship with users (a user has at most one DNI)
CREATE TABLE IF NOT EXISTS dni (
    dni_id     INT AUTO_INCREMENT PRIMARY KEY,
    dni_number INT NOT NULL,
    user_id    INT,           -- can be NULL: DNI not assigned to any user
    UNIQUE (dni_number),
    UNIQUE KEY user_id_UNIQUE (user_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- Programming languages
CREATE TABLE IF NOT EXISTS languages (
    language_id   INT AUTO_INCREMENT PRIMARY KEY,
    name_language VARCHAR(100) NOT NULL
);

-- Junction table: N:M relationship between users and languages
CREATE TABLE IF NOT EXISTS users_languages (
    user_language INT AUTO_INCREMENT PRIMARY KEY,
    user_id       INT NOT NULL,
    language_id   INT NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (language_id) REFERENCES languages(language_id),
    UNIQUE (user_id, language_id)
);

-- ---------------------------------------------------------------------
-- SAMPLE DATA
-- IDs are explicit so they match the WHERE user_id = ... clauses in the
-- exercises. If you run the script twice, the INSERTs will fail with a
-- duplicate key error: that's expected, the data is already loaded.
-- ---------------------------------------------------------------------

-- Company 4 has no users (useful to see how the different JOINs behave)
INSERT INTO companies (company_id, name_company) VALUES
    (1, 'Andes Software'),
    (2, 'Pixel Norte'),
    (3, 'Nube Labs'),
    (4, 'Cafe Code');

-- The data is varied on purpose:
--   - repeated ages (20) for DISTINCT and GROUP BY
--   - minors, someone who is exactly 18 and a NULL age for CASE and IFNULL
--   - repeated 'abc@gmail.com' emails, different domains and a NULL email
--   - users with and without a company
-- Only 8 users are loaded so the INSERTs in dml/01-insert-into.sql
-- (user_id 9 and 15) work without conflicts.
INSERT INTO users (user_id, first_name, last_name, age, init_date, email, company_id) VALUES
    (1, 'Camilo',    'Rojas',    25,   '2020-02-10', 'camilo@gmail.com',       1),
    (2, 'Laura',     'Martinez', 20,   '2022-08-01', 'abc@gmail.com',          1),
    (3, 'Andres',    'Gomez',    20,   '2021-05-15', 'andres@outlook.com',     2),
    (4, 'Valentina', 'Diaz',     17,   '2024-01-20', 'abc@gmail.com',          NULL),
    (5, 'Santiago',  'Perez',    30,   '2015-09-03', NULL,                     3),
    (6, 'Laura',     'Torres',   21,   '2023-03-12', 'laura.torres@gmail.com', NULL),
    (7, 'Mateo',     'Herrera',  NULL, NULL,         'mateo@yahoo.com',        NULL),
    (8, 'Sofia',     'Castro',   18,   '2023-11-05', 'sofia@gmail.com',        2);

-- Users 1 and 7 have no DNI, and one DNI has no user (user_id NULL),
-- to show what each type of JOIN returns.
-- User 1 gets no DNI so the INSERT in ddl/06-relationships.sql works.
INSERT INTO dni (dni_id, dni_number, user_id) VALUES
    (1, 1012345678, 2),
    (2, 1023456789, 3),
    (3, 1034567890, 4),
    (4, 1045678901, 5),
    (5, 1056789012, 6),
    (6, 1067890123, 8),
    (7, 1078901234, NULL);

-- Language 6 (Go) is not used by anyone (useful for the RIGHT JOIN)
INSERT INTO languages (language_id, name_language) VALUES
    (1, 'SQL'),
    (2, 'Python'),
    (3, 'JavaScript'),
    (4, 'Java'),
    (5, 'TypeScript'),
    (6, 'Go');

-- Users 4, 6 and 7 have no languages (useful for the LEFT JOIN)
-- (1, 5) is not loaded so the INSERT in ddl/06-relationships.sql works.
INSERT INTO users_languages (user_id, language_id) VALUES
    (1, 1),
    (1, 2),
    (2, 3),
    (3, 1),
    (3, 4),
    (5, 2),
    (5, 3),
    (8, 5);

-- Quick check
SELECT * FROM users;
