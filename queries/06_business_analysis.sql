-- =============================================================
-- Филиалдар және қорытынды бизнес-көрсеткіштер
-- Бастапқы SQL.sql файлындағы 37-40 есептер
-- Дерекқор: MySQL 8.0+
-- =============================================================

-- 37. Филиал бойынша қызметкерлер саны
SELECT br.id,br.name,COUNT(e.id) AS employees_count FROM branches br LEFT JOIN employees e ON e.branch_id=br.id GROUP BY br.id,br.name ORDER BY employees_count DESC;

-- 38. Филиал бойынша кітап беру саны
SELECT br.id,br.name,COUNT(bo.id) AS borrowings_count FROM branches br LEFT JOIN book_copies bc ON bc.branch_id=br.id LEFT JOIN borrowings bo ON bo.copy_id=bc.id GROUP BY br.id,br.name ORDER BY borrowings_count DESC;

-- 39. Қайтарылған кітаптардың жағдайы бойынша есеп
SELECT condition_note,COUNT(*) AS returns_count FROM returns GROUP BY condition_note ORDER BY returns_count DESC;

-- 40. Кітапхана бойынша негізгі қорытынды көрсеткіштер
SELECT (SELECT COUNT(*) FROM readers) AS readers_total,(SELECT COUNT(*) FROM books) AS books_total,(SELECT COUNT(*) FROM book_copies) AS copies_total,(SELECT COUNT(*) FROM borrowings) AS borrowings_total,(SELECT COUNT(*) FROM reservations) AS reservations_total,(SELECT COUNT(*) FROM returns) AS returns_total,(SELECT COUNT(*) FROM fines) AS fines_total,(SELECT COALESCE(SUM(amount),0) FROM payments) AS payments_total;
