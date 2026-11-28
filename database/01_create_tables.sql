-- PostgreSQL 15+; run in an empty database
BEGIN;
CREATE TABLE classes (
    class_id INTEGER PRIMARY KEY, name VARCHAR(20) NOT NULL UNIQUE, grade_level INTEGER NOT NULL CHECK (grade_level BETWEEN 1 AND 11)
);

CREATE TABLE students (
    student_id INTEGER PRIMARY KEY, full_name VARCHAR(100) NOT NULL, birth_date DATE NOT NULL, class_id INTEGER NOT NULL REFERENCES classes(class_id)
);

CREATE TABLE parents (
    parent_id INTEGER PRIMARY KEY, full_name VARCHAR(100) NOT NULL, phone VARCHAR(30) NOT NULL
);

CREATE TABLE student_parents (
    student_id INTEGER REFERENCES students(student_id), parent_id INTEGER REFERENCES parents(parent_id), relationship VARCHAR(30) NOT NULL, PRIMARY KEY(student_id,parent_id)
);

CREATE TABLE teachers (
    teacher_id INTEGER PRIMARY KEY, full_name VARCHAR(100) NOT NULL
);

CREATE TABLE subjects (
    subject_id INTEGER PRIMARY KEY, name VARCHAR(80) NOT NULL UNIQUE
);

CREATE TABLE teacher_subjects (
    teacher_id INTEGER REFERENCES teachers(teacher_id), subject_id INTEGER REFERENCES subjects(subject_id), PRIMARY KEY(teacher_id,subject_id)
);

CREATE TABLE schedules (
    schedule_id INTEGER PRIMARY KEY, class_id INTEGER NOT NULL REFERENCES classes(class_id), teacher_id INTEGER NOT NULL, subject_id INTEGER NOT NULL, weekday INTEGER NOT NULL CHECK(weekday BETWEEN 1 AND 7), start_time TIME NOT NULL, duration_minutes INTEGER NOT NULL CHECK(duration_minutes > 0), room VARCHAR(20) NOT NULL, FOREIGN KEY(teacher_id,subject_id) REFERENCES teacher_subjects(teacher_id,subject_id), UNIQUE(class_id,weekday,start_time), UNIQUE(teacher_id,weekday,start_time), UNIQUE(room,weekday,start_time), UNIQUE(schedule_id,class_id)
);

CREATE TABLE lessons (
    lesson_id INTEGER PRIMARY KEY, schedule_id INTEGER NOT NULL, class_id INTEGER NOT NULL, lesson_date DATE NOT NULL, topic VARCHAR(150) NOT NULL, FOREIGN KEY(schedule_id,class_id) REFERENCES schedules(schedule_id,class_id), UNIQUE(schedule_id,lesson_date), UNIQUE(lesson_id,class_id)
);

CREATE TABLE grades (
    grade_id INTEGER PRIMARY KEY, student_id INTEGER NOT NULL REFERENCES students(student_id), lesson_id INTEGER NOT NULL REFERENCES lessons(lesson_id), score INTEGER NOT NULL CHECK(score BETWEEN 1 AND 5), UNIQUE(student_id,lesson_id)
);

CREATE TABLE attendance (
    attendance_id INTEGER PRIMARY KEY, student_id INTEGER NOT NULL REFERENCES students(student_id), lesson_id INTEGER NOT NULL REFERENCES lessons(lesson_id), status VARCHAR(15) NOT NULL CHECK(status IN ('present','absent','late','excused')), UNIQUE(student_id,lesson_id)
);

CREATE TABLE homework (
    homework_id INTEGER PRIMARY KEY, lesson_id INTEGER NOT NULL REFERENCES lessons(lesson_id), title VARCHAR(150) NOT NULL, due_date DATE NOT NULL
);

CREATE TABLE homework_submissions (
    submission_id INTEGER PRIMARY KEY, homework_id INTEGER NOT NULL REFERENCES homework(homework_id), student_id INTEGER NOT NULL REFERENCES students(student_id), submitted_at DATE NOT NULL, answer TEXT NOT NULL, UNIQUE(homework_id,student_id)
);

CREATE TABLE extracurricular_activities (
    activity_id INTEGER PRIMARY KEY, name VARCHAR(100) NOT NULL, teacher_id INTEGER NOT NULL REFERENCES teachers(teacher_id)
);

CREATE TABLE activity_enrollments (
    activity_id INTEGER REFERENCES extracurricular_activities(activity_id), student_id INTEGER REFERENCES students(student_id), enrolled_at DATE NOT NULL, PRIMARY KEY(activity_id,student_id)
);

CREATE TABLE payments (
    payment_id INTEGER PRIMARY KEY, student_id INTEGER NOT NULL REFERENCES students(student_id), amount NUMERIC(12,2) NOT NULL CHECK(amount > 0), purpose VARCHAR(100) NOT NULL, payment_date DATE NOT NULL, status VARCHAR(15) NOT NULL CHECK(status IN ('paid','pending'))
);
COMMIT;
