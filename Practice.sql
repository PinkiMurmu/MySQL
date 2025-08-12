show databases;
create database abc;
use abc;

create table student(
student_id int primary key,
name varchar(10) not null);

insert into student values
(101,'adam'),(102,'bob'),(103,'casey');

create table course(
student_id int primary key,
course varchar(20) );

insert into course values
(102,'english'),(105,'math'),(103,'science'),(107,'computer science');

select * from student;
select * from course;

select * from student
inner join course
on student.student_id = course.student_id;

select * from student
left join course
on student.student_id = course.student_id
where course.student_id is null
union
select * from student
right join course
on student.student_id = course.student_id
where student.student_id is null;

create table Employee(
id int primary key,
name varchar(10),
manager_id int);

insert into Employee values
(101,'adam',103),
(102,"bob",104),
(103,'casey',null),
(104,'donaid',103);

select * from Employee;

select a.name as manager_name, b.name
from Employee as a
join Employee as b
on a.id = b.manager_id;