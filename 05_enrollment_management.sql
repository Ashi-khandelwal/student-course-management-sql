USE project_db;

-- =============================================
-- 1. View Enrollments with Student & Course Details
-- =============================================
SELECT s.name        AS Student_Name,
       c.course_name,
       c.fee,
       e.enrolled_on
FROM enrollments e
JOIN courses  c ON e.course_id  = c.course_id
JOIN students s ON e.student_id = s.student_id
ORDER BY s.name;

-- =============================================
-- 2. Total Enrollments per Course
-- =============================================
SELECT c.course_name,
       COUNT(e.enrollment_id) AS Total_Enrollments
FROM enrollments e
JOIN courses c ON e.course_id = c.course_id
GROUP BY c.course_name
ORDER BY Total_Enrollments DESC;

-- =============================================
-- 3. Students Enrolled in More than 1 Course
-- =============================================
SELECT s.student_id,
       s.name,
       COUNT(e.course_id) AS Total_Courses
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
GROUP BY s.student_id, s.name
HAVING Total_Courses > 1
ORDER BY Total_Courses DESC;

-- =============================================
-- 4. Students NOT Enrolled in Any Course
-- =============================================
SELECT s.student_id,
       s.name,
       s.city,
       s.email
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
WHERE e.enrollment_id IS NULL;

-- =============================================
-- 5. Most Recently Enrolled Students
-- =============================================
SELECT s.name        AS Student_Name,
       c.course_name,
       e.enrolled_on
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses  c ON e.course_id  = c.course_id
ORDER BY e.enrolled_on DESC
LIMIT 5;

-- =============================================
-- 6. Total Fee Collected per Course
-- =============================================
SELECT c.course_name,
       c.fee,
       COUNT(e.enrollment_id)           AS Total_Students,
       c.fee * COUNT(e.enrollment_id)   AS Total_Fee_Collected
FROM enrollments e
JOIN courses c ON e.course_id = c.course_id
GROUP BY c.course_id, c.course_name, c.fee
ORDER BY Total_Fee_Collected DESC;
