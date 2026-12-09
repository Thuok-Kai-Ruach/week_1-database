
-- WEEK 1 MYSQL DATABASE ASSIGNMENT
-- Database Topic: School Management System

-- 1. Create a database
CREATE DATABASE school_management;

-- 2. Select the database
USE school_management;

-- 3. Create a students table
CREATE TABLE students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    age INT,
    email VARCHAR(100)
);

-- 4. Create a teachers table
CREATE TABLE teachers (
    teacher_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    subject VARCHAR(100)
);

-- 5. Create a courses table
CREATE TABLE courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    teacher_id INT,
    FOREIGN KEY (teacher_id) REFERENCES teachers(teacher_id)
);

-- 6. Insert sample students
INSERT INTO students (first_name, last_name, age, email)
VALUES
('John', 'Peter', 18, 'john@example.com'),
('Mary', 'James', 19, 'mary@example.com'),
('David', 'Paul', 20, 'david@example.com');

-- 7. Insert sample teachers
INSERT INTO teachers (first_name, last_name, subject)
VALUES
('James', 'Brown', 'Mathematics'),
('Sarah', 'Smith', 'English');

-- 8. Insert sample courses
INSERT INTO courses (course_name, teacher_id)
VALUES
('Mathematics', 1),
('English', 2);

-- 9. Display all students
SELECT * FROM students;

-- 10. Display all teachers
SELECT * FROM teachers;

-- 11. Display all courses
SELECT * FROM courses;
