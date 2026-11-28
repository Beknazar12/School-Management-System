-- Средняя успеваемость по классам
SELECT c.name,COUNT(g.grade_id) AS grade_count,ROUND(AVG(g.score),2) AS average_score FROM classes c LEFT JOIN students s ON s.class_id=c.class_id LEFT JOIN grades g ON g.student_id=s.student_id GROUP BY c.class_id,c.name ORDER BY c.class_id;

-- Статистика пропусков
SELECT c.name,COUNT(a.attendance_id) AS recorded, SUM(CASE WHEN a.status='absent' THEN 1 ELSE 0 END) AS absent_count,ROUND(100.0*SUM(CASE WHEN a.status='absent' THEN 1 ELSE 0 END)/NULLIF(COUNT(a.attendance_id),0),2) AS absent_percent FROM classes c LEFT JOIN students s ON s.class_id=c.class_id LEFT JOIN attendance a ON a.student_id=s.student_id GROUP BY c.class_id,c.name ORDER BY c.class_id;

-- Недельная нагрузка учителей
SELECT t.full_name,COUNT(sc.schedule_id) AS weekly_lessons,COALESCE(SUM(sc.duration_minutes),0) AS minutes,ROUND(COALESCE(SUM(sc.duration_minutes),0)/60.0,2) AS clock_hours FROM teachers t LEFT JOIN schedules sc ON sc.teacher_id=t.teacher_id GROUP BY t.teacher_id,t.full_name ORDER BY t.teacher_id;

-- Выполнение домашних заданий
SELECT h.homework_id,h.title,COUNT(s.student_id) AS expected,COUNT(hs.submission_id) AS submitted FROM homework h JOIN lessons l ON l.lesson_id=h.lesson_id JOIN students s ON s.class_id=l.class_id LEFT JOIN homework_submissions hs ON hs.homework_id=h.homework_id AND hs.student_id=s.student_id GROUP BY h.homework_id,h.title ORDER BY h.homework_id;
