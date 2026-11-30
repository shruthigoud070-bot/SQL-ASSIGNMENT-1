-- Create Database
CREATE DATABASE employee;
USE employee;


-- Create Departments Table
CREATE TABLE departments (
    department_id INT,
    department_name VARCHAR(30));


-- Create Location Table
CREATE TABLE location (
    location_id INT,
    location VARCHAR(100));


-- Create Employees Table
CREATE TABLE employees (
    employee_id INT,
    employee_name VARCHAR(50),
    gender varchar(1),
    age INT,
    hire_date DATE,
    designation VARCHAR(100),
    department_id INT,
    location_id INT,
    salary DECIMAL(10,2));


-- Add 'email' column
ALTER TABLE employees 
ADD email VARCHAR(100);


-- Modify data type of 'designation' column
ALTER TABLE employees 
MODIFY designation VARCHAR(200);


-- Drop 'age' column
ALTER TABLE employees 
DROP COLUMN age;

-- Rename 'hire_date' column to 'date_of_joining'
ALTER TABLE employees
rename column hire_date to date_of_joining;

-- Rename 'location' to 'Locations'
RENAME TABLE location TO Locations;

-- Rename departments to Departments_Info
RENAME TABLE departments TO Departments_Info;

 -- Table Truncation (TRUNCATE)
TRUNCATE TABLE employees;

--  Drop Employees Table
 drop table employees;
 
 -- Drop 'employee' Database
DROP DATABASE employee;

-- Recreate Database
DROP DATABASE IF EXISTS employee;
CREATE DATABASE employee;
USE employee;

CREATE TABLE departments(
department_id INT PRIMARY KEY,                       
department_name VARCHAR(30) NOT NULL UNIQUE      
);

CREATE TABLE location(
location_id INT PRIMARY KEY,
location VARCHAR(100) NOT NULL
);

CREATE TABLE employees(
    employee_id INT PRIMARY KEY,                        
    employee_name VARCHAR(50) NOT NULL,                 
    gender VARCHAR(1) NOT NULL,                      
    age INT CHECK(age >= 18),                           
    hire_date DATE DEFAULT CURRENT_DATE,             
    designation VARCHAR(100),
    department_id INT,
    location_id INT,
    salary DECIMAL(10,2));
    
    

    -- Foreign Key constraints to link tables
    CONSTRAINT fk_employee_department 
	FOREIGN KEY (department_id) REFERENCES departments(department_id) 
    ;



    CONSTRAINT fk_employee_location 
    FOREIGN KEY (location_id) REFERENCES location(location_id)
    ;

	
    
select * from employees;

