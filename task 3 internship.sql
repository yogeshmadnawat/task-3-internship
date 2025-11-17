create database studentdb;
use studentdb;

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    city VARCHAR(50)
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50),
    student_id INT,
    FOREIGN KEY (student_id) REFERENCES students(student_id)
);

INSERT INTO students (student_id, name, age, city)
VALUES
(1, 'Amit Sharma', 19, 'Delhi'),
(2, 'Riya Kapoor', 21, 'Mumbai'),
(3, 'Suresh Kumar', 18, 'Jaipur');

INSERT INTO courses (course_id, course_name, student_id)
VALUES
(101, 'Computer Science', 1),
(102, 'Data Analytics', 2),
(103, 'Networking Basics', 3);


SELECT * FROM students;

SELECT name, city FROM students;

SELECT *
FROM students
WHERE age > 18;

SELECT *
FROM students
WHERE city = 'Delhi' AND age < 20;

SELECT *
FROM students
WHERE city = 'Mumbai' OR city = 'Pune';

SELECT *
FROM students
WHERE name LIKE 'A%'; 

SELECT *
FROM students
WHERE age BETWEEN 18 AND 25;

SELECT *
FROM students
ORDER BY age ASC;

SELECT *
FROM students
ORDER BY age DESC;

SELECT s.name, s.city, c.course_name
FROM students s
JOIN courses c ON s.student_id = c.student_id;









