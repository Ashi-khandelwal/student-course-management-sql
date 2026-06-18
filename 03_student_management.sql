USE project_db;

-- =============================================
-- STUDENT COURSE MANAGEMENT SYSTEM
-- =============================================

-- =============================================
-- 1. Add New Student
-- =============================================
INSERT INTO students (name, email, phone, city, age)
VALUES ('Ajay Gupta', 'ajay@gmail.com', '8890456778', 'Agra', 18);

-- =============================================
-- 2. Turn Off Safe Updates
-- =============================================
SET SQL_SAFE_UPDATES = 0;

-- =============================================
-- 3. Update Student City
-- =============================================
UPDATE students 
SET city = 'Agra' 
WHERE student_id = 25;

-- =============================================
-- 4. Update Student Contact Info
-- =============================================
UPDATE students 
SET email = 'karann@gmail.com', phone = '9912345679' 
WHERE student_id = 36;

-- =============================================
-- 5. Delete a Student
-- =============================================
DELETE FROM students 
WHERE student_id = 36;

-- =============================================
-- 6. Turn Safe Updates Back On
-- =============================================
SET SQL_SAFE_UPDATES = 1;

-- =============================================
-- 7. View All Students
-- =============================================
SELECT * FROM students
ORDER BY student_id;

-- =============================================
-- 8. View All Courses
-- =============================================
SELECT * FROM courses
ORDER BY course_id;

-- =============================================
-- 9. Filter - Names Starting with 'R' or From Mumbai
-- =============================================
SELECT * FROM students 
WHERE name LIKE 'R%' OR city = 'Mumbai';

-- =============================================
-- 10. Filter - Students from Kota or Jaipur
-- =============================================
SELECT * FROM students 
WHERE city IN ('Kota', 'Jaipur');

-- =============================================
-- 11. Filter - Students Older than 20
-- =============================================
SELECT * FROM students 
WHERE age > 20;

-- =============================================
-- 12. Filter - Students Younger than 22
-- =============================================
SELECT * FROM students 
WHERE age < 22;

-- =============================================
-- 13. Filter - Students Between Age 19 and 23
-- =============================================
SELECT * FROM students 
WHERE age BETWEEN 19 AND 23;

-- =============================================
-- 14. View All Enrollments with Student & Course Details
-- =============================================
SELECT 
    s.student_id,
    s.name          AS student_name,
    c.course_name,
    c.fee,
    e.enrolled_on
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses  c ON e.course_id  = c.course_id
ORDER BY s.student_id;

-- =============================================
-- 15. Students Enrolled in Python Programming
-- =============================================
SELECT s.student_id, s.name, s.city, c.course_name
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses  c ON e.course_id  = c.course_id
WHERE c.course_name = 'Python Programming';

-- =============================================
-- 16. Students Enrolled in Web Development
-- =============================================
SELECT s.student_id, s.name, s.city, c.course_name
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses  c ON e.course_id  = c.course_id
WHERE c.course_name = 'Web Development';

-- =============================================
-- 17. Total Students Enrolled in Each Course
-- =============================================
SELECT 
    c.course_name,
    COUNT(e.student_id) AS total_students
FROM enrollments e
JOIN courses c ON e.course_id = c.course_id
GROUP BY c.course_name
ORDER BY total_students DESC;

-- =============================================
-- 18. Total Fee Collected per Course
-- =============================================
SELECT 
    c.course_name,
    c.fee,
    COUNT(e.student_id)              AS total_students,
    c.fee * COUNT(e.student_id)      AS total_fee_collected
FROM enrollments e
JOIN courses c ON e.course_id = c.course_id
GROUP BY c.course_id, c.course_name, c.fee
ORDER BY total_fee_collected DESC;

-- =============================================
-- 19. Students Enrolled in More than 1 Course
-- =============================================
SELECT 
    s.student_id,
    s.name,
    COUNT(e.course_id) AS total_courses
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
GROUP BY s.student_id, s.name
HAVING COUNT(e.course_id) > 1
ORDER BY total_courses DESC;

-- =============================================
-- 20. Courses with No Enrollments
-- =============================================
SELECT c.course_id, c.course_name, c.fee
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
WHERE e.enrollment_id IS NULL;

-- =============================================
-- 21. Most Popular Course
-- =============================================
SELECT 
    c.course_name,
    COUNT(e.student_id) AS total_enrollments
FROM enrollments e
JOIN courses c ON e.course_id = c.course_id
GROUP BY c.course_name
ORDER BY total_enrollments DESC
LIMIT 1;

-- =============================================
-- 22. Students NOT Enrolled in Any Course
-- =============================================
SELECT s.student_id, s.name, s.city
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
WHERE e.enrollment_id IS NULL;

-- =============================================
-- 23. Transfer Student to Different Course
-- =============================================
SET SQL_SAFE_UPDATES = 0;

UPDATE enrollments
SET course_id = 2
WHERE student_id = 25 AND course_id = 1;

-- =============================================
-- 24. Remove a Student from a Course
-- =============================================
DELETE FROM enrollments
WHERE student_id = 25 AND course_id = 5;

-- =============================================
-- Re-enable Safe Updates
-- =============================================
SET SQL_SAFE_UPDATES = 1;
