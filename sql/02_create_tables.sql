CREATE TABLE students (
student_id INTEGER PRIMARY KEY,
student_name VARCHAR(100) NOT NULL,
email VARCHAR(100) UNIQUE NOT NULL,
major VARCHAR(100) NOT NULL
);

CREATE TABLE courses (
course_id INTEGER PRIMARY KEY,
course_name VARCHAR(100) NOT NULL,
credits INTEGER CHECK (credits > 0)
);

CREATE TABLE enrollments (
enrollment_id INTEGER PRIMARY KEY,
student_id INTEGER NOT NULL REFERENCES students(student_id),
course_id INTEGER NOT NULL REFERENCES courses(course_id),
grade VARCHAR(2) CHECK (grade IN ('A', 'B', 'C', 'D', 'F')),
UNIQUE (student_id, course_id)
);
