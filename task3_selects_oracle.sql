-- task3_selects_oracle.sql
-- Task 3: Basic SELECT queries (Oracle compatible)
SET DEFINE OFF;

-- 1) SELECT * (show all columns)
-- Use when you need all columns from a table
SELECT * FROM books;

-- 2) SELECT specific columns (projection)
SELECT book_id, title, isbn, published_year, copies FROM books;

-- 3) WHERE clause (simple filter)
-- Books published after year 2000
SELECT book_id, title, published_year FROM books
WHERE published_year > 2000
ORDER BY published_year;

-- 4) WHERE with AND / OR
-- Books published before 2000 AND copies > 1
SELECT book_id, title, published_year, copies FROM books
WHERE published_year < 2000 AND copies > 1
ORDER BY published_year DESC;

-- Books with publisher 'Penguin' OR 'Bantam'
SELECT book_id, title, publisher FROM books
WHERE publisher = 'Penguin' OR publisher = 'Bantam';

-- 5) IN (multiple equality)
SELECT book_id, title, publisher FROM books
WHERE publisher IN ('Penguin', 'Bantam', 'Bloomsbury');

-- 6) LIKE (pattern matching)
-- Titles that contain the word 'Harry' (case sensitive in Oracle by default)
SELECT book_id, title FROM books
WHERE title LIKE '%Harry%';

-- 7) BETWEEN (range)
-- Books published between 1900 and 2000 inclusive
SELECT book_id, title, published_year FROM books
WHERE published_year BETWEEN 1900 AND 2000
ORDER BY published_year;

-- 8) LIMIT / FETCH (return top N rows)
-- Show first 5 books (Oracle syntax)
SELECT book_id, title FROM books
ORDER BY book_id
FETCH FIRST 5 ROWS ONLY;

-- 9) DISTINCT (unique values)
SELECT DISTINCT publisher FROM books ORDER BY publisher;

-- 10) Aliasing columns / tables
SELECT b.book_id AS id, b.title AS book_title, a.name AS author_name
FROM books b
JOIN book_authors ba ON b.book_id = ba.book_id
JOIN authors a ON ba.author_id = a.author_id
ORDER BY b.book_id;

-- 11) Combining WHERE, JOIN and ORDER BY
-- All borrowings for member 'Priya Singh' with book titles, ordered by borrow_date desc
SELECT br.borrow_id, m.name AS member_name, b.title AS book_title, br.borrow_date
FROM borrowings br
JOIN members m ON br.member_id = m.member_id
JOIN books b ON br.book_id = b.book_id
WHERE m.name = 'Priya Singh'
ORDER BY br.borrow_date DESC;

-- 12) Using wildcard and case-insensitive search (Oracle: use UPPER)
-- Titles containing 'pride' case-insensitively
SELECT book_id, title FROM books
WHERE UPPER(title) LIKE UPPER('%pride%');

-- 13) LIMIT with OFFSET (Oracle pagination)
-- Rows 6-10 by book_id order
SELECT book_id, title FROM books
ORDER BY book_id
OFFSET 5 ROWS FETCH NEXT 5 ROWS ONLY;

-- 14) Example: COUNT, GROUP BY, HAVING (extra useful select)
-- Count books per publisher, only publishers with more than 1 book
SELECT publisher, COUNT(*) AS books_count
FROM books
GROUP BY publisher
HAVING COUNT(*) > 1
ORDER BY books_count DESC;

-- 15) Final verification: small combined view
SELECT br.borrow_id, m.name AS member_name, b.title AS book_title, br.status
FROM borrowings br
JOIN members m ON br.member_id = m.member_id
JOIN books b ON br.book_id = b.book_id
ORDER BY br.borrow_id;