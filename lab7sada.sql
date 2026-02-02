use employees;
desc employees;
select count(*) from employees;
select * from dept_emp limit 100;
-- 1
select e.emp_no, e.first_name, s.salary, s.salary *1.10 as new_salary from employees as e 
natural join
salaries s limit 100;
-- 2
select concat(e.first_name,' ', e.last_name) as emp_name, s.salary*12 as annual_salary from employees as e 
natural join
salaries s limit 100;
-- 3
select concat(e.first_name,' ', e.last_name) as emp_name from employees e
natural join 
salaries where salary/2 > 30000;

-- 4
select emp_no, concat(first_name,' ',last_name) as fullname, hire_date from employees where gender='M' and year(hire_date)>1995;
-- 5
select concat(first_name,' ',last_name) as fullname from employees where gender='f' and year(hire_date)<1990;

-- 6
select concat(first_name,' ',last_name) as fullname from employees where gender='m';
-- 7
select * from employees 
natural join
salaries where salary>60000;
-- 8
select * from employees where (hire_date)<="1992-12-31";
-- 9
select * from employees natural join
dept_emp where dept_no="d001" or dept_no="d002" limit 100;
-- 10
select * from employees 
natural join
salaries where salary between 50000 and 80000;
-- 11
select * from employees natural join dept_emp where to_date is not null;

-- 12
select first_name from employees where first_name like 'a%';
-- 13
select last_name from employees where last_name like "%son%";
-- 14
select first_name from employees where first_name like '%an%';
-- 15
select first_name from employees where first_name like '_____';
-- 16
select last_name from employees where last_name like '_____%';
-- 17
select first_name from employees where first_name not like 'Ba%';
-- 18
select count(*) as total_no_of_employees from employees;
-- 19
select avg(salary) as avg_salary from salaries; 
-- 20
select max(salary) as highest_salary from salaries;
-- 21
select min(salary) as lowest_salary from salaries;
-- 22
