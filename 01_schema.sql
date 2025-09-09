-- Student Grades Database – MySQL (Beginner)
DROP DATABASE IF EXISTS student_grades_db;
CREATE DATABASE student_grades_db CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE student_grades_db;

-- Students
CREATE TABLE students (
  student_id INT PRIMARY KEY AUTO_INCREMENT,
  full_name VARCHAR(150) NOT NULL,
  birthdate DATE,
  email VARCHAR(120)
);

-- Subjects
CREATE TABLE subjects (
  subject_id INT PRIMARY KEY AUTO_INCREMENT,
  subject_name VARCHAR(120) NOT NULL,
  credits INT NOT NULL DEFAULT 3
);

-- Grades
CREATE TABLE grades (
  grade_id INT PRIMARY KEY AUTO_INCREMENT,
  student_id INT NOT NULL,
  subject_id INT NOT NULL,
  grade DECIMAL(5,2) CHECK (grade >= 0 AND grade <= 100),
  FOREIGN KEY (student_id) REFERENCES students(student_id),
  FOREIGN KEY (subject_id) REFERENCES subjects(subject_id)
);