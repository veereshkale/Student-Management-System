-- ================================================================
-- STUDENT MANAGEMENT SYSTEM
-- Compatible with MySQL 8.0
-- Purpose: Manage students, courses, enrollments, and reports
-- ================================================================

-- Reset and recreate the database so this script can be run multiple times.
-- Purpose: CREATE DATABASE, which creates a new database container.
DROP DATABASE IF EXISTS StudentManagement;
CREATE DATABASE StudentManagement;

-- Purpose: Select the database so the following objects are created inside it.
USE StudentManagement;

-- --------------------------------------------------------------
-- 1. TABLE CREATION
-- --------------------------------------------------------------

-- Purpose: Store basic information about every student.
-- Primary key uniquely identifies each student.
-- UNIQUE prevents duplicate email addresses.
-- CHECK ensures marks are always between 0 and 100.
CREATE TABLE Students (
    Student_ID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(150) NOT NULL UNIQUE,
    Department VARCHAR(50) NOT NULL,
    Semester INT NOT NULL,
    Marks DECIMAL(5,2) NOT NULL,
    CONSTRAINT chk_student_semester CHECK (Semester BETWEEN 1 AND 8),
    CONSTRAINT chk_student_marks CHECK (Marks BETWEEN 0 AND 100)
);

-- Purpose: Store course information and course credit values.
-- Primary key uniquely identifies each course.
CREATE TABLE Courses (
    Course_ID INT PRIMARY KEY,
    Course_Name VARCHAR(100) NOT NULL UNIQUE,
    Credits INT NOT NULL,
    CONSTRAINT chk_course_credits CHECK (Credits BETWEEN 1 AND 10)
);

-- Purpose: Connect students to courses and maintain a many-to-many relationship.
-- The foreign keys connect to Students and Courses.
-- A student cannot enroll in the same course more than once.
CREATE TABLE Enrollments (
    Enrollment_ID INT PRIMARY KEY,
    Student_ID INT NOT NULL,
    Course_ID INT NOT NULL,
    Enrollment_Date DATE NOT NULL,
    CONSTRAINT fk_enrollment_student
        FOREIGN KEY (Student_ID) REFERENCES Students(Student_ID)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_enrollment_course
        FOREIGN KEY (Course_ID) REFERENCES Courses(Course_ID)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT uq_student_course UNIQUE (Student_ID, Course_ID)
);

-- --------------------------------------------------------------
-- 2. INSERT SAMPLE DATA
-- --------------------------------------------------------------

-- Purpose: Add 15 realistic student records using INSERT INTO.
INSERT INTO Students (Student_ID, Name, Email, Department, Semester, Marks) VALUES
(1,  'Aarav Sharma',    'aarav.sharma@example.com',    'Computer Science', 5, 88.50),
(2,  'Diya Patel',      'diya.patel@example.com',      'Computer Science', 5, 91.20),
(3,  'Rohan Verma',     'rohan.verma@example.com',     'Information Technology', 4, 76.80),
(4,  'Meera Iyer',      'meera.iyer@example.com',      'Information Technology', 4, 84.60),
(5,  'Kabir Singh',     'kabir.singh@example.com',     'Mechanical', 6, 72.40),
(6,  'Ananya Reddy',    'ananya.reddy@example.com',    'Mechanical', 6, 79.30),
(7,  'Vihaan Nair',     'vihaan.nair@example.com',     'Electrical', 3, 68.90),
(8,  'Sara Khan',       'sara.khan@example.com',       'Electrical', 3, 86.10),
(9,  'Arjun Das',       'arjun.das@example.com',       'Civil', 7, 82.75),
(10, 'Ishita Bose',     'ishita.bose@example.com',     'Civil', 7, 93.40),
(11, 'Neil Kapoor',     'neil.kapoor@example.com',     'Computer Science', 3, 74.25),
(12, 'Pooja Menon',     'pooja.menon@example.com',     'Information Technology', 6, 89.80),
(13, 'Aditya Joshi',    'aditya.joshi@example.com',    'Mechanical', 4, 65.50),
(14, 'Kavya Kulkarni',  'kavya.kulkarni@example.com',  'Electrical', 5, 80.20),
(15, 'Rahul Gupta',     'rahul.gupta@example.com',     'Civil', 2, 77.65);

-- Purpose: Add sample courses.
INSERT INTO Courses (Course_ID, Course_Name, Credits) VALUES
(101, 'Database Management Systems', 4),
(102, 'Data Structures and Algorithms', 4),
(103, 'Computer Networks', 3),
(104, 'Operating Systems', 4),
(105, 'Thermodynamics', 3),
(106, 'Circuit Theory', 4),
(107, 'Structural Analysis', 4),
(108, 'Programming in Java', 3);

