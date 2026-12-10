-- Create Database --
create database employees;
-- Connect Database --
use employees;
-- Create table syntax --
create table emp
(empno integer,
ename varchar(35),
deptno integer,
sal integer);
-- Insert syntax --
insert into emp values (10,'j',100,100000),
(1,'a',10,55000),
(2,'b',20,45000),
(3,'c',30,65000),
(4,'d',40,75000),
(5,'e',50,35000),
(6,'f',60,15000),
(7,'g',70,10000),
(8,'h',80,20000),
(9,'i',90,95000);
-- Show all details of the table --
select * from emp;
-- Update Table cell --
update emp set sal=80000 where empno=6;
-- Delete Table cell --
delete from emp where deptno=1;
-- Insert Syntax -- 
insert into emp (empno) values (11);
-- Sum all employees total salary --
select sum(sal)"total salary"from emp;
-- Average salary  of all employee --
select avg(sal)"average salary"from emp;
-- Maximum salary of the all employee --
select max(sal)"maxsalary" from emp;
-- Minimum salary of all employee --
select min(sal)"minsalary" from emp;
-- Group wise total salry --
select deptno=20,sum(sal)"total salary"from emp group by deptno=20;
-- Count employee on department --
select deptno=20,count(*)"number of employes"from emp group by deptno=20;
-- Department wise total salary in decending order --
select deptno, sum(sal)"total salary" from emp group by deptno order by deptno desc;
-- Department wise total salary in Ascending order --
select deptno, sum(sal) "total salary"from emp group by deptno order by deptno asc;
-- Department wise employee count --
select deptno, count(*) "no of employees"from emp group by deptno
-- show department which 
select deptno, count(*)"no of employe"from emp group by deptno having count (*)>40;
select  deptno, count(*) "no of employe " from emp where deptno in (10,20,40,60,70)group by deptno having count(*)>50;
create table dept(deptno integer,dname varchar(35),loc varchar(35));
select * from dept;
insert into dept values (10,'station','Sealdah '),(20,'station','Budge Budge '),(30,'station','Tollygunge ');
select ename from emp where sal >(select sal from emp where empno=7);
select ename from emp where sal=(select max(sal)from emp where deptno=10);
select dname from dept where deptno=(select deptno from dept where dname='account');
select dname from dept where deptno in (select deptno from dept where dname='account'or dname='sales');
select * from emp where deptno=(select deptno from emp where ename='a');
select * from emp where sal>(select avg(sal)from emp);
select * from emp where deptno=10 and sal>(select avg (sal) from emp where deptno=30);
select * from emp;
select empno,ename from emp;
select * from emp where deptno=10;
select ename,deptno,empno from emp where sal<50000;
select * from emp where deptno=50 or deptno=30;
select * from emp where deptno=(select deptno from emp where ename='c');
select * from emp where sal>(select avg(sal)from emp);
select *from emp where deptno=10 and sal>(select avg(sal)from emp where deptno=20);
select e1.empno,e1.ename,e1.sal from emp e1 where e1.sal>(select avg(e2.sal)from emp e2 where e1.deptno=e2.deptno);
create table salgrade(grade char(30),losal integer,hisal integer);
select * from salgrade;
insert into salgrade values
('a',1,10000),
('b',2,15000),
('c',3,20000),
('d',4,30000),
('e',5,40000),
('f',6,50000),
('g',7,60000),
('h',8,65000),
('i',9,70000),
('j',10,75000);
create table girls (firnam char(20),lasnam char(20),empno integer,deptno integer,sal integer);
select *from girls;
insert into girls values 
('Shreya','Roy',1,10,20000),
('Anisha','Parvin',2,20,30000),
('Sifa','Khatun',3,20,30000),
('Arifa','Khatun',4,30,40000),
('Shahiba','Khatun',5,40,50000),
('Rifa','Khatun',6,50,10000),
('Diya','Roy',7,60,15000),
('Riya','Roy',8,70,25000),
('Sorifa','Khatun',9,80,60000),
('Iqra','Khatun',10,90,65000);
update boy set deptno=10 where empno=5;
select * from girls where deptno=50 or deptno=60;
select * from girls where sal>(select avg(sal) from girls);
select firnam from girls where sal>(select sal from girls where empno=4);
select firnam from girls where sal=(select max(sal) from girls where deptno=5);
select max(sal) from girls;
select sum(sal) "total salary" from girls;
select * from dept;
select * from girls where lasnam like'_h%';
select * from girls where firnam like'S%';
select * from girls where sal<50000;
select * from girls where deptno=10 or deptno=50;
select * from dept;
select * from emp;
select * from emp as e  join dept as d on e.deptno = d.deptno;
update emp set deptno=10 where empno=2;
select * from emp as e join salgrade as s on sal between losal and hisal;
alter table emp add column job varchar (35);
alter table emp drop column work;
update emp set job='coder' where empno in (1,2);
update emp set job='programmer' where empno in (3,4);
update emp set job='haker' where empno in (5,6);
update emp set job='developer' where empno in (7,8);
update emp set job='web desiner' where empno in (9,10);
update emp set empno=9 where sal=85000;
select * from emp as e join dept as d on e.deptno = d.deptno join salgrade as s on sal>losal;
select e1.ename,e2.ename from emp e1 join emp e2 on e1.job=e2.job and e1.empno<>e2.empno;
select e1.ename,e2.ename from emp e1 join emp e2 on e1.job=e2.job and e1.empno>e2.empno;
select e1.ename,e2.ename from emp e1 join emp e2 on e1.job=e2.job and e1.empno<e2.empno;
select * from emp as e join salgrade as s on sal between losal and hisal;
select * from emp as e join dept as d on e.deptno=d.deptno;
select * from emp as e join dept as d on d.deptno=e.deptno;
select * from emp;
alter table emp add address char(300);
update emp set address='Kalighat' where empno in(10);
select * from emp where address='Kalighat';
select * from emp where ename='c';
select * from emp as e join dept as d  on e.deptno=d.deptno;
select * from emp limit 5;
select ename from emp order by sal desc  offset 1 rows fetch first 1 row only;
select empno,ename,deptno,sal,rank()over(order by ename desc) as rank from emp;
select empno,ename,deptno,sal,rank()over(partition by 'deptno' order by sal desc) as rank from emp;
select empno,ename,deptno,sal,rank()over (partition by 'deptno' order by sal desc) as rank from emp where deptno in(1, 3);
select (now()::date-interval '5 months')::date;
select(now()::date);
select current_date;
select((current_date)::date+interval'5 years')::date;
SELECT EXTRACT(DAY FROM CURRENT_DATE)AS day;
select extract (day from current_date)as day;
select extract (month from current_date)as month;
select extract (year from current_date)as year ;
select to_char(current_date,'dd');
select to_char(current_date,'day');
select to_char (date'2004-03-21','day');
to-day('2004-03-21');
create table product(product_id integer,product_name varchar(35));
insert into product values(3,'product3'),(2,'product2'),(1,'product1');
create table colours(colour_no int,colour_name char(35));
insert into colours values(1,'Green'),(2,'Red'),(3,'Blue');
select * from product cross join colours;
select * from product;
select * from colours;
select * from salgrade;
select * from girls;
select * from emp;
select empno,ename,sal, case when sal<15000 then 'low salary'when sal between 15000 and 25000 then 'Medium salary'when sal>25000 then 'high salary' end as remark from emp;
select firname,lasnam,sal, case when sal<15000 then 'Low Salary'when sal between 15000 and 35000 then 'Medium Salary'when sal>35000 then 'High Salary'end as remark from girls;
select *, case when sal<15000 then 'Low Salary'when sal between 15000 and 35000 then 'Medium Salary'when sal>35000 then 'High Salary'end as emark from girls;
select * from boy where lasnam like 's';
create table works (deptno int, works char(35));
insert into works values(30,'Programmer');
select * from works;
select * from emp;
select * from emp as e join works as d on e.deptno = d.deptno;
select empno,ename,deptno,sal,rank()over(partition by deptno order by sal desc) as rank from emp where rank in (2,3);
select from (select empno,ename,deptno,sal,rank()over(partition by deptno order by sal desc)as rank from emp)  where rank in (2,3);
select ename from emp order by sal desc offset 1 rows fetch first 1 row only;
select empno, ename, deptno,sal,rank() over (order by sal desc) as rank, desc-rank() over (order by sal desc) as densc-rank from emp;
with my_cte as ( select deptno,avg(sal) as avg_sal from emp group by deptno) select round(max(avg_sal):: numeric,2);
WITH my_cte AS (SELECT deptno, AVG(sal) AS avg_salFROM empGROUP BY deptno);
SELECT ROUND(MAX(avg_sal), 2) AS max_avg_salary;
FROM my_cte;
select * from(select ename,sal ,rank() over (order by sal desc) as rank from emp)where rank=1;
create table employee(empno int, ename char(35),job char(35),mgr int,hiredate date,sal int,comm int,deptno int);
insert into employee values 
(7369,'SMITH','CLERK',7902.0,'1980-12-17',800,0,20),
(7499,'ALLEN','SALESMAN',7698.0,'1981-02-20',1600,300.0,30),
(7521,'WARD','SALESMAN',7698.0,'1981-02-22',1250,500.0,30),
(7566,'JONES','MANAGER',7839.0,'1981-04-02',2975,0,20),
(7654,'MARTIN','SALESMAN',7698.0,'1981-09-28',1250,1400.0,30),
(7698,'BLAKE','MANAGER',7839.0,'1981-05-01',2850,0,30),
(7782,'CLARK','MANAGER',7839.0,'1981-06-09',2450,0,10),
(7788,'SCOTT','ANALYST',7566.0,'1982-12-09',3000,0,20),
(7839,'KING','PRESIDENT',0,'1981-11-17',5000,0,10),
(7844,'TURNER','SALESMAN',7698.0,'1981-09-08',1500,0.0,30),
(7876,'ADAMS','CLERK',7788.0,'1983-01-12',1100,0,20),
(7900,'JAMES','CLERK',7698.0,'1981-12-03',950,0,30),
(7902,'FORD','ANALYST',7566.0,'1981-12-03',3000,0,20),
(7934,'MILLER','CLERK',7782.0,'1982-01-23',1300,0,10);
select * from employee;
create table department(deptno int, dname char(35), loc char(35));
insert into department values
(10,'ACCOUNTING','NEW YORK'),(20,'RESEARCH','DALLAS'),(30,'SALES','CHICAGO'),(40,'OPERATIONS','BOSTON');
select * from department;
create table salgrades (grade int, losal int, hisal int);
insert into salgrades values(1,700,1200),(2,1201,1400),(3,1401,2000),(4,2001,3000),(5,3001,9999);
select * from salgrades;
select * from employe as e join department as d on e.deptno = d.deptno;
select *  employe as e join department as d on e.deptno =d.deptno join salgrades as s on sal between hisal and losal;
select * from employe;
drop table employe;
select sum(sal)"total salary"from employe;
select * from employe where deptno = 10;
select empno,ename, deptno from employe where sal <2000;
select * from emp where deptno =10 or deptno = 30;
select * from employe;
select * from employe where ename like 'A%';
select * from employe where ename like '_L%';
select * from emp;
update emp set sal = 22000 where empno = 1;
select * from emp;
insert into emp values (11,'k',100,100000);
select sum(deptno)"total department" from employe;
select avg(sal)"Average Salary" from employe;
select count(*)"No of employes" from employe;
select deptno,count(*)"No of employes" from employe group by deptno;
select *  from employe;
select deptno,count(*)"No of employes" from employe group by deptno order by deptno;
select deptno,sum(sal)"total salary" from employe group by deptno order by deptno desc;
select deptno, count(*) "No of employes" from employe group by deptno;
select deptno,count(*) "no of employe" from employe group by deptno having count(*)>10;
select * from emp where sal<(select sal from emp where empno = 10);
select ename from emp where sal=(select max(sal) from emp where deptno = 10);
select ename from emp where deptno = (select deptno from dept where dname = 'account');
select ename from emp where deptno in ((select deptno from dept where dname = 'account' or dname = 'sales'));

