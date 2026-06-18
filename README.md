# student-course-management-sql
🎓 SQL-based Student Course Management System using MySQL Workbench 8.0


# 🎓 Student Course Management System (SQL Project)

A complete relational database project built with **MySQL Workbench 8.0 CE**, designed to manage students, courses, and enrollments using pure SQL.

---

## 📌 Features
- ✅ 3-table relational schema (Students, Courses, Enrollments)
- ✅ CRUD operations on students and courses
- ✅ Many-to-many relationship via Enrollments junction table
- ✅ Foreign key constraints with CASCADE delete
- ✅ Advanced queries: JOINs, GROUP BY, HAVING, aggregations
- ✅ Reports: most popular course, fee collected, student stats

---

## 🛠️ Tech Stack
- **Database:** MySQL 8.0
- **Tool:** MySQL Workbench 8.0 CE
- **Language:** SQL (DDL + DML + DQL)

---

## 📁 File Structure

| File | Description |
|---|---|
| `01_schema.sql` | Creates the database and all 3 tables |
| `02_data.sql` | Inserts sample data (12 students, 7 courses, 24 enrollments) |
| `03_student_management.sql` | Add, update, delete students + filter queries |
| `04_course_management.sql` | Course CRUD + ALTER TABLE operations |
| `05_enrollment_management.sql` | Enrollment views, joins, and analytics |
| `06_reports.sql` | Final summary reports and aggregations |

---

## 🚀 How to Run

1. Install **MySQL Workbench 8.0**
2. Connect to your local MySQL server
3. Run the files **in order**:
   - First → `01_schema.sql`
   - Then → `02_data.sql`
   - Then explore the rest based on what you want to test

---

## 💡 Key Learnings
- Relational database design (1:N, N:M relationships)
- Foreign keys, constraints, and CASCADE operations
- Complex multi-table joins
- Aggregate functions (COUNT, SUM, AVG)
- Practical CRUD operations

---

## 👩‍💻 Author

**Ashi Khandelwal**  
🎓 B.Tech CSE @ Poornima Institute (2024–2028)  
📧 ashikhandelwal1104@gmail.com  
💼 [LinkedIn](https://linkedin.com/in/ashi-khandelwal-810402326)

⭐ *If you found this project helpful, give it a star!*
