Create database tfimovies;
use tfimovies;

create table Movies(
movie_id int primary key auto_increment,
title varchar(255) not null,
release_year INT not null,
genre varchar(100) not null,
language varchar(100) default 'Telugu',
duration_minutes Int not null,
rating decimal(3,1),
director_id int,
foreign key (director_id) references Directors(director_id)
);
select*from Movies;
select*from Box_office;
Create table Directors (
director_id Int primary key auto_increment,
name varchar(100) not null,
dob date,
nationality varchar(100),
awards text
);

Create table Actors (
actor_id Int primary key auto_increment,
name varchar(100) not null,
dob date,
gender char(1),
nationality varchar(100),
debut_year year
);

Create table MovieCast (
movie_id Int,
actor_id Int,
role_name varchar(255),
Screen_time_minutes int,
foreign key (movie_id) references Movies (movie_id),
foreign key (actor_id) references Actors (actor_id),
primary key (movie_id , actor_id)
);

Create table Box_office (
movie_id Int, budget bigint,
box_office_collection bigint,
domestic_collection bigint,
international_collection bigint,
foreign key (movie_id) references Movies (movie_id),
primary key (movie_id)
);

insert into Directors (name, dob, nationality, awards) values 
('s.s. Rajamouli', '1973-10-10', 'indian','padma shri'),
('trivikram srinivas', '1971-10-10', 'indian', 'Nandhi award'),
('puri jagannadh', '1976-10-10', 'indian', 'Filmfare award'),
('Sukumar', '1970-10-10', 'indian', 'Filmfare award, nandhi award');
insert into Directors (name, dob, nationality, awards) values 
('Rajesh', '2004-06-27', 'indian', 'Filmfare'),
('Rajesh Vulasala', '2004-06-27', 'indian', 'Filmfare');
insert into Directors (name, dob, nationality, awards) values 
('Rajesh.v', '2004-06-27', 'indian', 'Filmfare'),
('Vulasala Rajesh', '2004-06-27', 'indian', 'Filmfare');

insert into Movies (title, release_year, genre, duration_minutes, rating, director_id)values 
('Bhahubali: the begining', '2015', 'Action', 159, 8.1, 1),
('Ala vaikunntapuramlo', '2020', 'Drama', 165, 8.1, 2),
('pokiri', '2006', 'Action', 159, 8.1, 3),
('Rangastalam', '2018', 'Action', 159, 8.1, 4);
insert into Movies (title, release_year, genre, duration_minutes, rating, director_id)values
('Dabang', '2019', 'Action', 160, 8.2, 5),
('premalu', '2024', 'Drama', 160,8.5, 6);
insert into Movies (title, release_year, genre, language, duration_minutes, rating, director_id)values
('Dabang', '2019', 'Action', 'Hindi', 160, 8.2, 7),
('premalu', '2024', 'Drama', 'Malayalam', 160,8.5, 8);


insert into Actors (name, dob, gender, nationality, debut_year) values 
('Prabhas', '1979-10-23', 'M','indian', 2002),
('Allu Arjun', '1983-04-08', 'M','indian', 2003),
('Mahesh Babu', '1975-08-09', 'M','indian', 1999),
('Ram Charan', '1985-03-27', 'M','indian', 2007);

insert into MovieCast (movie_id, actor_id, role_name, Screen_time_minutes) values
(1, 1, 'Shivudu', 120),
(2, 2, 'Bantu', 140),
(3, 3, 'pandu', 130),
(4, 4, 'Chitti babu', 150);

insert into box_office (movie_id, budget, box_office_collection, domestic_collection, international_collection)values
(1, 1800000000, 6000000000, 4500000000, 1500000000),
(2, 1900000000, 6100000000, 4600000000, 1600000000),
(3, 2000000000, 6200000000, 4700000000, 1700000000),
(4, 1800000000, 6300000000, 4800000000, 1800000000);
insert into box_office (movie_id, budget, box_office_collection, domestic_collection, international_collection)values
(7, 2800000000, 6000000000, 4500000000, 1500000000),
(8, 3800000000, 6000000000, 4500000000, 1500000000);
insert into box_office (movie_id, budget, box_office_collection, domestic_collection, international_collection)values
(11, 2800000000, 6000000000, 4500000000, 1500000000),
(12, 3800000000, 6000000000, 4500000000, 1500000000);
Show tables;

Select*from box_office;
select  budget, box_office_collection from box_office;

-- Excercise
Create table books (
book_id int,
title varchar(100),
author varchar(100),
genre varchar(100),
price int,
published_year year,
in_stock boolean
);

insert into books values 
(1, 'kalrux', 'Rajesh', 'Social Networking', 2500, 2025, TRUE);

select title, published_year from books; 

-- CONSTRAINTS
CREATE TABLE Employees(
employee_id INT PRIMARY KEY,
name VARCHAR(100) NOT NULL,
salary DECIMAL(10,2)
);
insert into Employees values
(1, 'Rajesh', 100000);

insert into Employees (employee_id, salary) values
(2, 100000);

