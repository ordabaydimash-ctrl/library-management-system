-- =============================================================
-- Сүзгілеу сұраныстары
-- Бастапқы SQL.sql файлындағы 15-17 есептер
-- Дерекқор: MySQL 8.0+
-- =============================================================

-- 15. Белсенді оқырмандар
SELECT id,full_name,email,phone,registered_at FROM readers WHERE status='ACTIVE' ORDER BY full_name;

-- 16. Белсенді емес оқырмандар
SELECT id,full_name,email,phone,status FROM readers WHERE status<>'ACTIVE' ORDER BY full_name;

-- 17. Соңғы 30 күнде тіркелген оқырмандар
SELECT id,full_name,email,registered_at FROM readers WHERE registered_at>=CURRENT_DATE-INTERVAL 30 DAY ORDER BY registered_at DESC;