-- Purpose: Connect each student to relevant courses.
-- This table demonstrates a many-to-many relationship.
INSERT INTO Enrollments (Enrollment_ID, Student_ID, Course_ID, Enrollment_Date) VALUES
(1,  1, 101, '2025-07-01'), (2,  1, 102, '2025-07-01'), (3,  1, 103, '2025-07-03'),
(4,  2, 101, '2025-07-01'), (5,  2, 104, '2025-07-02'), (6,  2, 108, '2025-07-02'),
(7,  3, 101, '2025-07-05'), (8,  3, 103, '2025-07-05'),
(9,  4, 102, '2025-07-04'), (10, 4, 104, '2025-07-04'),
(11, 5, 105, '2025-07-08'), (12, 5, 102, '2025-07-08'),
(13, 6, 105, '2025-07-08'), (14, 6, 108, '2025-07-09'),
(15, 7, 106, '2025-07-10'), (16, 7, 108, '2025-07-10'),
(17, 8, 106, '2025-07-10'), (18, 8, 104, '2025-07-11'),
(19, 9, 107, '2025-07-12'), (20, 9, 105, '2025-07-12'),
(21, 10, 107, '2025-07-12'), (22,10, 101, '2025-07-13'),
(23, 11,102, '2025-07-15'), (24,11,108, '2025-07-15'),
(25, 12,101, '2025-07-15'), (26,12,103, '2025-07-15'),
(27, 13,105, '2025-07-16'),
(28, 14,106, '2025-07-16'), (29,14,104, '2025-07-17'),
(30, 15,107, '2025-07-17'), (31,15,101, '2025-07-17');

-- --------------------------------------------------------------
-- 3. BASIC DATA RETRIEVAL
-- --------------------------------------------------------------

-- Purpose: Retrieve all student details.
SELECT * FROM Students;

-- Purpose: View a selected set of useful columns instead of every column.
SELECT Student_ID, Name, Department, Marks
FROM Students;

-- Purpose: Demonstrate WHERE by finding students with marks above 85.
SELECT Name, Department, Marks
FROM Students
WHERE Marks > 85;

-- Purpose: Demonstrate ORDER BY by listing students from highest to lowest marks.
SELECT Name, Department, Marks
FROM Students
ORDER BY Marks DESC;

-- Purpose: Demonstrate WHERE and ORDER BY together.
-- This finds Computer Science students and sorts them by marks.
SELECT Name, Semester, Marks
FROM Students
WHERE Department = 'Computer Science'
ORDER BY Marks DESC;

-- --------------------------------------------------------------
-- 4. UPDATE AND DELETE DEMONSTRATIONS
-- --------------------------------------------------------------

-- Purpose: UPDATE changes existing row values.
-- This updates the semester for one student.
UPDATE Students
SET Semester = 6
WHERE Student_ID = 11;

-- Purpose: Update both marks and semester for one student.
UPDATE Students
SET Marks = 90.00, Semester = 5
WHERE Student_ID = 7;

-- Purpose: INSERT a temporary row to demonstrate DELETE safely.
INSERT INTO Students (Student_ID, Name, Email, Department, Semester, Marks)
VALUES (999, 'Delete Demo Student', 'delete.demo@example.com', 'Demo Department', 1, 50.00);

-- Purpose: DELETE removes a row that matches the condition.
DELETE FROM Students
WHERE Student_ID = 999;

-- Purpose: Confirm that the demo student was removed.
SELECT * FROM Students WHERE Student_ID = 999;

-- --------------------------------------------------------------
-- 5. DISTINCT, COUNT, SUM, AVG, MIN AND MAX
-- --------------------------------------------------------------

-- Purpose: DISTINCT removes duplicate department names.
SELECT DISTINCT Department
FROM Students
ORDER BY Department;

-- Purpose: COUNT returns the number of students.
SELECT COUNT(*) AS Total_Students
FROM Students;

-- Purpose: COUNT with WHERE counts only students in one department.
SELECT COUNT(*) AS IT_Students
FROM Students
WHERE Department = 'Information Technology';

-- Purpose: SUM calculates the total of all student marks.
SELECT SUM(Marks) AS Total_Marks
FROM Students;

-- Purpose: AVG calculates the average mark.
SELECT AVG(Marks) AS Average_Marks
FROM Students;

-- Purpose: MIN finds the lowest student mark.
SELECT MIN(Marks) AS Lowest_Marks
FROM Students;

-- Purpose: MAX finds the highest student mark.
SELECT MAX(Marks) AS Highest_Marks
FROM Students;

-- --------------------------------------------------------------
-- 6. GROUP BY AND HAVING
-- --------------------------------------------------------------

-- Purpose: Calculate department-wise student statistics.
-- GROUP BY combines rows that belong to the same department.
SELECT Department,
       COUNT(*) AS Student_Count,
       AVG(Marks) AS Average_Marks,
       MIN(Marks) AS Lowest_Marks,
       MAX(Marks) AS Highest_Marks
FROM Students
GROUP BY Department
ORDER BY Average_Marks DESC;

-- Purpose: HAVING filters grouped results after GROUP BY.
-- This displays only departments with an average mark above 80.
SELECT Department,
       COUNT(*) AS Student_Count,
       AVG(Marks) AS Average_Marks
FROM Students
GROUP BY Department
HAVING AVG(Marks) > 80
ORDER BY Average_Marks DESC;

