-- Средняя оценка по урокам
SELECT lesson_id, ROUND(AVG(score),2) AS average_score, COUNT(*) AS grade_count FROM grades GROUP BY lesson_id ORDER BY lesson_id;

-- Количество учеников
SELECT c.name,COUNT(s.student_id) AS students_count FROM classes c LEFT JOIN students s ON s.class_id=c.class_id GROUP BY c.class_id,c.name ORDER BY c.class_id;

-- Сумма платежей
SELECT status,SUM(amount) AS total FROM payments GROUP BY status ORDER BY status;
