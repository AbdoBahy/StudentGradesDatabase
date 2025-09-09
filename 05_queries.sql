USE student_grades_db;

-- Show all students
SELECT * FROM students;

-- Average per student
SELECT * FROM v_student_avg;

-- Top students
SELECT * FROM v_top_students;

-- Failed subjects
SELECT * FROM v_failed_subjects;

-- Add new grade
CALL sp_add_grade(2,3,58.0);

-- Calculate GPA for Omar Youssef (id=3)
CALL sp_calculate_gpa(3,@gpa);
SELECT @gpa AS GPA;