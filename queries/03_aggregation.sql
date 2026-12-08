-- =============================================================
-- Санау және агрегаттау
-- Бастапқы SQL.sql файлындағы 18-22 есептер
-- Дерекқор: MySQL 8.0+
-- =============================================================

-- 18. Оқырмандар саны (жалпы)
SELECT COUNT(*) AS total_readers FROM readers;

-- 19. Кітап саны (жалпы)
SELECT COUNT(*) AS total_books FROM books;

-- 20. Жарияланған жыл бойынша кітап саны
SELECT published_year,COUNT(*) AS books_count FROM books WHERE published_year IS NOT NULL GROUP BY published_year ORDER BY published_year DESC;

-- 21. Әр автордың кітап саны
SELECT a.id,a.full_name,COUNT(ba.book_id) AS books_count FROM authors a LEFT JOIN book_authors ba ON ba.author_id=a.id GROUP BY a.id,a.full_name ORDER BY books_count DESC,a.full_name;

-- 22. Ең көп данасы бар кітаптар
SELECT b.id,b.title,COUNT(bc.id) AS copies_count FROM books b LEFT JOIN book_copies bc ON bc.book_id=b.id GROUP BY b.id,b.title ORDER BY copies_count DESC,b.title;
