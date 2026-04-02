show databases;

create database new1;
use new1;

create user 'student1'@'localhost'  identified by 'stu1';
drop user 'student1'@'localhost';
create user 'coordinator'@'localhost' identified by 'coo';
CREATE USER 'student'@'localhost'   IDENTIFIED BY 'password';
alter user 'student'@'localhost' identified by 'stu';
create user 'teacher'@'localhost'  identified by 't1';
alter user 'teacher'@'localhost' identified by 'tea';
create user 'director'@'localhost' identified by 'dir';

CREATE TABLE students (
    roll_no INT PRIMARY KEY,
    name VARCHAR(50),
    course VARCHAR(50),
    marks INT
);

INSERT INTO students (roll_no, name, course, marks) VALUES
(1, 'Aarav Sharma', 'Computer Science', 85),
(2, 'Mehak Jain', 'Information Technology', 92),
(3, 'Riya Verma', 'Electronics', 78),
(4, 'Aditya Singh', 'Mechanical', 88),
(5, 'Sana Kapoor', 'Computer Science', 95);

CREATE TABLE t1 (
    record_id INT AUTO_INCREMENT PRIMARY KEY,
    roll_no INT,
    marks INT,
    constraint frg_key FOREIGN KEY (roll_no) REFERENCES students(roll_no)
);

INSERT INTO t1 (roll_no, marks) VALUES
(1, 85), 
(2, 92),
(3, 78);

ALTER TABLE students DROP COLUMN marks;

GRANT SELECT ON new1.* TO 'student'@'localhost';
GRANT select, insert, update, delete ON new1.* TO 'teacher'@'localhost';
grant all privileges on new1.* to 'coordinator'@'localhost';
grant all privileges on *.* to 'director'@'localhost';

update t1 set marks=90 where roll_no=1;
SET SQL_SAFE_UPDATES = 0;

revoke update ON new1.* from 'teacher'@'localhost';
GRANT update ON new1.* TO 'teacher'@'localhost';

-- WITH autocommit=1 but using START TRANSACTION
SET autocommit = 1;
START TRANSACTION;
UPDATE t1 SET marks = 95 WHERE roll_no = 1;
SAVEPOINT sp1;
UPDATE t1 SET marks = 50 WHERE roll_no = 2;
ROLLBACK TO sp1;
COMMIT;

-- Manual transaction (No automatic commit)->Bydefault autocommit=1
START TRANSACTION;
UPDATE t1 SET marks = 100 WHERE roll_no = 1;
SAVEPOINT sp1;
UPDATE t1 SET marks = 50 WHERE roll_no = 2;
SAVEPOINT sp2;
-- Undo last update
ROLLBACK TO sp1;
COMMIT;

-- set autocommit=0
SET autocommit = 0;
UPDATE t1 SET marks = 95 WHERE roll_no = 3;
commit;
UPDATE t1 SET marks = 50 WHERE roll_no = 2;
rollback;
select * from t1;
UPDATE t1 SET marks = 50 WHERE roll_no = 3;
rollback;
commit;