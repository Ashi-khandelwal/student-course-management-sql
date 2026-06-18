USE project_db;

-- =============================================
-- 1. Insert New Course
-- =============================================
INSERT INTO courses (course_name, fee)
VALUES ('Python Programming', 4500.00);

-- =============================================
-- 2. Update Course Fee
-- =============================================
SET SQL_SAFE_UPDATES = 0;

UPDATE courses 
SET fee = 6990.00 
WHERE course_name = 'Java Programming' AND course_id = 4;

-- =============================================
-- 3. Delete Course by Fee
-- =============================================
DELETE FROM courses
WHERE fee = 3999.00 AND course_id = 5;

-- =============================================
-- 4. View All Courses
-- =============================================
SELECT * FROM courses;

-- =============================================
-- 5. Delete Course by Name
-- =============================================
DELETE FROM courses
WHERE course_name IN ('Cyber Security');

-- =============================================
-- 6. Add New Column 'id'
-- =============================================
ALTER TABLE courses ADD COLUMN id INT;

-- =============================================
-- 7. Set id = 25 for Machine Learning
-- =============================================
UPDATE courses 
SET id = 25
WHERE course_name = 'Machine Learning';

-- =============================================
-- 8. Set id for Web Development and Data Science
-- =============================================
UPDATE courses 
SET id = 26
WHERE course_name = 'Web Development';

UPDATE courses 
SET id = 27
WHERE course_name = 'Data Science';

-- =============================================
-- Re-enable Safe Updates
-- =============================================
SET SQL_SAFE_UPDATES = 1;