--create table dept 1
create table dept1(deptno int primary key, dname char(35));
insert into dept1 values(10,'Accounts'),(20,'Sales'),(30,'Production');
select * from dept1;
drop table dept2;

-- create table emp 1
create table emp1(empno int primary key, deptno int check (deptno in(10, 20, 30))references dept1(deptno),
ename char(40) check (ename=upper(ename)),sal int check (sal>0),city char(40) default 'Kolkata',
email char(50) unique);
select * from emp1;
insert into emp1(empno,ename,deptno,sal,email) values (5,'TAPAN',20,30000,'tapan@gmail.com');
select * from dept1;
select * from emp;
select * from dept;
select * from salgrade;
--to generate rankbase salary,
select empno,ename,sal,rank()over(order by sal desc)as rank from emp;

--to generate the rank of employee
select empno,ename,deptno,sal,rank()over(order by ename desc) as rank from emp;

--department wise rank
select ename,empno,deptno,sal,dense_rank() over(partition by deptno order by sal desc)as rank from emp;

--display 2nd and 3rd highest paid employe details of each department
select ename,empno,deptno,sal from(select *,rank() over (partition by deptno order by sal desc) as rank from emp)
where rank in(2,3);
select * from (select empno,ename,deptno,sal,rank()over(partition by deptno order by sal desc)as rank from emp) where rank in (1,2);

