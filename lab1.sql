show databases;
-- 1
create database COLLEGE_MGMT;
use college_mgmt;
create table student(
	crn integer(4),
    fullname varchar(40),
    address varchar(40),
    cgpa float(2,1),
    dob date,
    gender enum('m','f'),
    status enum("Active","Inactive")
    );
    insert into student values(1005,"Hari Dhakal","Makawanpur",2.2,"2053-07-20",'m',"Inactive");
    select * from student; -- show the contents of tables
    select fullname, address from student where address="pokhara";
    select * from student where gender='m' and status="Active";
    select * from student where cgpa>3.0;
    -- 8
    update student set address="Bhaktapur" where crn=1001;
    -- 9
    update student set status="Active" where cgpa>3;
    -- 10 add column
    alter table student add column email varchar(100); 
    -- 11 rename address column to district
    alter table student rename column address  to district;
    -- 12 rename table name to student_info
    rename table student to student_info;
    select * from student_info;
    -- 13 updating the null values present in table 
    update student_info set email="laxman@gmail.com" where crn=1001;
    -- 14 remove the district column
    alter table student_info drop district;
    select * from student_info;
    
    -- 15 delete the record of student with crn 1005
    delete from student_info where crn=1005;
    -- 16 delete the record of student with status inactive
    delete from student_info where status="Inactive";
    -- 17 delete all the records from the student table
    truncate student_info;-- removes the all content of table 
    
    select * from student_info;
    -- delete the student table
    drop table student_info;
    -- delete the database college_mgmt
    drop database college_mgmt;
    
    