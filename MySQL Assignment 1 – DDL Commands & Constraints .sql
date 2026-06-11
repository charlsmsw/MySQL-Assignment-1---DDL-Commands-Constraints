DROP DATABASE IF EXISTS employee;
create database if not exists employee;
use employee;

create table departments(
department_id int primary key,
department_name varchar(100)
);

create table location(
location_id int primary key,
location varchar (30)
);

CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    gender enum ('M', 'F'),
    age INT ,
    designation VARCHAR(100),
    hire_date DATE,
    department_id INT,
    location_id INT,
    Salary decimal (10.2),
FOREIGN KEY (department_id) REFERENCES Departments(department_id),
FOREIGN KEY (location_id) REFERENCES Location(location_id)
);

-- alter table --
alter table employees
add column email varchar(100);

alter table employees
modify designation varchar(200);

alter table employees
drop column age;

alter table employees
change hire_date date_of_joining date;

-- rename --
rename table departments to department_info;

rename table location to locations;

-- truncate --
truncate table employees;

-- drop--
drop table employees;

drop database employee;

-- constraints--
create table departments(
department_id int primary key ,
department_name varchar(100) unique not null
);

create table location(
location_id int primary key,
location varchar (30) unique not null
);

CREATE TABLE Employees (
employee_id INT PRIMARY KEY,
employee_name VARCHAR(100) NOT NULL,
gender CHAR(1) CHECK (gender IN ('M', 'F')),
age INT check (age >= 18),
designation VARCHAR(100),
hire_date DATE default (current_date),
department_id INT,
location_id INT,
Salary decimal (10.2),
FOREIGN KEY (department_id) REFERENCES Departments(department_id),
FOREIGN KEY (location_id) REFERENCES Location(location_id)
);


