create database Exam;
create table Student1(student_id INTEGER  PRIMARY KEY,
name VARCHAR(33) NOT NULL,
age INTEGER NOT NULL,
department_id INTEGER  NOT NULL);
insert into student1 (student_id,name,age,department_id) values (1,"Alice",20,101);
insert into student1 (student_id,name,age,department_id) values (2,"Bob",21,102);
insert into student1 (student_id,name,age,department_id) values (3,"Charlie",22,101);
insert into student1 (student_id,name,age,department_id) values (4,"Diana",23,103);
select * from student1;
create table department1(department_id INTEGER  PRIMARY KEY,
name VARCHAR(33) NOT NULL);
insert into department1 (department_id,name) values (101,"Computer Science");
insert into department1 (department_id,name) values (102,"Mathematics");
insert into department1 (department_id,name) values (103,"Physics");
select * from department1;
create table course1(course_id INTEGER,
course_name VARCHAR(33) NOT NULL);
insert into course1 (course_id,course_name) values (201,"SQL");
insert into course1 (course_id,course_name) values (202,"Python");
insert into course1 (course_id,course_name) values (203,"Data Structure");
select * from course1;
create table Enrollments(enrollment_id INTEGER,
student_id INTEGER NOT NULL,
course_id INTEGER NOT NULL,
marks INTEGER NOT NULL);
insert into Enrollments (enrollment_id,student_id,course_id,marks) values (1,1,201,90);
insert into Enrollments (enrollment_id,student_id,course_id,marks) values (2,1,202,85);
insert into Enrollments (enrollment_id,student_id,course_id,marks) values (3,2,201,80);
insert into Enrollments (enrollment_id,student_id,course_id,marks) values (4,2,203,78);
insert into Enrollments (enrollment_id,student_id,course_id,marks) values (5,3,202,88);
insert into Enrollments (enrollment_id,student_id,course_id,marks) values (6,3,203,91);
insert into Enrollments (enrollment_id,student_id,course_id,marks) values (7,4,202,70);
select * from Enrollments;

SELECT DISTINCT s.name
FROM Student1 s
JOIN Enrollments e ON s.student_id = e.student_id
WHERE e.marks > 80;

SELECT c.course_name, AVG(e.marks) AS average_marks
FROM Enrollments e
JOIN Course1 c ON e.course_id = c.course_id
GROUP BY c.course_name;

SELECT s.name AS student_name, d.name AS department_name
FROM Student1 s
JOIN Department1 d ON s.department_id = d.department_id;

SELECT s.name AS student_name, c.course_name, e.marks
FROM Enrollments e
JOIN Student1 s ON e.student_id = s.student_id
JOIN Course1 c ON e.course_id = c.course_id
WHERE e.marks = (
    SELECT MAX(e2.marks)
    FROM Enrollments e2
    WHERE e2.course_id = e.course_id
);



