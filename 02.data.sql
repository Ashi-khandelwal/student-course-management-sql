USE project_db;

-- =============================================
-- Insert Students
-- =============================================
INSERT INTO students (student_id, name, email, phone, city, age) VALUES
(25, 'Aarav Sharma',    'aarav@gmail.com',    '9876543210', 'Jaipur',  20),
(26, 'Priya Verma',     'priya@gmail.com',    '9812345678', 'Delhi',   22),
(27, 'Rohit Gupta',     'rohit@gmail.com',    '9823456789', 'Mumbai',  19),
(28, 'Sneha Joshi',     'sneha@gmail.com',    '9834567890', 'Jaipur',  21),
(29, 'Vikram Singh',    'vikram@gmail.com',   '9845678901', 'Pune',    25),
(30, 'Neha Patel',      'neha@gmail.com',     '9856789012', 'Agra',    23),
(31, 'Arjun Mehta',     'arjun@gmail.com',    '9867890123', 'Delhi',   18),
(32, 'Kavya Nair',      'kavya@gmail.com',    '9878901234', 'Kota',    24),
(33, 'Manish Yadav',    'manish@gmail.com',   '9889012345', 'Jaipur',  20),
(34, 'Divya Rawat',     'divya@gmail.com',    '9890123456', 'Mumbai',  22),
(35, 'Riya Sharma',     'riya@gmail.com',     '9901234567', 'Pune',    19),
(36, 'Karan Bhatnagar', 'karan@gmail.com',    '9912345678', 'Kota',    23);

-- =============================================
-- Insert Courses
-- =============================================
INSERT INTO courses (course_id, course_name, fee) VALUES
(1, 'Python Programming',   4999.00),
(2, 'Web Development',      7999.00),
(3, 'Data Science',         9999.00),
(4, 'Java Programming',     5999.00),
(5, 'Database Management',  3999.00),
(6, 'Machine Learning',    11999.00),
(7, 'Cyber Security',       8999.00);

-- =============================================
-- Insert Enrollments
-- =============================================
INSERT INTO enrollments (student_id, course_id) VALUES
(25, 1),  -- Aarav -> Python
(25, 5),  -- Aarav -> DBMS
(26, 2),  -- Priya -> Web Development
(26, 3),  -- Priya -> Data Science
(27, 1),  -- Rohit -> Python
(27, 4),  -- Rohit -> Java
(28, 2),  -- Sneha -> Web Development
(28, 5),  -- Sneha -> DBMS
(29, 3),  -- Vikram -> Data Science
(29, 6),  -- Vikram -> Machine Learning
(30, 4),  -- Neha -> Java
(30, 7),  -- Neha -> Cyber Security
(31, 1),  -- Arjun -> Python
(31, 2),  -- Arjun -> Web Development
(32, 3),  -- Kavya -> Data Science
(32, 6),  -- Kavya -> Machine Learning
(33, 5),  -- Manish -> DBMS
(33, 1),  -- Manish -> Python
(34, 7),  -- Divya -> Cyber Security
(34, 2),  -- Divya -> Web Development
(35, 4),  -- Riya -> Java
(35, 5),  -- Riya -> DBMS
(36, 6),  -- Karan -> Machine Learning
(36, 3);  -- Karan -> Data Science
