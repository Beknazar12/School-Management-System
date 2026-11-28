-- Категория оценки
SELECT grade_id,score,CASE WHEN score=5 THEN 'Отлично' WHEN score=4 THEN 'Хорошо' ELSE 'Нужна практика' END AS category FROM grades ORDER BY grade_id;
-- Safe demonstration: all changes are rolled back.
BEGIN;
-- Enroll a new student
INSERT INTO students VALUES (100,'Тестовый ученик','2013-01-01',1);
-- Add a schedule slot (Friday)
INSERT INTO schedules VALUES (100,1,1,1,5,'10:00:00',45,'101');
-- Record grade and attendance for existing lesson
INSERT INTO grades VALUES (100,100,1,5);
INSERT INTO attendance VALUES (100,100,1,'present');
-- Submit homework
INSERT INTO homework_submissions VALUES (100,1,100,'2026-11-29','Тестовый ответ');
UPDATE grades SET score=4 WHERE grade_id=100;
DELETE FROM homework_submissions WHERE submission_id=100;
SELECT * FROM grades WHERE grade_id=100;
ROLLBACK;
