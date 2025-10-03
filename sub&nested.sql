CREATE DATABASE TASK6;
USE TASK6;
DROP TABLE IF EXISTS Students;
DROP TABLE IF EXISTS Departments;

CREATE TABLE Departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    dept_id INT,
    marks INT,
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id)
);

INSERT INTO Departments VALUES
(1, 'Computer Science'),
(2, 'Mathematics'),
(3, 'Physics');

INSERT INTO Students VALUES
(1, 'Rahul', 1, 85),
(2, 'Anita', 2, 92),
(3, 'Vijay', 1, 70),
(4, 'Priya', 3, 95),
(5, 'Arjun', 2, 60);


SELECT 
    name,
    marks,
    (SELECT AVG(marks) FROM Students) AS avg_marks
FROM Students;

SELECT name, marks
FROM Students
WHERE marks = (SELECT MAX(marks) FROM Students);

SELECT name, marks
FROM Students
WHERE dept_id IN (
    SELECT dept_id 
    FROM Departments 
    WHERE dept_name IN ('Mathematics','Physics')
);

SELECT name, marks
FROM Students s
WHERE marks > (
    SELECT AVG(marks) 
    FROM Students 
    WHERE dept_id = s.dept_id
);

SELECT d.dept_name, t.name, t.max_marks
FROM Departments d
JOIN (
    SELECT dept_id, name, marks AS max_marks
    FROM Students s
    WHERE marks = (
        SELECT MAX(marks) 
        FROM Students 
        WHERE dept_id = s.dept_id
    )
) t
ON d.dept_id = t.dept_id;
