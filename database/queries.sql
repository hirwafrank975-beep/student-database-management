
-- =========================================
-- STUDENT DATABASE MANAGEMENT SYSTEM
-- File: queries.sql
-- Purpose: Retrieve and analyse data
-- =========================================

USE student_management;

-- 1. Display all students
SELECT * FROM students;

-- 2. Display all available courses
SELECT * FROM courses;

-- 3. Find female students
SELECT *
FROM students
WHERE gender = 'Female';

-- 4. Display students in alphabetical order
SELECT *
FROM students
ORDER BY first_name ASC;

-- 5. Count the total number of students
SELECT COUNT(*) AS total_students
FROM students;

-- 6. Display students and their enrolled courses
SELECT
    students.first_name,
    students.last_name,
    courses.course_name,
    enrollments.grade
FROM enrollments
INNER JOIN students
    ON enrollments.student_id = students.student_id
INNER JOIN courses
    ON enrollments.course_id = courses.course_id;

-- 7. Count students enrolled in each course
SELECT
    courses.course_name,
    COUNT(enrollments.student_id) AS total_enrolled
FROM courses
LEFT JOIN enrollments
    ON courses.course_id = enrollments.course_id
GROUP BY courses.course_id, courses.course_name;

-- 8. Find students with grade A
SELECT
    students.first_name,
    students.last_name,
    courses.course_name,
    enrollments.grade
FROM enrollments
INNER JOIN students
    ON enrollments.student_id = students.student_id
INNER JOIN courses
    ON enrollments.course_id = courses.course_id
WHERE enrollments.grade = 'A';
