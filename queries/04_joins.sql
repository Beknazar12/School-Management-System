-- Ученики и родители
SELECT s.full_name AS student,p.full_name AS parent,sp.relationship FROM students s JOIN student_parents sp ON sp.student_id=s.student_id JOIN parents p ON p.parent_id=sp.parent_id ORDER BY s.student_id;

-- Журнал
SELECT s.full_name,sub.name,l.lesson_date,g.score FROM grades g JOIN students s ON s.student_id=g.student_id JOIN lessons l ON l.lesson_id=g.lesson_id JOIN schedules sc ON sc.schedule_id=l.schedule_id JOIN subjects sub ON sub.subject_id=sc.subject_id ORDER BY g.grade_id;

-- Домашние задания
SELECT h.title,s.full_name,hs.submitted_at FROM homework_submissions hs JOIN homework h ON h.homework_id=hs.homework_id JOIN students s ON s.student_id=hs.student_id ORDER BY hs.submission_id;
