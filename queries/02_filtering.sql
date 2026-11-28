-- Ученики 8А
SELECT * FROM students WHERE class_id=2 ORDER BY full_name;

-- Пропуски
SELECT * FROM attendance WHERE status='absent' ORDER BY attendance_id;

-- Неоплаченные платежи
SELECT * FROM payments WHERE status='pending' ORDER BY payment_id;
