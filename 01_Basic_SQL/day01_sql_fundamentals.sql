-- ==========================================
-- SQL DATA ANALYTICS PRACTICE
-- Day 01: SQL Fundamentals
-- Total Questions: 15
-- Database: Data_Analytics_Practice
-- Tool: MySQL Workbench
-- ==========================================

CREATE DATABASE Data_Analytics_Practice;
USE Data_Analytics_Practice;
CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary INT,
    experience INT,
    city VARCHAR(50)
);
INSERT INTO Employees VALUES
(1, 'Subha', 'IT', 45000, 2, 'Bangalore'),
(2, 'Rahul', 'HR', 35000, 3, 'Mumbai'),
(3, 'Priya', 'IT', 55000, 4, 'Bangalore'),
(4, 'Amit', 'Finance', 40000, 2, 'Delhi'),
(5, 'Neha', 'IT', 60000, 5, 'Hyderabad'),
(6, 'Ravi', 'Finance', 30000, 1, 'Bangalore'),
(7, 'Sneha', 'HR', 50000, 4, 'Mumbai'),
(8, 'Karan', 'IT', 70000, 6, 'Delhi');

#--- 1. Display all employee records. 
select * from Employees;

#--- 2. Display only employee names and salaries.
select emp_name, salary from Employees;

#--- 3. Find employees working in the IT department.
select * from Employees where department='IT';

#--- 4. Find employees earning more than 40,000.
select * from Employees where salary>40000;

#--- 5. Find employees from Bangalore.
select * from Employees where city='Bangalore';

#--- 6. Find employees earning between 30,000 and 50,000.
select * from Employees where salary between 30000 and 50000;

#--- 7. Find employees working in IT or HR.
select * from Employees where department='IT' or department='HR';

#--- 8. Display employees in descending order of salary.
select * from Employees order by salary desc;

#--- 9. Find employees whose names start with S.
select * from Employees where emp_name like 's%';

#--- 10. Find employees with more than 3 years of experience and salary above 40,000.
select * from Employees where experience>3 and salary >40000;

#--- 11. Display all unique department names.
select distinct(department) from Employees;

#--- 12. Find employees belonging to Bangalore or Delhi using the IN operator.
select * from employees where city in('bangalore','Delhi');

#--- 13. Display the top 3 highest-paid employees.
select * from Employees order by salary desc limit 3;

#--- 14. Find employees whose salary is NOT equal to 40,000.
select * from Employees where salary!=40000;

#--- 15. Display the first 5 employee records.
select * from employees limit 5;