--find employee whose salary grater than te lower found of salgrade
select * from emp as e join dept as d on e.deptno=d.deptno join salgrade as s on sal>losal;

-- Show all employe details
select * from emp;

--Display the details all employes of department no 10
select * from emp where deptno = 10;

--display employe number, name,department no, salary those earn more than 50000?
select empno,ename,deptno,sal from emp where sal>50000;

--display the details of all the employes of department:10,20
select * from emp where deptno=10 or deptno=20;
select * from emp where deptno in (10,20);

--25-28 age
select * from emp where age>=25 and age<=28;

--Last name R
select * from girls where lasnam like'R%';
select * from girls where lasnam like'_o%';

-- Upadte table content
update emp set sal=25000 where empno =1;

-- delete content from table
delete from emp where wmpno=3;

--insert syntax
insert into girls values('Salma','Khatun',11,110,150000);

--Sum all employe salary 
select sum(sal)"Total salary" from emp;

--avg salary all employe from emp table
select avg(sal)"average salary" from emp;

--Maximum salary all employe
select max(sal)"Maximum salary" from emp;

--Minimum salary all employe
select min(sal)"minimum salary" from emp;

--department total salary
select deptno,sum(sal)"Toatal Salary" from emp group by deptno;

--Department total employes order wise
select deptno,count(*)"number of employe" from emp group by deptno order by deptno;

