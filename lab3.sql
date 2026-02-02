show databases;
create database engineering_college;
use engineering_college;
create table department(
		dept_id int(4),
        dept_name varchar(40),
        Block varchar(40) not null);
alter table department 
add primary key(dept_id);
alter table department
add constraint unq_dept_name unique(dept_name);
alter table department
modify dept_name varchar(40) not null;
desc department;
create table student(
		student_id int(4) primary key,
        name varchar(50) not null,
        email varchar(50) unique,
        gender enum('m','f'),
        dob date,
        dept_id int(4));
	desc student;
alter table student add constraint st_fk foreign key (dept_id) references department(dept_id) on delete cascade on update cascade;
create table course(
		course_id int(4) primary key,
        course_name varchar(50) not null,
        credit int(10),
        dept_id int(4));
alter table course add constraint course_fk foreign key (dept_id) references department(dept_id) on delete cascade on update cascade;
-- 7
alter table student add column phone varchar(15);
-- 8
alter table student modify column gender varchar(15);
-- 9
alter table student drop column dob;
desc student;
-- 10
alter table department rename column block to building;
desc department;
-- PART B --
-- 11
insert into department values(001,"Computer","F&G"),
							(002,"Electrical","F&G"),
                            (003,"Civil","D");
-- 12
desc student;
insert into student values(1001,"Manik Prajapati","ursfren.manik@gmail.com","Male",001,"9866297474"),
						(1002,"Abiral vai","abiral@gmail.com","Male",001,"9822929292"),
                        (1003,"kdsakj","sajdfhj@gmail.com","Male",002,"23923223"),
                        (1004,"sflkd","dsafhj@gmail.com","female",003,"832882382"),
						(1005,"dasfdasd","asdfas@gmail.com","Female",002,"23423423");
desc course;
-- 13
insert into course values(1,"web dev",3,003),
						(2,"Database",3,001),
                        (3,"AI",4,002),
                        (4,"stats",2,001);
-- 14
insert into student (student_id,name,gender) values(1010,"man dam","Female");
-- 15
select * from course;
-- 16
select name,email,phone from student;
-- 17
select *from student where dept_id=002;

-- 18
select *from course where credit > 3;
-- 19
select *from student where email is not null;
-- 20
update student 
set phone="9872727272"
where student_id=1001;
select *from student;
select count(name) from student;   -- counting data
-- 21
update student 
set dept_id=003
where student_id=1001;
-- 22
update course
set credit=credit +1
where dept_id=1;
-- 23
delete from student where student_id=1001;
select *from student;
-- 24
delete from student where dept_id=001;
-- 25
delete from course;
desc course;
select *from course;
-- 26
drop table course;
-- 27
select count(gender) from student where gender="Female";
drop table student;
-- 28
drop table department;
-- 29
drop database engineering_college;
