CREATE DATABASE labsheet4;
USE labsheet4;

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(30),
    last_name VARCHAR(30),
    email VARCHAR(50),
    salary DECIMAL(10,2),
    join_date DATE,
    login_time DATETIME
);

INSERT INTO employees VALUES
(1, 'Ramesh', 'Prajapati', 'ramesh@gmail.com', 45000.50, '2022-01-15', '2022-01-15 09:15:30'),
(2, 'Sita', 'Shrestha', 'sita@company.com', 38000.00, '2021-07-10', '2021-07-10 10:05:20'),
(3, 'Hari', 'Thapa', 'hari@yahoo.com', 52000.75, '2020-03-22', '2020-03-22 08:55:10'),
(4, 'Gita', 'Koirala', 'gita@outlook.com', 60000.00, '2019-11-01', '2019-11-01 09:45:00');

select * from employees;
select 3+5 as sum from dual;

-- 1
select concat(first_name,"--",last_name) from employees;
-- 2
select upper(first_name) from employees;
-- 3
select lower(last_name) from employees;
-- 4
select length(email) from employees;
-- 5
select substr(email,1,5) from employees;
-- 6
 select locate('@',email) from employees;
 -- 7
 select replace(email,"gmail.com","company.com") from employees;
 update employees set first_name=" Ramesh   " where emp_id = 1;
 -- 8
 select trim(first_name) from employees;
 -- 9
 select round(salary) from employees;
 -- 10
 select round(salary,1) from employees;
 -- 11
 select ceiling(salary) from employees;    -- it is as same as roundoff but it always rounds up only
 
 -- 12
select floor(salary) from employees;   -- rounds down
-- 13
select first_name,(salary*12) as salarymultipliedby12 from employees;
-- 14
select abs(-1500) from dual;
-- 15
select power(35,3) from dual;
-- 16
select curdate();
-- 17
select curtime();
-- 18
select now();
-- 19
select year(join_date) from employees;
-- 20
select month(join_date) from employees;
-- 21
select day(join_date) from employees;
-- 22
select datediff(curdate(),join_date) from employees;