--where deptno display in descending number?
select deptno,sum(sal)"total salary" from emp group by deptno order by deptno desc;
select deptno,sum(sal)"total salary" from emp group by deptno order by deptno asc;

--Display the number of employe of deptno 10, 20, 30, 40, 60, 70 where the number of employes_exceds 10?
select deptno,count(*)"No of employe" from emp where deptno in(10,20,30,40,60,70) group by deptno having count(*)>10;

--Disply the number of all employe those salary is more than to salary of employe no=7
select ename from emp where sal>(select sal from emp where empno=7);

-- Display the names of highest paid employe of deptno = 10
select * from emp where sal = (select max(sal) from emp where deptno=10);

--Display the names of all the employe of account department
select ename from emp where deptno = (select deptno from dept where dname= 'sales');

--Display the name of all employes of account and sales department
select ename from emp where deptno in (select deptno from dept where dname in ('sales','account'));

--employee in the same department as smiths
select * from employe where deptno = (select deptno from employe where ename = 'SMITH');

-- employee earning more than the average salary
select * from emp where sal> (select avg(sal) from emp);

--Display employe details department no=10 those salary is more than the average salary of department no=20
select * from emp where deptno=10 and sal>(select avg(sal)from emp where deptno=20);

--Dsiplay empno,ename,salary of all the employes those salary is more than they are departments average?
select e1.empno,e1.ename,e1.sal from emp as e1 where e1.sal>(select avg(e2.sal) from emp as e2 where e1.deptno=e2.deptno);

--Display empno,ename,dpetnoand department name of all employe
select * from emp as e join dept as d on e.deptno = d.deptno;

--Display empno,ename,sal and grade of all employes
select empno,ename,sal,grade from emp as e join salgrade as s on sal between losal and hisal;

