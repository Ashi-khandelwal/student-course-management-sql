USE project_db;

-- =============================================
-- 1. Total Number of Students
-- =============================================
SELECT COUNT(*) AS Total_Students 
FROM students;

-- =============================================
-- 2. Total Number of Courses
-- =============================================
SELECT COUNT(*) AS Total_Courses 
FROM courses;

-- =============================================
-- 3. Average Age of Students
-- =============================================
SELECT AVG(age) AS Avg_Age 
FROM students;

-- =============================================
-- 4. Most Popular Course (Highest Enrollments)
-- =============================================
SELECT c.course_name,
       COUNT(e.enrollment_id) AS Total_Enrollments
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_name
ORDER BY Total_Enrollments DESC
LIMIT 1;

-- =============================================
-- 5. Total Students per City
-- =============================================
SELECT city, 
       COUNT(*) AS Total_Students 
FROM students
GROUP BY city
ORDER BY Total_Students DESC;

-- =============================================
-- 6. All Students with Their Enrolled Courses
-- =============================================
SELECT s.name, c.course_name 
FROM enrollments e
JOIN courses  c ON e.course_id  = c.course_id 
JOIN students s ON e.student_id = s.student_id
ORDER BY s.name;

-- =============================================
-- 7. Courses with More than 2 Students Enrolled
-- =============================================
SELECT c.course_name,
       COUNT(e.student_id) AS Total_Students
FROM enrollments e
JOIN courses c ON e.course_id = c.course_id
GROUP BY c.course_name
HAVING Total_Students > 2;

-- =============================================
-- 8. Students NOT Enrolled in Any Course
-- =============================================
SELECT s.*
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
WHERE e.enrollment_id IS NULL;

-- =============================================
-- 9. Total Students Enrolled in Web Development
-- =============================================
SELECT c.course_name,
       COUNT(e.student_id) AS Total_Students
FROM enrollments e
JOIN courses c ON e.course_id = c.course_id
WHERE c.course_name = 'Web Development'
GROUP BY c.course_name;

-- =============================================
-- 10. View All Courses
-- =============================================
SELECT * FROM courses;
