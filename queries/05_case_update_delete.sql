-- =============================================================
-- Броньдар, айыппұлдар және төлемдер
-- Бастапқы SQL.sql файлындағы 31-36 есептер
-- Дерекқор: MySQL 8.0+
-- =============================================================

-- 31. Белсенді броньдар
SELECT rs.id,r.full_name,b.title,rs.reserved_at FROM reservations rs JOIN readers r ON r.id=rs.reader_id JOIN books b ON b.id=rs.book_id WHERE rs.status='ACTIVE' ORDER BY rs.reserved_at;

-- 32. Әр кітапқа жасалған бронь саны
SELECT b.id,b.title,COUNT(rs.id) AS reservations_count FROM books b LEFT JOIN reservations rs ON rs.book_id=b.id GROUP BY b.id,b.title ORDER BY reservations_count DESC;

-- 33. Төленбеген айыппұлдар тізімі
SELECT f.id,r.full_name AS reader,b.title,f.amount,f.reason,f.status FROM fines f JOIN borrowings bo ON bo.id=f.borrowing_id JOIN readers r ON r.id=bo.reader_id JOIN book_copies bc ON bc.id=bo.copy_id JOIN books b ON b.id=bc.book_id WHERE f.status='UNPAID' ORDER BY f.amount DESC;

-- 34. Айыппұлдардың жалпы сомасы
SELECT COALESCE(SUM(amount),0) AS all_fines_amount FROM fines;

-- 35. Төленген төлемдердің жалпы сомасы
SELECT COALESCE(SUM(amount),0) AS total_paid FROM payments;

-- 36. Төлем әдісі бойынша есеп
SELECT method,COUNT(*) AS payments_count,COALESCE(SUM(amount),0) AS total_amount FROM payments GROUP BY method ORDER BY total_amount DESC;
