CREATE DATABASE StudentPerformance;
USE StudentPerformance;

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(100),
    department VARCHAR(50)
);

CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    department VARCHAR(50),
    credits INT
);

CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    grade DECIMAL(5,2),
    semester VARCHAR(10),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

INSERT INTO Students VALUES
(1, 'Alice', 'Computer Science'),
(2, 'Bob', 'Mathematics'),
(3, 'Charlie', 'Computer Science'),
(4, 'David', 'Physics'),
(5, 'Emma', 'Biology'),
(6, 'Frank', 'Mathematics'),
(7, 'Grace', 'Chemistry'),
(8, 'Hannah', 'Computer Science'),
(9, 'Ian', 'Engineering'),
(10, 'Jack', 'Biology');

INSERT INTO Courses VALUES
(1, 'Data Structures', 'Computer Science', 4),
(2, 'Calculus', 'Mathematics', 3),
(3, 'Algorithms', 'Computer Science', 4),
(4, 'Linear Algebra', 'Mathematics', 3),
(5, 'Organic Chemistry', 'Chemistry', 4),
(6, 'Operating Systems', 'Computer Science', 4),
(7, 'Classical Mechanics', 'Physics', 3),
(8, 'Genetics', 'Biology', 3),
(9, 'Database Systems', 'Computer Science', 4),
(10, 'Abstract Algebra', 'Mathematics', 3);

INSERT INTO Enrollments VALUES
(1, 1, 1, 85, 'Fall2024'),
(2, 2, 2, 90, 'Fall2024'),
(3, 3, 3, 75, 'Fall2024'),
(4, 4, 4, 88, 'Fall2024'),
(5, 5, 5, 92, 'Fall2024'),
(6, 6, 6, 81, 'Fall2024'),
(7, 7, 7, 87, 'Fall2024'),
(8, 8, 8, 90, 'Fall2024'),
(9, 9, 9, 78, 'Fall2024'),
(10, 10, 10, 84, 'Fall2024');

CREATE VIEW StudentGPA AS
SELECT 
    s.student_id,
    s.name,
    ROUND(SUM(e.grade * c.credits) / SUM(c.credits), 2) AS GPA
FROM Students s
JOIN Enrollments e ON s.student_id = e.student_id
JOIN Courses c ON c.course_id = e.course_id
GROUP BY s.student_id, s.name;

select * from StudentGPA;

CREATE VIEW CoursePerformance AS
SELECT 
    c.course_id,
    c.course_name,
    AVG(e.grade) AS average_grade,
    COUNT(e.student_id) AS total_enrollments
FROM Courses c
JOIN Enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name;

	select * from CoursePerformance;

SELECT 
    student_id,
    name,
    GPA,
    RANK() OVER (ORDER BY GPA DESC) AS gpa_rank
FROM StudentGPA;

SELECT 
    e.student_id,
    s.name,
    c.course_name,
    e.grade,
    RANK() OVER (PARTITION BY c.course_id ORDER BY e.grade DESC) AS rank_in_course
FROM Enrollments e
JOIN Students s ON e.student_id = s.student_id
JOIN Courses c ON e.course_id = c.course_id;
