create database company_db;
use company_db;
create table employees
(
EmpId int,
EmpName varchar (50),
Department Varchar (50),
City Varchar(50),
Salary int,
HireDate Date
);
insert into employees value(1,"Rahul Mehta","Sales","Delhi",55000,"2020-04-12"),
(2,"Priya sharma","HR","Mumbai",62000,"2019-09-25"),
(3,"Aman Singh","IT","Bengaluru",72000,"2021-03-10"),
(4,"Neha Patel","Sales","Delhi",48000,"2022-01-14"),
(5,"karan Joshi","Marketing","Pune",45000,"2018-07-22"),
(6,"Divya Nair","IT","Chennai",81000,"2019-12-11"),
(7,"Raj Kumar","HR","Delhi",60000,"2020-05-28"),
(8,"Simran Kaur","Finance","Mumbai",58000,"2021-08-03"),
(9,"Arjun Reddy","IT","Hyderabad",70000,"2022-02-18"),
(10,"Anjali Das","Sales","Kolkata",51000,"2023-01-15");

select * from employees;
--- Question 1-Show employees working in either the ‘IT’ or ‘HR’ departments--;
select * from employees
where department in ("IT","HR");
--Question 2- Retrieve employees whose department is in ‘Sales’, ‘IT’, or ‘Finance’--;
select * from employees
where department in("Sales","IT","Finance");
--Question 3- Display employees whose salary is between ₹50,000 and ₹70,000-;
select * from employees
where salary between 50000 and 70000;
--Question 4- List employees whose names start with the letter ‘A’--;
select * from employees
where EmpName LIke "A%";
--Questions 5-  Find employees whose names contain the substring ‘an’.--;
select * from employees
where EmpName like "%an%";
--Question 6-  Show employees who are from ‘Delhi’ or ‘Mumbai’ and earn more than ₹55,000.--,
select * from employees
where city in("Delhi","Mumbai") and salary>55000;
--Question 7- Display all employees except those from the ‘HR’ department--;
select * from employees
where Department !="HR"
--Question 8- Get all employees hired between 2019 and 2022, ordered by HireDate (oldest first)--;
	select * from employees
	where Hiredate between "2019-01-01" and "2022-12-31"
    order by Hiredate asc;