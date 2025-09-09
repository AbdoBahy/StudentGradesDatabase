USE student_grades_db;
DELIMITER $$

-- Add grade procedure
CREATE PROCEDURE sp_add_grade(IN p_student_id INT, IN p_subject_id INT, IN p_grade DECIMAL(5,2))
BEGIN
  INSERT INTO grades (student_id, subject_id, grade)
  VALUES (p_student_id, p_subject_id, p_grade);
END$$

-- Calculate GPA (scale: 100 -> 4.0, 0 -> 0)
CREATE PROCEDURE sp_calculate_gpa(IN p_student_id INT, OUT gpa DECIMAL(3,2))
BEGIN
  DECLARE avg_grade DECIMAL(5,2);
  SELECT AVG(grade) INTO avg_grade
  FROM grades WHERE student_id = p_student_id;
  
  SET gpa = ROUND((avg_grade/100)*4,2);
END$$

DELIMITER ;