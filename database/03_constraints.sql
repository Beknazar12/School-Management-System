BEGIN;
-- Additional indexes for frequently used joins and filters
CREATE INDEX idx_students_class ON students(class_id);
CREATE INDEX idx_lessons_date ON lessons(lesson_date);
CREATE INDEX idx_grades_lesson ON grades(lesson_id);
CREATE INDEX idx_attendance_lesson ON attendance(lesson_id);
CREATE INDEX idx_payments_student ON payments(student_id);
-- Validate that a journal entry belongs to the student's current class.
CREATE FUNCTION check_journal_class() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
 IF NOT EXISTS (SELECT 1 FROM students s JOIN lessons l ON l.class_id=s.class_id WHERE s.student_id=NEW.student_id AND l.lesson_id=NEW.lesson_id) THEN
  RAISE EXCEPTION 'Student and lesson must belong to the same class';
 END IF;
 RETURN NEW;
END; $$;
CREATE TRIGGER grades_class_check BEFORE INSERT OR UPDATE ON grades FOR EACH ROW EXECUTE FUNCTION check_journal_class();
CREATE TRIGGER attendance_class_check BEFORE INSERT OR UPDATE ON attendance FOR EACH ROW EXECUTE FUNCTION check_journal_class();
CREATE FUNCTION check_submission_class() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
 IF NOT EXISTS (SELECT 1 FROM homework h JOIN lessons l ON l.lesson_id=h.lesson_id JOIN students s ON s.class_id=l.class_id WHERE h.homework_id=NEW.homework_id AND s.student_id=NEW.student_id) THEN
  RAISE EXCEPTION 'Homework belongs to another class';
 END IF;
 RETURN NEW;
END; $$;
CREATE TRIGGER submission_class_check BEFORE INSERT OR UPDATE ON homework_submissions FOR EACH ROW EXECUTE FUNCTION check_submission_class();
COMMIT;
