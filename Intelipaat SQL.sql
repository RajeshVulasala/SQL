create database happy;

use happy;

create table employee (

e_id int not null,
e_name varchar(20),
e_salary int,
e_gender varchar(20),
e_dept varchar(20),
primary key (e_id)
);

insert into employee value
(1, 'Rajesh', 120000, 'Male', 'Web Development'),
(2, 'Uday', 120000, 'male', 'java Developer'),
(3, 'Chetan', 110000, 'male', 'Editor'),
(4, 'Bhaskar', 110000, 'male', 'Data Analyst'),
(5, 'Sudhakar', 110000, 'male', 'Content Creater');

select * from employee;

select e_name, e_salary from employee;

-- by using " WHERE " cluase.

select * from employee where e_gender='male';

select*from employee where e_salary >= 120000;

select e_name, e_salary, e_gender from employee where e_dept = 'Web Development';


-- OPERATORS ---> AND, OR, NOT 
 
 -- AND Operator display records if all the conditions separated by AND are TRUE 
 
 select * from employee where e_gender= 'male' AND e_dept = 'Web Development';
 
 -- OR Operator records if any of the conditions separated by OR is TRUE
 
 select *from employee where e_dept='Web Development' OR e_dept = 'Content Creater';
 
-- NOT operator display a record if the condition is Not TRUE

select * from employee where  not e_gender = 'male';

-- LIKE and BETWEEN Operators 

-- LIKE ---> used to extract a particular pattern is present 
-- like operator is used in conjunction with WILD CARD CHARACTERS ----> " % " ---> Represents 0, 1 or multiple Characters. " _ " ---> Represents a single charecter

-- SYNTAX : SELECT col_list FROM table_name WHERE column_N LIKE'_xxx%';

select * from employee where e_name LIKE 'R%';
select * from employee where e_salary LIKE '1%';

-- BETWEEN ---> used to select values with in a given range

select * from employee where e_salary between 100000 AND 110000;


-- INNER JOIN --> returns records that have matching values in both the tables. also known as simple joinn
-- SELECT colums FROM table 1 INNER JOIN table2 ON table1.column_x = table2.column_y; 

CREATE TABLE department (
d_id INT not null,
d_name varchar(20),
d_location varchar(20)
);

insert into department values
(1, 'Web Devlopment', 'Andhra'),
(2, 'java Developer', 'Andhra'),
(3, 'Editor', 'Telangana'),
(4, 'Data Analyst', 'Chennai'),
(5, 'Content Creater', 'Mumbai');

select employee.e_name, employee.e_dept, department.d_name, department.d_location From employee INNER JOIN department ON employee.e_dept = department.d_name;