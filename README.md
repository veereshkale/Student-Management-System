# Student Management System using SQL

A beginner-friendly MySQL 8.0 project that demonstrates database design, data manipulation, joins, filtering, aggregation, and student reporting. This project is suitable for academic submissions and Cognizant SQL interview preparation.

## Project Objectives

- Create a database named `StudentManagement`
- Store student, course, and enrollment data
- Demonstrate SQL DDL and DML commands
- Generate student and department-level reports
- Explain each important SQL query in simple English

## Technology Used

- **Database:** MySQL 8.0
- **Language:** SQL
- **Recommended Tool:** MySQL Workbench
- **Alternative Tool:** MySQL Command-Line Client

No Python, Java, HTML, or CSS is used in this project.

## Database Structure

### Students

| Column | Description |
|---|---|
| `Student_ID` | Unique student identifier (Primary Key) |
| `Name` | Student name |
| `Email` | Unique email address |
| `Department` | Academic department |
| `Semester` | Current semester from 1 to 8 |
| `Marks` | Student marks from 0 to 100 |

### Courses

| Column | Description |
|---|---|
| `Course_ID` | Unique course identifier (Primary Key) |
| `Course_Name` | Name of the course |
| `Credits` | Credit value from 1 to 10 |

### Enrollments

| Column | Description |
|---|---|
| `Enrollment_ID` | Unique enrollment identifier (Primary Key) |
| `Student_ID` | References `Students.Student_ID` (Foreign Key) |
| `Course_ID` | References `Courses.Course_ID` (Foreign Key) |
| `Enrollment_Date` | Date of enrollment |

Each student can enroll in multiple courses, and each course can have multiple students. Therefore, `Enrollments` is a many-to-many relationship table.

```mermaid
erDiagram
    STUDENTS ||--o{ ENROLLMENTS : enrolls
    COURSES ||--o{ ENROLLMENTS : contains

    STUDENTS {
        int Student_ID PK
        varchar Name
        varchar Email
        varchar Department
        int Semester
        decimal Marks
    }

    COURSES {
        int Course_ID PK
        varchar Course_Name
        int Credits
    }

    ENROLLMENTS {
        int Enrollment_ID PK
        int Student_ID FK
        int Course_ID FK
        date Enrollment_Date
    }
```

## Project Files

```text
Student-Management-System/
├── student_management.sql
└── README.md
```

## How to Execute

### Option 1: MySQL Workbench

1. Install **MySQL Server 8.0** and **MySQL Workbench**.
2. Start the MySQL server and open a connection.
3. Open `student_management.sql` in MySQL Workbench.
4. Click **Execute** or press `Ctrl + Shift + Enter`.
5. Use the following query to view data:

```sql
USE StudentManagement;
SELECT * FROM Students;
```

### Option 2: MySQL Command-Line Client

Run MySQL and execute:

```sql
source C:/path/to/Student-Management-System/student_management.sql;
```

On Windows, if the path contains spaces, open a MySQL terminal, change to the project directory, and run:

```bash
cd "C:\path\to\Student-Management-System"
mysql -u root -p
```

Then inside MySQL:

```sql
SOURCE student_management.sql;
```

The script first drops `StudentManagement` if it exists and recreates it. This makes repeated execution and testing safe.

## SQL Features Demonstrated

- `CREATE DATABASE` and `USE`
- `CREATE TABLE` with primary keys and foreign keys
- `INSERT INTO`
- `SELECT`
- `WHERE`
- `ORDER BY`
- `UPDATE`
- `DELETE`
- `DISTINCT`
- Aggregate functions: `COUNT`, `SUM`, `AVG`, `MIN`, `MAX`
- `GROUP BY` and `HAVING`
- `LIKE`, `IN`, and `BETWEEN`
- `INNER JOIN` and `LEFT JOIN`
- Foreign key cascading
- MySQL 8.0 window functions using `RANK()`
- Department-wise statistics
- Course enrollment reports
- Top-performing student reports

## Sample Reports Available in the Script

- Complete list of all students
- Students scoring above a selected mark
- Alphabetically and score-wise ordered records
- Department-wise total and average marks
- Departments with average marks above 80
- Student-course enrollment details
- Course-wise enrollment counts
- Students with or without enrollments
- Total credits enrolled by each student
- Top five students
- Department-wise student rankings

## Key SQL Concepts for Interviews

### Primary Key

A primary key uniquely identifies each row. For example, `Student_ID` cannot be duplicated or `NULL`.

### Foreign Key

A foreign key creates a relationship between tables. `Student_ID` in `Enrollments` must match a valid `Student_ID` in `Students`.

### One-to-Many Relationship

One student can have many enrollments. This relationship is represented through the `Enrollments` table.

### Many-to-Many Relationship

One student can enroll in many courses, and one course can contain many students. `Enrollments` resolves this relationship.

### INNER JOIN

Returns only matching rows from both tables. It excludes students or courses that do not have matching enrollment records.

### LEFT JOIN

Returns every row from the left table and matching rows from the right table. If no match exists, the right-side columns return `NULL`.

### WHERE vs HAVING

- `WHERE` filters individual rows before grouping.
- `HAVING` filters grouped results after `GROUP BY`.

### GROUP BY

Combines rows with the same value and allows aggregate calculations for each group.

### DISTINCT

Removes duplicate values from the result set.

### COUNT

Counts rows or non-NULL values. In this project, `COUNT(*)` counts all student records.

### UPDATE

Changes values in existing rows. An omitted `WHERE` clause would update every row, so the condition should always be verified.

### DELETE

Removes rows that match a condition. The script demonstrates deletion using a temporary student with ID `999`.

### Cascade Behavior

`ON DELETE CASCADE` automatically removes a student's enrollment records when that student is deleted. `ON UPDATE CASCADE` updates related foreign-key values when a primary key changes.

### LIKE

- `%` represents zero or more characters.
- `_` represents exactly one character.

Example: `'A%'` matches names starting with `A`.

### IN

Checks whether a value exists in a list. It is a shorter alternative to multiple `OR` conditions.

### BETWEEN

Includes both endpoints. `Marks BETWEEN 75 AND 85` includes values of 75 and 85.

## Useful Verification Queries

```sql
USE StudentManagement;

-- Display all tables
SHOW TABLES;

-- Count all records
SELECT COUNT(*) AS Total_Students FROM Students;

-- Verify department statistics
SELECT Department, COUNT(*) AS Total, AVG(Marks) AS Average_Marks
FROM Students
GROUP BY Department;

-- Verify sample enrollment records
SELECT s.Name, c.Course_Name
FROM Enrollments e
JOIN Students s ON e.Student_ID = s.Student_ID
JOIN Courses c ON e.Course_ID = c.Course_ID;
```

## Submission Checklist

- Database name is `StudentManagement`
- 15 or more student records are included
- Student, Course, and Enrollment tables are connected using keys
- SQL script is compatible with MySQL 8.0
- Comments explain important operations
- README explains setup and database structure

## Author

Student Management System — SQL Project for Cognizant Job Application
