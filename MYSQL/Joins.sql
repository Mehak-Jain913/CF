create database Advance;
use Advance;

create table users(
id int auto_increment primary key,
name varchar(20) not null,
email varchar(100) unique not null,
gender enum('male','female','other'),
date_of_birth date,
created_at timestamp default current_timestamp
);

rename table users to programmers;

alter table programmers add column is_active boolean default false;
alter table programmers modify column name varchar(100);
alter table programmers modify column name varchar(100) after email;
alter table programmers modify column created_at timestamp first;
alter table programmers drop is_active ;

desc programmers;

INSERT INTO programmers (created_at, id, email, name, gender, date_of_birth)
VALUES (DEFAULT, DEFAULT, 'mehak@123', 'Mehak', 'female', '2025-11-21');

select * from programmers;


-- JOINS
-- Create and use database
CREATE DATABASE JoinLearning;
USE JoinLearning;

-- 1. STUDENTS TABLE
CREATE TABLE students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    city VARCHAR(50)
);

-- 2. COURSES TABLE
CREATE TABLE courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    duration_months INT
);

-- 3. ENROLLMENTS TABLE (mapping table)
CREATE TABLE enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

-- INSERT DATA INTO STUDENTS
INSERT INTO students (name, email, city) VALUES
('Amit Sharma', 'amit@example.com', 'Delhi'),
('Riya Verma', 'riya@example.com', 'Mumbai'),
('John Paul', 'john@example.com', 'Bangalore'),
('Sneha Singh', 'sneha@example.com', 'Kolkata');

-- INSERT DATA INTO COURSES
INSERT INTO courses (course_name, duration_months) VALUES
('Web Development', 6),
('Data Science', 12),
('Cloud Computing', 8),
('Cyber Security', 10);

-- INSERT DATA INTO ENROLLMENTS
INSERT INTO enrollments (student_id, course_id, enrollment_date) VALUES
(1, 1, '2024-01-10'),
(1, 2, '2024-02-15'),
(2, 1, '2024-03-05'),
(3, 3, '2024-04-01'),
(4, 4, '2024-05-20');

-- inner join
select enrollment_date , name from enrollments inner join students on enrollments.student_id=students. student_id;

-- cross join
SELECT * FROM enrollments CROSS JOIN students;

-- three tables cross join
SELECT * FROM enrollments CROSS JOIN students cross join courses;

-- left outer join
SELECT * FROM enrollments LEFT JOIN students ON enrollments.student_id=students. student_id;

-- right outer join
SELECT * FROM enrollments right JOIN students ON enrollments.student_id=students. student_id;

-- full outer join
SELECT * FROM enrollments LEFT JOIN students ON enrollments.student_id=students. student_id union SELECT * FROM enrollments right JOIN students ON enrollments.student_id=students. student_id;

-- Natural join
SELECT *
FROM students
NATURAL JOIN enrollments;

-- equi join
SELECT *
FROM students
JOIN enrollments
ON students.student_id = enrollments.student_id;

-- non equi join
SELECT students.name, courses.course_name, courses.duration_months
FROM students
JOIN courses
ON courses.duration_months > 6;

-- self join
SELECT s1.name AS student1,
       s2.name AS student2,
       s1.city
FROM students s1
JOIN students s2
ON s1.city = s2.city
AND s1.student_id <> s2.student_id;
