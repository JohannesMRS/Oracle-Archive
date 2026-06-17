SELECT studentss.first_name, studentss.last_name, courses.course_name
FROM studentss
JOIN courses ON studentss.student_id = courses.student_id;
