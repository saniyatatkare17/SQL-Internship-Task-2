CREATE DATABASE internship_task2;
USE internship_task2;

CREATE TABLE students(
id INT PRIMARY KEY,
name VARCHAR(100),
age INT
);
INSERT INTO students VALUES
(1,'Saniya',22),
(2,'Mukta',23),
(3,'Prisha',24);

SELECT * FROM students;

CREATE TABLE courses(
id INT PRIMARY KEY,
name VARCHAR(100)
);

INSERT INTO courses VALUES
(1,'SQL'),
(2,'Java'),
(3,'Python');

SELECT * FROM courses;

CREATE TABLE enrollments(
student_id INT,
course_id INT,
grade INT,
FOREIGN KEY (student_id) REFERENCES students(id),
FOREIGN KEY (course_id) REFERENCES courses(id)
);

INSERT INTO enrollments VALUES
(1,1,85),
(1,2,78),
(2,1,92),
(2,3,35),
(3,2,88),
(3,3,45);

SELECT * FROM enrollments;

SELECT s.name AS student_name, c.name AS course_name FROM students s
JOIN enrollments e ON s.id = e.student_id
JOIN courses c ON c.id = e.course_id;

SELECT c.name AS course_name, AVG(e.grade)
AS average_grade
FROM enrollments e
JOIN courses c ON c.id = e.course_id
GROUP BY c.name;

SELECT s.name, AVG(e.grade) AS avg_grade
FROM students s
JOIN enrollments e ON s.id = e.student_id
GROUP BY s.name
ORDER BY avg_grade DESC
LIMIT 3;

SELECT COUNT(DISTINCT student_id) AS 
failed_students
FROM enrollments
WHERE grade < 40;