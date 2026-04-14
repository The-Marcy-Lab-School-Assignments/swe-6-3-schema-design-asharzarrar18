-- schema.sql
-- Schema Design Assignment
--
-- Scenario chosen: [Replace this with the letter and name of your scenario]
--
-- Instructions:
--   1. Write \c to connect to your database.
--   2. Write DROP TABLE IF EXISTS statements in reverse dependency order.
--   3. Write CREATE TABLE statements in dependency order (parent tables first).
--      Use REFERENCES other_table(other_table_id) for every foreign key.
--      Use UNIQUE (col1, col2) on your association table's two foreign key columns.
--   4. Seed each table with at least 3 rows of realistic data.
--   5. Run: psql -f schema.sql  (Mac) or  sudo -u postgres psql -f schema.sql  (WSL)
--      Run it a second time to confirm it runs cleanly.

-- ============================================================
-- Step 1: Connect to your database
-- ============================================================
\c library_db



-- ============================================================
-- Step 2: Drop tables in reverse dependency order
-- (most dependent first, so foreign key constraints aren't violated)
-- ============================================================
DROP TABLE IF EXISTS checkouts;
DROP TABLE IF EXISTS books;
DROP TABLE IF EXISTS patrons;
DROP TABLE IF EXISTS authors;


-- ============================================================
-- Step 3: Create tables in dependency order
-- (parent tables first, then tables that reference them)
-- ============================================================
CREATE TABLE authors ( author_id SERIAL PRIMARY KEY, name VARCHAR(100) NOT NULL, country VARCHAR(50), birth_year INTEGER );

CREATE TABLE patrons ( patron_id SERIAL PRIMARY KEY, full_name VARCHAR(100) NOT NULL, email VARCHAR(100) NOT NULL UNIQUE, member_since DATE NOT NULL );

CREATE TABLE books ( book_id SERIAL PRIMARY KEY, title VARCHAR(150) NOT NULL, genre VARCHAR(50) NOT NULL, published_year INTEGER, available BOOLEAN NOT NULL DEFAULT true, author_id INTEGER REFERENCES authors(author_id) );

CREATE TABLE checkouts ( checkout_id SERIAL PRIMARY KEY, patron_id INTEGER NOT NULL REFERENCES patrons(patron_id), book_id INTEGER NOT NULL REFERENCES books(book_id), checkout_date DATE NOT NULL, due_date DATE NOT NULL, returned BOOLEAN NOT NULL DEFAULT false, UNIQUE (patron_id, book_id) );


-- ============================================================
-- Step 4: Seed each table with at least 3 rows
-- ============================================================

INSERT INTO authors (name, country, birth_year) VALUES ('George Orwell', 'United Kingdom', 1903), ('Jane Austen', 'United Kingdom', 1775), ('Toni Morrison', 'United States', 1931);

INSERT INTO patrons (full_name, email, member_since) VALUES ('Ava Thompson', 'ava.thompson@example.com', '2024-01-15'), ('Daniel Rivera', 'daniel.rivera@example.com', '2024-03-22'), ('Mia Chen', 'mia.chen@example.com', '2024-06-10');

INSERT INTO books (title, genre, published_year, available, author_id) VALUES ('1984', 'Dystopian', 1949, false, 1), ('Pride and Prejudice', 'Romance', 1813, false, 2), ('Beloved', 'Historical Fiction', 1987, false, 3);

INSERT INTO checkouts (patron_id, book_id, checkout_date, due_date, returned) VALUES (1, 1, '2026-04-01', '2026-04-15', false), (2, 2, '2026-04-03', '2026-04-17', false), (3, 3, '2026-04-05', '2026-04-19', false);

