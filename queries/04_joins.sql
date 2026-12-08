-- =============================================================
-- Кестелерді біріктіру және мерзімдік есептер
-- Бастапқы SQL.sql файлындағы 23-30 есептер
-- Дерекқор: MySQL 8.0+
-- =============================================================

-- 23. Қазір қолжетімді кітап даналары
SELECT bc.id,b.title,bc.inventory_code,br.name AS branch FROM book_copies bc JOIN books b ON b.id=bc.book_id JOIN branches br ON br.id=bc.branch_id WHERE bc.status='AVAILABLE' ORDER BY b.title;

-- 24. Қазір берілген кітап даналары
SELECT bc.id,b.title,bc.inventory_code,r.full_name AS reader,bo.borrowed_at,bo.due_date FROM borrowings bo JOIN book_copies bc ON bc.id=bo.copy_id JOIN books b ON b.id=bc.book_id JOIN readers r ON r.id=bo.reader_id WHERE bo.status='BORROWED' ORDER BY bo.due_date;

-- 25. Мерзімі өтіп кеткен кітаптар
SELECT bo.id,r.full_name AS reader,b.title,bo.borrowed_at,bo.due_date,DATEDIFF(CURRENT_DATE,bo.due_date) AS overdue_days FROM borrowings bo JOIN readers r ON r.id=bo.reader_id JOIN book_copies bc ON bc.id=bo.copy_id JOIN books b ON b.id=bc.book_id WHERE bo.status='BORROWED' AND bo.due_date<CURRENT_DATE ORDER BY bo.due_date;

-- 26. Алдағы 7 күнде қайтарылуы тиіс кітаптар
SELECT bo.id,r.full_name AS reader,b.title,bo.due_date FROM borrowings bo JOIN readers r ON r.id=bo.reader_id JOIN book_copies bc ON bc.id=bo.copy_id JOIN books b ON b.id=bc.book_id WHERE bo.status='BORROWED' AND bo.due_date BETWEEN CURRENT_DATE AND CURRENT_DATE+INTERVAL 7 DAY ORDER BY bo.due_date;

-- 27. Әр оқырманның кітап алу саны
SELECT r.id,r.full_name,COUNT(bo.id) AS borrowings_count FROM readers r LEFT JOIN borrowings bo ON bo.reader_id=r.id GROUP BY r.id,r.full_name ORDER BY borrowings_count DESC;

-- 28. Ең көп кітап алған 10 оқырман
SELECT r.id,r.full_name,COUNT(bo.id) AS borrowings_count FROM readers r JOIN borrowings bo ON bo.reader_id=r.id GROUP BY r.id,r.full_name ORDER BY borrowings_count DESC LIMIT 10;

-- 29. Ай бойынша кітап беру саны
SELECT DATE_FORMAT(borrowed_at,'%Y-%m') AS month,COUNT(*) AS borrowings_count FROM borrowings GROUP BY DATE_FORMAT(borrowed_at,'%Y-%m') ORDER BY month;

-- 30. Күн бойынша кітап қайтару саны
SELECT returned_at,COUNT(*) AS returns_count FROM returns GROUP BY returned_at ORDER BY returned_at DESC;