--Display empno,ename,deptno,salary and grade of all employe
select * from emp as e join dept as d on e.deptno = d.deptno join salgrade as s on sal between losal and hisal;

--Employee, whose salary is greater than the lower found of salgrade
select * from emp as e join dept as d on e.deptno = d.deptno join salgrade as s on sal>losal;

--Employee details of the same salary little join a table with itself
select e1.ename,e2.ename from emp as e1 join emp as e2 on e1.sal = e2.sal and e1.empno <> e2.empno;

-- To generate rank base on the salary
select empno, ename,sal,rank() over (order by sal desc) as rank from emp;

--To ganerate the of employe
select empno, ename, sal deptno, rank() over (order by ename desc) as rank from emp;

--Display the name of highest paid emp
select name from emp order by sal desc offset 1 rows fetch first 1 row only;

--Generate dept wise rank
select ename,deptno,empno,sal,rank() over(partition by deptno order by sal desc) as rank from emp;

--Display second  and third highest paid employe details of each department
select from(select ename,empno,deptno,sal, rank() over(partition by deptno order by sal desc)as rank from emp) where rank in (2,3);

--Date Manupulation 
select(now()::date);

--Current date - 5 months
select(now()::Date- interval '5 months');
select current_date- interval '5 months';

--Current date + 5 years
select(now():: Date+ interval '5 years');
select current_date+ interval '5 years' ;

--current date
select current_date;

--Current date
select to_char(current_date,'dd');

--Day name
select to_char(current_date,'Day');

--Date wise day
select to_char (date'2004-03-21','day');

--use check clause
Create table student(roll int, sec char(1) check sec in ('A', 'B', 'C'),
City cahr(25) default 'kolkata', Aadhaar_no char(18) unique, sal int, primary key(roll,sec))

--ADD extra column in table
alter table emp add job char(30);

--Column delete in a table
ALTER TABLE emp DROP COLUMN address;

--Delete table quary
drop table emp;

--Delete table row
delete from emp where deptno=1;

--update table content
update emp set empno=10 where sal= 55000;

--densc_rank quary
SELECT empno,deptno,job,DENSE_RANK() OVER (PARTITION BY deptno ORDER BY sal DESC) AS job_rank FROM emp;

