# Student Management System

A MySQL database project for managing student records, courses, enrollments, and marks — with analytical queries for reporting on academic performance.

## Schema

| Table | Description |
|---|---|
| `STUDENT` | Student ID, name, age, department |
| `COURSE` | Course ID and name |
| `ENROLLMENT` | Many-to-many link between students and courses |
| `MARKS` | Score per student per course |

Foreign keys tie `ENROLLMENT` and `MARKS` back to `STUDENT` and `COURSE`, so a student can enroll in multiple courses and hold a score in each.

## Sample Queries Included

- **Top students** — average score per student, ranked, top 3
- **Average marks per course**
- **Students enrolled in more than one course**

## Tech Stack

- MySQL

## How to Run

1. Open a MySQL client (MySQL Workbench, phpMyAdmin, or the CLI).
2. Run the script:
   ```sql
   SOURCE STUDENT MANAGEMENT.sql;
   ```
   This creates the `STUDENT_DP` database, builds the tables, seeds sample data, and runs the included reporting queries.

## Future Improvements

- Add a frontend (HTML/CSS/JS) or API layer for CRUD operations
- Add input validation and additional constraints (e.g., unique course names, score range checks)
