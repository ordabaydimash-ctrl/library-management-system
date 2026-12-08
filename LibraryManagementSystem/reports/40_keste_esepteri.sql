-- =============================================================
-- КІТАПХАНАНЫ БАСҚАРУ ЖҮЙЕСІ: 40 ЕСЕП (14 КЕСТЕ БОЙЫНША)
-- Дерекқор: MySQL 8.0+ (жоба schema.sql файлына сәйкес)
-- Қолдану: library_db дерекқорын таңдап, MySQL Workbench-та
-- файлды ашып, барлық сұранысты орындаңыз.
-- Ескерту: төмендегі сұраныстар тек деректерді оқиды (SELECT).
-- =============================================================

-- 1. Оқырмандардың толық тізімі
SELECT id, full_name, email, phone, registered_at, status FROM readers ORDER BY registered_at DESC, full_name;

-- 2. Кітаптардың толық тізімі
SELECT b.id, b.title, b.isbn, p.name AS publisher, c.name AS category, b.published_year
FROM books b LEFT JOIN publishers p ON p.id=b.publisher_id LEFT JOIN categories c ON c.id=b.category_id ORDER BY b.title;

-- 3. Авторлар тізімі
SELECT id, full_name FROM authors ORDER BY full_name;

-- 4. Кітаптар мен авторлардың байланысы
SELECT b.id AS book_id, b.title, a.id AS author_id, a.full_name AS author_name
FROM book_authors ba JOIN books b ON b.id=ba.book_id JOIN authors a ON a.id=ba.author_id ORDER BY b.title,a.full_name;

-- 5. Әр баспа бойынша кітап саны
SELECT p.id,p.name,p.city,COUNT(b.id) AS books_count FROM publishers p LEFT JOIN books b ON b.publisher_id=p.id GROUP BY p.id,p.name,p.city ORDER BY books_count DESC;

-- 6. Әр санат бойынша кітап саны
SELECT c.id,c.name,COUNT(b.id) AS books_count FROM categories c LEFT JOIN books b ON b.category_id=c.id GROUP BY c.id,c.name ORDER BY books_count DESC;

-- 7. Кітап даналарының күйі бойынша есебі
SELECT status,COUNT(*) AS copies_count FROM book_copies GROUP BY status ORDER BY status;

-- 8. Филиалдардағы кітап даналарының саны
SELECT br.id,br.name,br.address,COUNT(bc.id) AS copies_count FROM branches br LEFT JOIN book_copies bc ON bc.branch_id=br.id GROUP BY br.id,br.name,br.address ORDER BY br.name;

-- 9. Кітап беру операцияларының толық тізімі
SELECT bo.id,r.full_name AS reader,b.title AS book_title,bc.inventory_code,bo.borrowed_at,bo.due_date,bo.status,e.full_name AS employee
FROM borrowings bo JOIN readers r ON r.id=bo.reader_id JOIN book_copies bc ON bc.id=bo.copy_id JOIN books b ON b.id=bc.book_id LEFT JOIN employees e ON e.id=bo.employee_id ORDER BY bo.borrowed_at DESC;

-- 10. Броньдардың толық тізімі
SELECT rs.id,r.full_name AS reader,b.title AS book_title,rs.reserved_at,rs.status FROM reservations rs JOIN readers r ON r.id=rs.reader_id JOIN books b ON b.id=rs.book_id ORDER BY rs.reserved_at DESC;

-- 11. Қайтарылған кітаптар тізімі
SELECT ret.id AS return_id,bo.id AS borrowing_id,r.full_name AS reader,b.title AS book_title,ret.returned_at,ret.condition_note
FROM returns ret JOIN borrowings bo ON bo.id=ret.borrowing_id JOIN readers r ON r.id=bo.reader_id JOIN book_copies bc ON bc.id=bo.copy_id JOIN books b ON b.id=bc.book_id ORDER BY ret.returned_at DESC;

-- 12. Айыппұлдар күйі бойынша саны мен сомасы
SELECT status,COUNT(*) AS fines_count,COALESCE(SUM(amount),0) AS total_amount FROM fines GROUP BY status;

-- 13. Төлемдердің толық тізімі
SELECT p.id AS payment_id,f.id AS fine_id,r.full_name AS reader,p.amount,p.paid_at,p.method,f.status AS fine_status
FROM payments p JOIN fines f ON f.id=p.fine_id JOIN borrowings bo ON bo.id=f.borrowing_id JOIN readers r ON r.id=bo.reader_id ORDER BY p.paid_at DESC;

-- 14. Қызметкерлер және рәсімдеген кітап беру саны
SELECT e.id,e.full_name,e.email,br.name AS branch,COUNT(bo.id) AS borrowings_count FROM employees e LEFT JOIN branches br ON br.id=e.branch_id LEFT JOIN borrowings bo ON bo.employee_id=e.id GROUP BY e.id,e.full_name,e.email,br.name ORDER BY borrowings_count DESC;

-- 15. Белсенді оқырмандар
SELECT id,full_name,email,phone,registered_at FROM readers WHERE status='ACTIVE' ORDER BY full_name;

-- 16. Белсенді емес оқырмандар
SELECT id,full_name,email,phone,status FROM readers WHERE status<>'ACTIVE' ORDER BY full_name;

-- 17. Соңғы 30 күнде тіркелген оқырмандар
SELECT id,full_name,email,registered_at FROM readers WHERE registered_at>=CURRENT_DATE-INTERVAL 30 DAY ORDER BY registered_at DESC;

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

-- 37. Филиал бойынша қызметкерлер саны
SELECT br.id,br.name,COUNT(e.id) AS employees_count FROM branches br LEFT JOIN employees e ON e.branch_id=br.id GROUP BY br.id,br.name ORDER BY employees_count DESC;

-- 38. Филиал бойынша кітап беру саны
SELECT br.id,br.name,COUNT(bo.id) AS borrowings_count FROM branches br LEFT JOIN book_copies bc ON bc.branch_id=br.id LEFT JOIN borrowings bo ON bo.copy_id=bc.id GROUP BY br.id,br.name ORDER BY borrowings_count DESC;

-- 39. Қайтарылған кітаптардың жағдайы бойынша есеп
SELECT condition_note,COUNT(*) AS returns_count FROM returns GROUP BY condition_note ORDER BY returns_count DESC;

-- 40. Кітапхана бойынша негізгі қорытынды көрсеткіштер
SELECT (SELECT COUNT(*) FROM readers) AS readers_total,(SELECT COUNT(*) FROM books) AS books_total,(SELECT COUNT(*) FROM book_copies) AS copies_total,(SELECT COUNT(*) FROM borrowings) AS borrowings_total,(SELECT COUNT(*) FROM reservations) AS reservations_total,(SELECT COUNT(*) FROM returns) AS returns_total,(SELECT COUNT(*) FROM fines) AS fines_total,(SELECT COALESCE(SUM(amount),0) FROM payments) AS payments_total;

-- БАРЛЫҒЫ: 40 есеп сұранысы.
