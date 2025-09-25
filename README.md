# Task 3 — Basic SELECT Queries (Filtering & Projection)

Objective  
Extract data using SELECT, filter rows using WHERE, use pattern matching (LIKE), range filtering (BETWEEN), sort results with ORDER BY, and limit results using FETCH / LIMIT.

Files
- `task3_selects_oracle.sql` — Example SELECT queries demonstrating WHERE, JOINs, LIKE, BETWEEN, DISTINCT, ORDER BY, FETCH.
- `screenshots/` — Verification screenshots of the query outputs.

Verification screenshots
- `screenshots/task3_select_all_books.png` — output of `SELECT * FROM books;`
- `screenshots/task3_books_projection.png` — output of `SELECT book_id, title, isbn, published_year, copies FROM books;`
- `screenshots/task3_books_after_2000.png` — output of `SELECT book_id, title, published_year FROM books WHERE published_year > 2000 ORDER BY published_year;`
- `screenshots/task3_like_search.png` — output of `SELECT book_id, title FROM books WHERE title LIKE '%Harry%';`
- `screenshots/task3_between_search.png` — output of `SELECT book_id, title, published_year FROM books WHERE published_year BETWEEN 1900 AND 2000 ORDER BY published_year;`
- `screenshots/task3_fetch_first_5.png` — output of `SELECT book_id, title FROM books ORDER BY book_id FETCH FIRST 5 ROWS ONLY;`
- `screenshots/task3_distinct_publishers.png` — output of `SELECT DISTINCT publisher FROM books ORDER BY publisher;`
- `screenshots/task3_join_books_authors.png` — output of the books ↔ authors JOIN
- `screenshots/task3_borrowings_priya.png` — output of borrowings filtered by member 'Priya Singh'
- `screenshots/task3_pagination_6_10.png` — output of the pagination query (OFFSET / FETCH)

Summary of queries included
- Projection and SELECT *
- WHERE filters, AND/OR, IN
- LIKE (pattern search) and UPPER(...) for case-insensitive matching
- BETWEEN for ranges
- DISTINCT to remove duplicates
- ORDER BY, FETCH FIRST, OFFSET ... FETCH (pagination)
- JOINs to combine related tables
- GROUP BY / HAVING (count per publisher example)

Outcome
- Demonstrated ability to write basic and intermediate SELECT queries in Oracle SQL.
- Produced verification screenshots for each required query.
- Prepared script `task3_selects_oracle.sql` for reproducibility.

Author: Sachin Dimri  
Internship @ Elevate Labs (SQL Developer Intern)