insert into Employees (name, salary) values
('Rajesh', 100000);

insert into Employees (employee_id, name) values
(3,'Ram');

select*from Employees;

-- UNIQUE Constraint
create table users(
user_id INT PRIMARY KEY,
username varchar(100) UNIQUE
);
insert into users values 
(1, 'Rajesh');

insert into users values 
(2, 'Rajesh Vulasala');

select*from users;

-- DEFAULT Constraint
create table Orders (
order_id int primary key,
order_date date DEFAULT '2025-06-27'
);

insert into Orders values
(1, '2025-06-15');
insert into Orders (order_id) values
(2);
select*from Orders;

-- CHECK Constraint
create table Products (
product_id int primary key,
price int,
quantity int CHECK (quantity>=0)
);
insert into Products values
 (1, 2000, 0);
 insert into Products values
 (1, 2000, -2);
 
 -- WHERE Cluase --> used filter records , here iam using movies table 
 select*from Movies Where release_year >= 2020;
 -- Using Operators with WHERE 
-- here we using box_office table for Arithmetic oper

select movie_id, box_office_collection - budget AS profit_or_loss FROM box_office; 

-- comparison operators here using Actors table
select*from Actors;
select*from Actors where debut_year>2000;

-- logical operators here we are using movies table 
select title, release_year From movies where language = 'Telugu' AND release_year=2015;
select title, release_year From movies where language = 'English' OR release_year=2015;
select*from movies where not language='English';
select*from movies where language in ('English','Telugu');
select*from movies where language = 'Telugu';
select title, release_year From movies where release_year between  2015 AND 2022;
select*from movies where title LIKE 'bhahu%';
select*from movies where title LIKE '%bhahubali: the%';
select*from movies where title LIKE 'poki_i';

-- ORDER BY is used to get an ordered result ---> Ascending order | Descending Order
-- Here we using movies table 
Select title, release_year from movies ORDER BY release_year DESC;

--  LIMIT -- to give an limit to get result in no. of rows
-- here we using movies
select*from movies LIMIT 2;

-- AGGREGATE FUNCTIONS ---> Count, Max, Min, Sum, Avg.alter
-- Count --- using movies table
select COUNT(*) AS total_Count from movies;
select count(*) from movies;

-- Max 
select MAX(budget) from Box_office;
-- Min
select MIN(budget) from Box_office;
-- SUM
select SUM(box_office_collection) AS total_sum from Box_office;
-- AVG 
select AVG(rating) from movies;

-- GROUP BY clause groups rows that have the same value in specified columns into summary rows, like "total" , "Average", "Count",etc. It is often used with aggregate functions.
select language, SUM(box_office_collection) AS total_collection FROM Movies m JOIN Box_office b ON m.movie_id = b.movie_id GROUP BY language;

-- HAVING --> Cluase is used to filter groups created by the GROUP BY clause. It is similar to the WHERE clause but it is used with aggregate functions
-- Syntax --> SELECT column1, Aggregate function(column2) from table_name GROUP BY column1 HAVING Condition;
select language, SUM(box_office_collection) AS total_collection FROM Movies m JOIN Box_office b ON m.movie_id = b.movie_id GROUP BY language HAVING sum(box_office_collection)>20000000000;

-- UPDATE --> modify existing records 
-- Syntax --> UPDATE table_name SET column1=value1, column2=value2 .... WHERE Condition;
SELECT *from Movies;
UPDATE Movies SET rating = 9.0 WHERE title='pokiri';

-- to make safe mode off in sql 
SET SQL_SAFE_UPDATES = 0;
-- to make safe mode ON
SET SQL_SAFE_UPDATES =1;

-- DELETE --> if You want to removie existing records 
-- Syntax --> DELETE from table_name WHERE condition;
CREATE TABLE Admin (
	user_id INT Primary key auto_increment,
    User_name VARCHAR(200));
Insert into Admin(User_name)values
('Rajesh');
Insert into Admin(User_name)values
('Rajesh _Vulasala');
DELETE FROM Admin WHERE User_name ='Rajesh';
select*from Admin;

-- CASCADING for foriegn Keys
-- On DETE CASCADE --> Autometically deletes all  rows in the child table that reference the deleted row in the parent table.
-- here we create another database for this
 CREATE DATABASE SALAR;
 use SALAR;
 create table Movies(
movie_id int primary key auto_increment,
title varchar(255) ,
release_year INT ,
genre varchar(100),
language varchar(100) default 'Telugu',
duration_minutes INT,
rating decimal(3,1)
);
Create table Box_office (
box_office_id INT Primary key,
movie_id Int, budget bigint,
box_office_collection bigint,
foreign key (movie_id) references Movies (movie_id)
ON DELETE CASCADE
);

-- Inserting data into Movies table
INSERT INTO Movies (title, release_year, genre, language, duration_minutes, rating) VALUES
('RRR', 2022, 'Action', 'Telugu', 182, 8.5),
('Baahubali: The Beginning', 2015, 'Epic', 'Telugu', 159, 8.0),
('Pushpa: The Rise', 2021, 'Action', 'Telugu', 179, 7.6),
('Ala Vaikunthapurramuloo', 2020, 'Family Drama', 'Telugu', 165, 7.3),
('Eega', 2012, 'Fantasy', 'Telugu', 145, 7.7);

