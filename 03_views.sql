USE student_grades_db;

-- Average grade per student
CREATE OR REPLACE VIEW v_student_avg AS
SELECT s.student_id, s.full_name,
       ROUND(AVG(g.grade),2) AS avg_grade
FROM students s
JOIN grades g ON s.student_id = g.student_id
GROUP BY s.student_id, s.full_name;

-- Failed subjects (below 60)
CREATE OR REPLACE VIEW v_failed_subjects AS
SELECT s.full_name, sub.subject_name, g.grade
FROM students s
JOIN grades g ON s.student_id = g.student_id
JOIN subjects sub ON g.subject_id = sub.subject_id
WHERE g.grade < 60;

-- Top students (average >= 85)
CREATE OR REPLACE VIEW v_top_students AS
SELECT * FROM v_student_avg
WHERE avg_grade >= 85;