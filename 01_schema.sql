-- =============================================
-- Student Course Management System
-- Database: project_db
-- =============================================

CREATE DATABASE IF NOT EXISTS project_db;
USE project_db;

-- =============================================
-- Table 1: Students
-- =============================================
CREATE TABLE IF NOT EXISTS students (
    student_id  INT           PRIMARY KEY AUTO_INCREMENT,
    name        VARCHAR(100)  NOT NULL,
    email       VARCHAR(100)  UNIQUE,
    phone       VARCHAR(15),
    city        VARCHAR(50),
    age         INT           CHECK (age > 0 AND age < 100),
    enroll_date TIMESTAMP     DEFAULT CURRENT_TIMESTAMP
);

-- =============================================
-- Table 2: Courses
-- =============================================
CREATE TABLE IF NOT EXISTS courses (
    course_id   INT           PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100)  NOT NULL,
    fee         DECIMAL(10,2) NOT NULL
);

-- =============================================
-- Table 3: Enrollments (Junction Table)
-- =============================================
CREATE TABLE IF NOT EXISTS enrollments (
    enrollment_id INT       PRIMARY KEY AUTO_INCREMENT,
    student_id    INT       NOT NULL,
    course_id     INT       NOT NULL,
    enrolled_on   TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE,
    FOREIGN KEY (course_id)  REFERENCES courses(course_id)   ON DELETE CASCADE,

    UNIQUE (student_id, course_id)
);
