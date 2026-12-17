create database employee;
use employee;

create table departments (
  department_id int primary key,
  department_name varchar(100)
);

 create table location (
  location_id int primary key,
  location varchar(30)
);

create table employees (
  employee_id int primary key,
  employee_name varchar(50),
  gender enum('M','F'),
  age int,
  hire_date date,
  designation varchar(100),
  department_id int,
  location_id int,
  salary decimal(10,2),
  foreign key (department_id) references departments(department_id),
  foreign key (location_id) references location(location_id)
);
alter table employees ADD COLUMN email VARCHAR(100);
alter table employees MODIFY COLUMN designation VARCHAR(255);
alter table employees DROP COLUMN age;
alter table employees CHANGE hire_date date_of_joining DATE;
rename table departments TO Departments_Info;
rename table location TO Locations;
truncate table employees;
drop table employees;
drop database employee;