-- --------------------------------------------------------------
-- 7. LIKE, IN AND BETWEEN
-- --------------------------------------------------------------

-- Purpose: LIKE with % finds names beginning with 'A'.
-- % represents zero or more characters.
SELECT Name, Department
FROM Students
WHERE Name LIKE 'A%';

-- Purpose: LIKE with % finds emails ending with '@example.com'.
SELECT Name, Email
FROM Students
WHERE Email LIKE '%@example.com';

-- Purpose: IN checks whether a value matches any item in a list.
-- This finds students from three selected departments.
SELECT Name, Department, Marks
FROM Students
WHERE Department IN ('Computer Science', 'Information Technology', 'Electrical');

-- Purpose: BETWEEN includes both the starting and ending values.
-- This finds students whose marks are from 75 to 85.
SELECT Name, Marks
FROM Students
WHERE Marks BETWEEN 75 AND 85
ORDER BY Marks DESC;

-- --------------------------------------------------------------
-- 8. JOIN QUERIES
-- --------------------------------------------------------------

-- Purpose: INNER JOIN returns only matching records from both tables.
-- This lists each student and every course in which they are enrolled.
SELECT s.Student_ID,
       s.Name,
       c.Course_Name,
       c.Credits,
       e.Enrollment_Date
FROM Enrollments AS e
INNER JOIN Students AS s ON e.Student_ID = s.Student_ID
INNER JOIN Courses AS c ON e.Course_ID = c.Course_ID
ORDER BY s.Name, c.Course_Name;

-- Purpose: LEFT JOIN includes every student, even if a student has no enrollment.
-- NULL appears in course columns when no matching enrollment exists.
SELECT s.Student_ID,
       s.Name,
       c.Course_Name,
       e.Enrollment_Date
FROM Students AS s
LEFT JOIN Enrollments AS e ON s.Student_ID = e.Student_ID
LEFT JOIN Courses AS c ON e.Course_ID = c.Course_ID
ORDER BY s.Student_ID, c.Course_Name;

-- Purpose: Find courses with their number of enrolled students.
SELECT c.Course_ID,
       c.Course_Name,
       COUNT(e.Student_ID) AS Enrolled_Students
FROM Courses AS c
LEFT JOIN Enrollments AS e ON c.Course_ID = e.Course_ID
GROUP BY c.Course_ID, c.Course_Name
ORDER BY Enrolled_Students DESC, c.Course_Name;

-- --------------------------------------------------------------
-- 9. REALISTIC STUDENT REPORTS
-- --------------------------------------------------------------

-- Purpose: Create a complete report for one student.
-- The report combines student details and their enrolled courses.
SELECT s.Student_ID,
       s.Name,
       s.Department,
       s.Semester,
       s.Marks,
       c.Course_Name,
       c.Credits,
       e.Enrollment_Date
FROM Students AS s
INNER JOIN Enrollments AS e ON s.Student_ID = e.Student_ID
INNER JOIN Courses AS c ON e.Course_ID = c.Course_ID
WHERE s.Student_ID = 1;

-- Purpose: Identify the top-performing student using MAX.
SELECT Student_ID, Name, Department, Marks
FROM Students
WHERE Marks = (SELECT MAX(Marks) FROM Students);

-- Purpose: List the top five students by marks.
SELECT Student_ID, Name, Department, Semester, Marks
FROM Students
ORDER BY Marks DESC, Name ASC
LIMIT 5;

-- Purpose: Calculate total enrolled credits for each student.
SELECT s.Student_ID,
       s.Name,
       SUM(c.Credits) AS Total_Credits
FROM Students AS s
LEFT JOIN Enrollments AS e ON s.Student_ID = e.Student_ID
LEFT JOIN Courses AS c ON e.Course_ID = c.Course_ID
GROUP BY s.Student_ID, s.Name
ORDER BY Total_Credits DESC;

-- Purpose: Use MySQL 8 window functions to rank students within every department.
-- RANK assigns the same rank to ties and leaves gaps for equal scores.
SELECT Department, Name, Marks,
       RANK() OVER (PARTITION BY Department ORDER BY Marks DESC) AS Department_Rank
FROM Students
ORDER BY Department, Department_Rank;

-- Purpose: Generate a course-wise enrollment report.
SELECT c.Course_Name,
       c.Credits,
       COUNT(e.Student_ID) AS Number_Of_Students
FROM Courses AS c
LEFT JOIN Enrollments AS e ON c.Course_ID = e.Course_ID
GROUP BY c.Course_ID, c.Course_Name, c.Credits
HAVING COUNT(e.Student_ID) > 0
ORDER BY Number_Of_Students DESC;

-- Purpose: Display the final database overview.
-- This confirms that key tables contain the expected records.
SELECT 'Students' AS Table_Name, COUNT(*) AS Record_Count FROM Students
UNION ALL
SELECT 'Courses' AS Table_Name, COUNT(*) AS Record_Count FROM Courses
UNION ALL
SELECT 'Enrollments' AS Table_Name, COUNT(*) AS Record_Count FROM Enrollments;
