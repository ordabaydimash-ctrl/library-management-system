-- =============================================================
-- Негізгі тізімдер мен бастапқы есептер
-- Бастапқы SQL.sql файлындағы 1-14 есептер
-- Дерекқор: MySQL 8.0+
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
