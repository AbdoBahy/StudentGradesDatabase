USE student_grades_db;

-- Students
INSERT INTO students (full_name, birthdate, email) VALUES
('Ali Hassan','2000-05-12','ali.hassan@example.com'),
('Mona Adel','2001-11-03','mona.adel@example.com'),
('Omar Youssef','2000-02-20','omar.youssef@example.com');

-- Subjects
INSERT INTO subjects (subject_name, credits) VALUES
('Mathematics', 4),
('Computer Science', 3),
('English Literature', 2),
('Physics', 4);

-- Grades
INSERT INTO grades (student_id, subject_id, grade) VALUES
(1, 1, 85.5),
(1, 2, 91.0),
(1, 3, 76.0),
(2, 1, 60.0),
(2, 2, 55.5),
(2, 4, 70.0),
(3, 1, 95.0),
(3, 2, 88.0),
(3, 3, 92.5),
(3, 4, 90.0);