SELECT current_database();


-- 1. CREATE TABLES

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
    grade VARCHAR(2) CHECK (grade IN ('A','B','C','D','F','W')),
    UNIQUE (student_id, course_id)
);

-- 2. INSERT SAMPLE DATA

INSERT INTO students VALUES
(1, 'Alex Johnson', 'alex1@university.edu', 'Computer Science'),
(2, 'Jordan Smith', 'jordan2@university.edu', 'Information Technology'),
(3, 'Taylor Brown', 'taylor3@university.edu', 'Cybersecurity'),
(4, 'Morgan Davis', 'morgan4@university.edu', 'Computer Science'),
(5, 'Casey Wilson', 'casey5@university.edu', 'Information Technology');

INSERT INTO courses VALUES
(101, 'Database Administration', 3),
(102, 'Network Security', 3),
(103, 'Web Development', 3),
(104, 'Systems Analysis', 3);

INSERT INTO enrollments VALUES
(1, 1, 101, 'A'),
(2, 1, 102, 'B'),
(3, 2, 101, 'B'),
(4, 2, 103, 'A'),
(5, 3, 102, 'A'),
(6, 4, 104, 'B'),
(7, 5, 103, 'A');

-- 3. VERIFY DATA

SELECT * FROM students;
SELECT * FROM courses;
SELECT * FROM enrollments;


DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'rbac_admin') THEN
        CREATE ROLE rbac_admin NOLOGIN;
    END IF;

    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'rbac_faculty') THEN
        CREATE ROLE rbac_faculty NOLOGIN;
    END IF;

    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'rbac_student') THEN
        CREATE ROLE rbac_student NOLOGIN;
    END IF;
END
$$;

-- Verify roles
SELECT rolname, rolcanlogin
FROM pg_roles
WHERE rolname IN ('rbac_admin', 'rbac_faculty', 'rbac_student')
ORDER BY rolname;


-- Schema access
GRANT USAGE ON SCHEMA public
TO rbac_admin, rbac_faculty, rbac_student;

-- Remove existing role privileges for a clean setup
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public
FROM rbac_admin, rbac_faculty, rbac_student;

REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public
FROM rbac_admin, rbac_faculty, rbac_student;

-- Remove default public access
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM PUBLIC;
REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM PUBLIC;

-- ADMIN: full table and sequence privileges
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public
TO rbac_admin WITH GRANT OPTION;

GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public
TO rbac_admin WITH GRANT OPTION;

-- FACULTY: read all academic tables
GRANT SELECT ON students, courses, enrollments
TO rbac_faculty;

-- FACULTY: update grades only
GRANT UPDATE (grade) ON enrollments
TO rbac_faculty;

-- STUDENT: read courses only
GRANT SELECT ON courses
TO rbac_student;



SELECT grantee, table_name, privilege_type
FROM information_schema.table_privileges
WHERE grantee IN ('rbac_admin', 'rbac_faculty', 'rbac_student')
ORDER BY grantee, table_name, privilege_type;

SET ROLE rbac_faculty;
SELECT * FROM students;
RESET ROLE;

BEGIN;
SET ROLE rbac_faculty;

UPDATE enrollments
SET grade = 'A'
WHERE enrollment_id = 1;

RESET ROLE;
ROLLBACK;

SET ROLE rbac_faculty;

UPDATE students
SET student_name = 'Test Name'
WHERE student_id = 1;

RESET ROLE;

SET ROLE rbac_faculty;

INSERT INTO courses (course_id, course_name, credits)
VALUES (999, 'Test Course', 3);

RESET ROLE;

SET ROLE rbac_faculty;

DELETE FROM courses WHERE course_id = 101;

RESET ROLE;

SET ROLE rbac_student;
SELECT * FROM courses;
RESET ROLE;

SET ROLE rbac_student;
SELECT * FROM students;

RESET ROLE;

SET ROLE rbac_student;
SELECT * FROM enrollments;

RESET ROLE;

SET ROLE rbac_student;

INSERT INTO courses (course_id, course_name, credits)
VALUES (999, 'Unauthorized Course', 3);

SET ROLE rbac_admin;

SELECT * FROM students;
SELECT * FROM courses;
SELECT * FROM enrollments;

RESET ROLE;

BEGIN;

SET ROLE rbac_admin;

INSERT INTO courses (course_id, course_name, credits)
VALUES (999, 'RBAC Test Course', 3);

DELETE FROM courses
WHERE course_id = 999;

RESET ROLE;

ROLLBACK;

SELECT
    has_table_privilege(
        'rbac_admin', 'students', 'SELECT WITH GRANT OPTION'
    ) AS can_grant_select,
    has_table_privilege(
        'rbac_admin', 'courses', 'INSERT'
    ) AS can_insert,
    has_table_privilege(
        'rbac_admin', 'courses', 'DELETE'
    ) AS can_delete;

	SELECT
    'Administrator' AS role_name,
    has_table_privilege('rbac_admin', 'students', 'SELECT') AS view_students,
    has_table_privilege('rbac_admin', 'courses', 'INSERT') AS insert_records,
    has_table_privilege('rbac_admin', 'courses', 'DELETE') AS delete_records,
    has_column_privilege('rbac_admin', 'enrollments', 'grade', 'UPDATE') AS update_grades

UNION ALL

SELECT
    'Faculty',
    has_table_privilege('rbac_faculty', 'students', 'SELECT'),
    has_table_privilege('rbac_faculty', 'courses', 'INSERT'),
    has_table_privilege('rbac_faculty', 'courses', 'DELETE'),
    has_column_privilege('rbac_faculty', 'enrollments', 'grade', 'UPDATE')

UNION ALL

SELECT
    'Student',
    has_table_privilege('rbac_student', 'students', 'SELECT'),
    has_table_privilege('rbac_student', 'courses', 'INSERT'),
    has_table_privilege('rbac_student', 'courses', 'DELETE'),
    has_column_privilege('rbac_student', 'enrollments', 'grade', 'UPDATE');