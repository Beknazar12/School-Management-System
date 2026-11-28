-- Список учеников
SELECT student_id, full_name, class_id FROM students ORDER BY student_id;

-- Предметы
SELECT * FROM subjects ORDER BY subject_id;

-- Расписание
SELECT * FROM schedules ORDER BY weekday,start_time,class_id;
