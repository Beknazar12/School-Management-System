# Документация базы данных

PostgreSQL 15+. Все 16 обязательных таблиц.

## classes
```sql
class_id INTEGER PRIMARY KEY, name VARCHAR(20) NOT NULL UNIQUE, grade_level INTEGER NOT NULL CHECK (grade_level BETWEEN 1 AND 11)
```
Демонстрационных записей: 3.

## students
```sql
student_id INTEGER PRIMARY KEY, full_name VARCHAR(100) NOT NULL, birth_date DATE NOT NULL, class_id INTEGER NOT NULL REFERENCES classes(class_id)
```
Демонстрационных записей: 12.

## parents
```sql
parent_id INTEGER PRIMARY KEY, full_name VARCHAR(100) NOT NULL, phone VARCHAR(30) NOT NULL
```
Демонстрационных записей: 12.

## student_parents
```sql
student_id INTEGER REFERENCES students(student_id), parent_id INTEGER REFERENCES parents(parent_id), relationship VARCHAR(30) NOT NULL, PRIMARY KEY(student_id,parent_id)
```
Демонстрационных записей: 12.

## teachers
```sql
teacher_id INTEGER PRIMARY KEY, full_name VARCHAR(100) NOT NULL
```
Демонстрационных записей: 4.

## subjects
```sql
subject_id INTEGER PRIMARY KEY, name VARCHAR(80) NOT NULL UNIQUE
```
Демонстрационных записей: 4.

## teacher_subjects
```sql
teacher_id INTEGER REFERENCES teachers(teacher_id), subject_id INTEGER REFERENCES subjects(subject_id), PRIMARY KEY(teacher_id,subject_id)
```
Демонстрационных записей: 4.

## schedules
```sql
schedule_id INTEGER PRIMARY KEY, class_id INTEGER NOT NULL REFERENCES classes(class_id), teacher_id INTEGER NOT NULL, subject_id INTEGER NOT NULL, weekday INTEGER NOT NULL CHECK(weekday BETWEEN 1 AND 7), start_time TIME NOT NULL, duration_minutes INTEGER NOT NULL CHECK(duration_minutes > 0), room VARCHAR(20) NOT NULL, FOREIGN KEY(teacher_id,subject_id) REFERENCES teacher_subjects(teacher_id,subject_id), UNIQUE(class_id,weekday,start_time), UNIQUE(teacher_id,weekday,start_time), UNIQUE(room,weekday,start_time), UNIQUE(schedule_id,class_id)
```
Демонстрационных записей: 12.

## lessons
```sql
lesson_id INTEGER PRIMARY KEY, schedule_id INTEGER NOT NULL, class_id INTEGER NOT NULL, lesson_date DATE NOT NULL, topic VARCHAR(150) NOT NULL, FOREIGN KEY(schedule_id,class_id) REFERENCES schedules(schedule_id,class_id), UNIQUE(schedule_id,lesson_date), UNIQUE(lesson_id,class_id)
```
Демонстрационных записей: 12.

## grades
```sql
grade_id INTEGER PRIMARY KEY, student_id INTEGER NOT NULL REFERENCES students(student_id), lesson_id INTEGER NOT NULL REFERENCES lessons(lesson_id), score INTEGER NOT NULL CHECK(score BETWEEN 1 AND 5), UNIQUE(student_id,lesson_id)
```
Демонстрационных записей: 39.

## attendance
```sql
attendance_id INTEGER PRIMARY KEY, student_id INTEGER NOT NULL REFERENCES students(student_id), lesson_id INTEGER NOT NULL REFERENCES lessons(lesson_id), status VARCHAR(15) NOT NULL CHECK(status IN ('present','absent','late','excused')), UNIQUE(student_id,lesson_id)
```
Демонстрационных записей: 48.

## homework
```sql
homework_id INTEGER PRIMARY KEY, lesson_id INTEGER NOT NULL REFERENCES lessons(lesson_id), title VARCHAR(150) NOT NULL, due_date DATE NOT NULL
```
Демонстрационных записей: 12.

## homework_submissions
```sql
submission_id INTEGER PRIMARY KEY, homework_id INTEGER NOT NULL REFERENCES homework(homework_id), student_id INTEGER NOT NULL REFERENCES students(student_id), submitted_at DATE NOT NULL, answer TEXT NOT NULL, UNIQUE(homework_id,student_id)
```
Демонстрационных записей: 36.

## extracurricular_activities
```sql
activity_id INTEGER PRIMARY KEY, name VARCHAR(100) NOT NULL, teacher_id INTEGER NOT NULL REFERENCES teachers(teacher_id)
```
Демонстрационных записей: 3.

## activity_enrollments
```sql
activity_id INTEGER REFERENCES extracurricular_activities(activity_id), student_id INTEGER REFERENCES students(student_id), enrolled_at DATE NOT NULL, PRIMARY KEY(activity_id,student_id)
```
Демонстрационных записей: 12.

## payments
```sql
payment_id INTEGER PRIMARY KEY, student_id INTEGER NOT NULL REFERENCES students(student_id), amount NUMERIC(12,2) NOT NULL CHECK(amount > 0), purpose VARCHAR(100) NOT NULL, payment_date DATE NOT NULL, status VARCHAR(15) NOT NULL CHECK(status IN ('paid','pending'))
```
Демонстрационных записей: 12.

## Связи
- classes → students: связь 1:N по внешнему ключу.
- students → student_parents: связь 1:N по внешнему ключу.
- parents → student_parents: связь 1:N по внешнему ключу.
- teachers → teacher_subjects: связь 1:N по внешнему ключу.
- subjects → teacher_subjects: связь 1:N по внешнему ключу.
- classes → schedules: связь 1:N по внешнему ключу.
- teacher_subjects → schedules: связь 1:N по внешнему ключу.
- schedules → lessons: связь 1:N по внешнему ключу.
- students → grades: связь 1:N по внешнему ключу.
- lessons → grades: связь 1:N по внешнему ключу.
- students → attendance: связь 1:N по внешнему ключу.
- lessons → attendance: связь 1:N по внешнему ключу.
- lessons → homework: связь 1:N по внешнему ключу.
- homework → homework_submissions: связь 1:N по внешнему ключу.
- students → homework_submissions: связь 1:N по внешнему ключу.
- teachers → extracurricular_activities: связь 1:N по внешнему ключу.
- extracurricular_activities → activity_enrollments: связь 1:N по внешнему ключу.
- students → activity_enrollments: связь 1:N по внешнему ключу.
- students → payments: связь 1:N по внешнему ключу.

student_parents, teacher_subjects и activity_enrollments реализуют M:N. Первичные ключи задаются явно. Ограничения CHECK и UNIQUE действуют при создании таблиц; дополнительные триггеры проверяют принадлежность к классу при записи журнала и отправке задания. Пересечение интервалов расписания с разным временем начала и исторические переходы между классами не контролируются.
