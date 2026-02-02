show databases;
CREATE database employee_mgmt;
use employee_mgmt;
create table employee(
	empno int(4),
    empname varchar(50),
    designation varchar(50),
    departid int(3),
    lincenseno varchar(20),
    gender enum('m','f'),
    salary int(10)
);
desc employee;
create table department(
	did int(3),
    departname varchar(50),
    departcode varchar(10),
    email varchar(60)
);
-- making empno and did primary key
ALTER TABLE employee 
ADD PRIMARY KEY (empno);
alter table department
add primary key(did);
insert into employee values(5004,"Sameer Sharma","Officer",301,"323-525",'m',38000),
							(5010,"Rakshya Acharya","Manager",303,"987-321",'f',45000),
                            (5005,"Krishna Acharya","Officer",301,"547-685",'m',38000),
                            (5009,"Ram Yadav","Salesperson",304,"342-254",'m',35000),
                            (5003,"Sunita Chaudhary","Salesperson",305,"241-654",'f',35000);
insert into department values(301,"Information Technology","IT","it@ourmail.com"),
							 (302,"Human Resource","HR","hr@outmail.com"),
                             (303,"Finance","FI","fi@ourmail.com"),
                             (304,"Marketing","MK","mk@ourmail.com"),
                             (305,"Sales","SL","sl@ourmail.com");
-- making departid foreign key that references did from department table
alter table employee add constraint em_fk foreign key (departid) references department (did);
select * from employee;	
-- msking lincenseno and departcode unique and not null
alter table employee add constraint unique_licenseno unique(lincenseno);
alter table department add constraint unique_departcode unique(departcode);
-- making them not null
alter table employee modify lincenseno varchar(40) not null;
alter table department modify departcode varchar(40) not null;
-- adding constraint that ensures salary is always greater than 15000
alter table employee add constraint emp_sly check (salary>15000);
-- 4
alter table employee alter departid set default 302;
-- 5
insert into department values(306,"Account","AC","ac@ourmail.com");
select *from employee;
-- 6
insert into employee values(5001,"Manik Prajapati","Manager",306,"555-666",'m',50000);
-- 7
update employee 
set departid=306
 where empno=5010;
 -- 8
 update department 
 set did=308
 where did=306;  -- mildaina must be included in lab report
 alter table employee drop foreign key em_fk;
 alter table employee add constraint em_fk foreign key (departid) references department(did) on delete cascade on update cascade;
 -- 9 
 select empno, empname, departid, salary from employee;
 delete from department where departname="Account";  -- by cascading
 -- 10
 create table Salesman(
				s_id int(4),
						name varchar
						
 
 
