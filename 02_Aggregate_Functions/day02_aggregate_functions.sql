-- ==========================================
-- SQL DATA ANALYTICS PRACTICE
-- Day 02: Aggregate Functions
-- Total Questions: 25
-- Database: Data_Analytics_Practice
-- Tool: MySQL Workbench
-- ==========================================

#--- 1. Count the total number of employees.
select count(*) from Employees;

#--- 2. Find the total salary paid to all employees.
select sum(salary) from Employees;

#--- 3. Calculate the average salary of employees.
select avg(salary) from Employees;

#--- 4. Find the highest salary.
select max(salary) from Employees;

#--- 5. Find the lowest salary.
select min(salary) from Employees;

#--- 6. Count how many employees work in the IT department.
select count(department) from Employees where department='IT';

#--- 7. Calculate the total salary of employees working in HR.
select sum(salary) as total_salary from Employees where department='HR';

#--- 8. Find the average salary of employees working in Finance.
select avg(salary) as avg_salary from employees where department='Finance';

#--- 9. Display the total number of employees in each department.
select department,count(*) as total_number from Employees group by department;

#--- 10. Find the average salary for each department.
select department,avg(salary) as avg_salary from Employees group by department;

#--- 11. Find the maximum salary in each department.
select department,max(salary) as max_salary from Employees group by department;

#--- 12. Find the minimum salary in each department.
select department,min(salary) as min_salary from Employees group by department;

#--- 13. Calculate the total salary paid by each department.
select department,sum(salary) as total_salary from Employees group by department;

#--- 14. Count the number of employees in each city.
select city,count(*) as no_emp from Employees group by city;

#--- 15. Find the average salary in each city.
select city,avg(salary) as avg_salary from Employees group by city;

#--- 16. Display departments having more than 2 employees.
SELECT department, COUNT(*) AS total_employees
FROM Employees
GROUP BY department
HAVING COUNT(*) > 2;

#--- 17. Find departments whose average salary is greater than ₹40,000.
select department, avg(salary) as avg_salary 
from Employees 
group by department 
having avg(salary)>40000;

#--- 18. Find departments where the total salary is greater than ₹1,00,000.
select department,sum(salary) as total_salary 
from Employees 
group by department
having total_salary>100000;

#--- 19. Count the number of employees in each city and display only cities having more than 2 employees.
select count(*) as no_of_emp, city 
from Employees 
group by city 
having count(*)>2;

#--- 20. Find departments where the maximum salary is greater than ₹50,000.
select department, max(salary) as max_salary 
from Employees 
group by department
having max_salary>50000;

#--- 21. Find the department with the highest average salary.
select department, avg(salary) as avg_salary 
from Employees 
group by department
order by avg_salary desc limit 1;

#--- 22. Display departments where the minimum salary is below 35,000.
select department, min(salary) as min_salary 
from Employees 
group by department 
having min_salary<35000;

#--- 23. Find the total number of employees earning more than 40,000 in each department.
select count(*) as total_no_emp, department
from Employees 
where salary>40000 group by department;

#--- 24. Display departments having at least 3 employees and an average salary above 40,000.
select department
from Employees 
group by department 
having count(*)>=3 and avg(salary)>40000;

-- 25. Find the second-highest department-wise average salary.
select department, avg(salary) as avg_salary 
from Employees 
group by department
order by avg_salary desc limit 1 offset 1;
