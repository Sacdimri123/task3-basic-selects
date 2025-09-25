SELECT * FROM books;

SELECT book_id, title, isbn, published_year, copies FROM books;

SELECT book_id, title FROM books WHERE title LIKE '%Harry%';

SELECT book_id, title, published_year FROM books WHERE published_year BETWEEN 1900 AND 2000 ORDER BY published_year;

SELECT book_id, title FROM books ORDER BY book_id FETCH FIRST 5 ROWS ONLY;

SELECT DISTINCT publisher FROM books ORDER BY publisher;

SELECT b.book_id AS id, b.title AS book_title, a.name AS author_name
FROM books b
JOIN book_authors ba ON b.book_id = ba.book_id
JOIN authors a ON ba.author_id = a.author_id
ORDER BY b.book_id;

SELECT br.borrow_id, m.name AS member_name, b.title AS book_title, br.borrow_date
FROM borrowings br
JOIN members m ON br.member_id = m.member_id
JOIN books b ON br.book_id = b.book_id
WHERE m.name = 'Priya Singh'
ORDER BY br.borrow_date DESC;

SELECT book_id, title FROM books ORDER BY book_id OFFSET 5 ROWS FETCH NEXT 5 ROWS ONLY;