--Practice
select ename from emp where sal > (select max(sal) from emp where empno=50);
select * from emp as e join dept as d on e.deptno=d.deptno join salgrade as s on sal>losal;
select * from emp as e join dept as d on d.deptno=e.deptno join salgrade as s on sal between losal and hisal;
select e1.ename,e2.ename from emp e1 join emp e2 on e1.job=e2.job and e1.empno<>e2.empno;
select * from emp;
update emp set job='programmer' where empno=11;
update emp set job='coder' where empno in(2,3);
update emp set job='Desingner' where empno in(4,5);
update emp set job='Haker' where empno in(6,7);
update emp set job='Debugger' where empno in(8,9);
update emp set job='Syber cequrity' where empno=10;
SELECT empno,deptno,job,DENSE_RANK() OVER (PARTITION BY deptno ORDER BY sal DESC) AS job_rank FROM emp;
select empno,ename,deptno,sal,rank() over(order by sal desc) as rank from emp;
select empno, ename,deptno,sal,rank() over(partition by deptno order by sal desc) as rank from emp;
select from(select empno,ename,deptno,sal,rank()over(partition by deptno order by sal desc) as rank from emp)where rank in(2,3);
select * from emp1;
insert into emp1 values(7, 10, 'SAQLIN', 10000, 'Nungi', 'saqlin@gmail.com'),
(6, 10, 'SAINA', 20000, 'Akra', 'saina@gmail.com')
update emp1 set sal=30000 where deptno=30;
create table customer_data(Customer_ID int, Name char(35), Email char(70), Address char(70), Contact char(20));
select * from customer_data;
create table products_data (Product_ID int, Name varchar(35), Price int, Stock int, Category char(50));
select * from products_data;
select * from emp1;
SELECT pg_terminate_backend(pid) FROM pg_stat_activity WHERE usename = 'SAKIL';
alter table emp2 rename to emp1;
drop database employees;
select * from emp where sal<(select sal from emp where deptno=10);
select * from emp where sal < (select sal from emp where ename = 'c');
select from(select empno,ename,sal,deptno, rank() over (partition by deptno order by sal desc)as rank from emp) where rank in(2,3);
select deptno,sum(sal)"Salary" from emp group by deptno order by deptno;
select deptno,count(*)"No of employees" from emp group by deptno;
select dname from dept where deptno = (select deptno from dept where dname = 'code');
select * from emp as e join salgrade as s on sal < losal;
select * from emp1;
select * from emp as e join dept as d on e.deptno = d.deptno join salgrade as s on sal between losal and hisal;
select * from emp as e join dept as d on e.deptno = d.deptno join salgrade as s on sal< losal;
select e1.ename, e2.ename from emp as e1 join emp as e2 on e1.job = e2.job and e1.empno<>e2.empno;
select * from emp as e left join dept as d on e.deptno = d.deptno;
select * from emp as e right join dept as d on e.deptno = d.deptno;
select * from product as p cross join colours a;
select * from colours;
select ename from emp where sal > (select sal from emp where ename = 'a');
select * from emp where sal > (select max(sal) from emp where deptno= 10);
select * from dept;
select * from emp where deptno=10 or deptno=20;
select sum(sal)"total salary" from emp1;
select avg(sal)"average salary" from emp1;
select * from emp where sal < (select sal from emp where deptno = 10);
select * from emp where deptno = 10;
delete from emp where deptno = 11;
select * from emp;
select deptno,sum(sal) "total salary" from emp group by deptno;
select deptno,sum(sal) "total salary" from emp group by deptno order by deptno;
select deptno,sum(sal) "total salary" from emp group by deptno order by deptno desc;
select deptno,sum(sal) "total salary" from emp group by deptno order by deptno asc;
select ename from emp where deptno = (select deptno from dept where dname = 'account');
select ename from emp as e join dept as d on dname = 'account';
select * from dept;
select e1.empno,e1.ename,e1.sal from emp as e1 where e1.sal > (select avg(sal) from emp e2 where e1.deptno = e2.deptno);
select * from emp;
select e1.ename,e2.ename from emp as e1 join emp as e2 on e1.job = e2.job and e1.empno<>e2.empno;
select distinct(deptno) from emp1;
alter table emp add column firnam varchar(50);
alter table emp drop column firnam;
alter table emp alter column name set data type varchar(50);
alter table emp alter column job set default 'IT';
select * from girls;
select firnam,sal,case when sal >= 50000 then 'high' else 'low' end  as sal_cat from girls;
select * from emp;
select * from emp where sal = (select max(sal) from emp where deptno = 10);
select deptno, max(sal) over() from emp;
select deptno ,sum(sal) "total salary" from emp group by deptno;
select deptno, count(*)"No of employees" from emp group by deptno order by deptno desc;
select deptno, count(*)"No of employees" from emp group by deptno order by deptno;
select firnam,lasnam,case when sal<=15000 then 'low salary' when sal between 15000 and 35000 then 'medium salary' when sal>35000 then 'high salary' end as remark
from girls;
select deptno, sum(sal) from employee group by deptno order by deptno;
select concat(firnam,'_',lasnam) from girls;
select concat_ws('',firnam,lasnam) as full_name from girls;
select * from emp;
select * from emp where sal between 50000 and 60000;
select empno,ename,sal,rank()over(partition by deptno order by sal) as rank from emp;
drop table emp;
Select * from emp where deptno = 50;
select ename from emp where ename like '%a%';
select distinct deptno from emp;
select * from emp order by sal desc;
select * from emp limit 3;
select dept,count(empid) from employees group by dept;
Alter table emp add column city Varchar(50);
Alter table emp Drop column city;
Alter table emp rename to employees 1;
Alter table add constaint mob_not_nulcheck(monb!=null);
select fname,salary,case when salary < 20000 then "High Salary" else "Low ssalary" end as "sal_Category" from employees;
Select Fname, case when sal < 60000 then "High" when sal Between (50000 and 30000) then "Mid Salary" else "Low Salary" end ass "sal Category" from emp;
Select 
from emp as e join dept as d
on e.empid =d.empid;
Select * from emp as e join dept as on d.empid = e.empid;