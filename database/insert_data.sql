
-- =========================================
-- STUDENT DATABASE MANAGEMENT SYSTEM
-- File: insert_data.sql
-- Purpose: Insert sample records
-- =========================================

USE student_management;

-- Insert sample students
INSERT INTO students
(first_name, last_name, email, gender, registration_date)
VALUES
('Alex', 'Mugisha', 'alex@example.com', 'Male', '2026-01-10'),
('Sarah', 'Uwase', 'sarah@example.com', 'Female', '2026-01-12'),
('David', 'Niyonzima', 'david@example.com', 'Male', '2026-01-15'),
('Grace', 'Mukamana', 'grace@example.com', 'Female', '2026-01-18'),
('Peter', 'Habimana', 'peter@example.com', 'Male', '2026-01-20');

-- Insert sample courses
INSERT INTO courses
(course_name, course_code)
VALUES
('Database Management', 'DB101'),
('Python Programming', 'PY101'),
('Computer Networking', 'NW101'),
('Data Science', 'DS101');

-- Insert student enrollments
INSERT INTO enrollments
(student_id, course_id, enrollment_date, grade)
VALUES
(1, 1, '2026-02-01', 'A'),
(1, 2, '2026-02-02', 'B'),
(2, 1, '2026-02-01', 'A'),
(3, 3, '2026-02-03', 'B'),
(4, 4, '2026-02-04', 'A'),
(5, 2, '2026-02-05', 'B');