-- Inserting data into Box_office table
INSERT INTO Box_office (box_office_id, movie_id, budget, box_office_collection) VALUES
(1, 1, 550000000, 1200000000),  -- RRR
(2, 2, 180000000, 650000000),  -- Baahubali: The Beginning
(3, 3, 200000000, 370000000),  -- Pushpa: The Rise
(4, 4, 100000000, 280000000),  -- Ala Vaikunthapurramuloo
(5, 5, 26000000, 130000000);   -- Eega

select*from Movies;
select*from Box_office;
SET SQL_SAFE_UPDATES = 0;
DELETE From Movies where title='RRR';

-- ON UPDATE CASCADE --> Automatically updates all rows in the child table when the referenced row in the parent table is updated
 CREATE DATABASE KALKI;
 USE KALKI;
create table Movies(
movie_id int primary key auto_increment,
title varchar(255) ,
release_year INT ,
genre varchar(100),
language varchar(100) default 'Telugu',
duration_minutes INT,
rating decimal(3,1)
);
Create table Box_office (
box_office_id INT Primary key,
movie_id Int, budget bigint,
box_office_collection bigint,
foreign key (movie_id) references Movies (movie_id)
ON UPDATE CASCADE
);
SHOW TABLES;
INSERT INTO Movies (title, release_year, genre, language, duration_minutes, rating) VALUES
('RRR', 2022, 'Action', 'Telugu', 182, 8.5),
('Baahubali: The Beginning', 2015, 'Epic', 'Telugu', 159, 8.0),
('Pushpa: The Rise', 2021, 'Action', 'Telugu', 179, 7.6),
('Ala Vaikunthapurramuloo', 2020, 'Family Drama', 'Telugu', 165, 7.3),
('Eega', 2012, 'Fantasy', 'Telugu', 145, 7.7);

-- Inserting data into Box_office table
INSERT INTO Box_office (box_office_id, movie_id, budget, box_office_collection) VALUES
(1, 1, 550000000, 1200000000),  -- RRR
(2, 2, 180000000, 650000000),  -- Baahubali: The Beginning
(3, 3, 200000000, 370000000),  -- Pushpa: The Rise
(4, 4, 100000000, 280000000),  -- Ala Vaikunthapurramuloo
(5, 5, 26000000, 130000000);   -- Eega
select*from Movies;
select*from Box_office;

UPDATE Movies SET movie_id = 143 WHERE title = 'Baahubali: The Beginning';

-- OTHER CASCADING OPTIONS
-- SET NUTLL --> if a row in parent table is deleted or updated, the foreign key in the child table is set to NUUL.
-- SET DEFAULT --> if a row in the parent table is deleted or updated, the foreign in the child table is set to a default value.
-- NO ACTION --> the default behaviour where no action is taken on the child table when the parent table is updated or delated. This can lead to a constraint violation if the operation leaves orphaned rows in the child table
-- RESTRICT --> Prevents the delete or update operation on the parent table if there are related rows in the child table.   

EPPUDU KASEPU MANAM TABLES THO ADUKUNDHAM 

-- ALTER TABLE: Adds new columns
ALTER TABLE Movies ADD director_id INT;

-- MODIFY --> used to modify existing data
ALTER TABLE Movies MODIFY rating DECIMAL(4,2);

-- DROP : used to drop any column in existing table
 ALTER TABLE Movies DROP COLUMN director_id;
 
-- DROP TABLE: is used to drop an enter table from any database
CREATE TABLE Admin (
	user_id INT Primary key auto_increment,
    User_name VARCHAR(200));
Insert into Admin(User_name)values
('Rajesh');
Insert into Admin(User_name)values
('Rajesh _Vulasala');
select*from Admin;
show tables;
Trying to removie Admin table using drop
DROP TABLE Admin;
 
-- RENAME --> IT IS USED TO RENAME ANY EXISTING TABLE IN DATABSE
CREATE TABLE Admin (
	user_id INT Primary key auto_increment,
    User_name VARCHAR(200));
Insert into Admin(User_name)values
('Rajesh');
Insert into Admin(User_name)values
('Rajesh _Vulasala');
select*from RAJESH_VULASALA
Rename TABLE Admin to RAJESH_VULASALA;

-- TRUNCATE --> used to removie all records in table without deleting actual table
TRUNCATE TABLE RAJESH_VULASALA;
Use tfimovies;
show tables;

CREATE table films 
( 
	film_id int,
    title varchar(20),
    director_id int
);
CREATE table directors 
( 
	director_id int,
    name varchar(20)
);
insert into films values
(1,'RRR',101),
(2,'Pushpa', 102),
(3, 'KGF', 103);
insert into directors values
(101,'Rajamouli'),
(102,'Sukumar'),
(103, 'Neel mawa');