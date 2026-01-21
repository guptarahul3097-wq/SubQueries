CREATE DATABASE EMPLOYEE;
USE EMPLOYEE;

CREATE TABLE EMPLOYEE(
emp_id INT PRIMARY KEY,
name VARCHAR(50),
department_id VARCHAR(50),
salary INT
);
INSERT INTO EMPLOYEE (emp_id, name, department_id, salary) VALUES
(101, 'Abhishek', 'D01', 60000),
(102, 'Shubham', 'D01', 50000),
(103, 'Priya', 'D02', 67000),
(104, 'Rohit', 'D02', 64000),
(105, 'Neha', 'D03', 72000),
(106, 'Aman', 'D03', 55000),
(107, 'Ravi', 'D04', 60000),
(108, 'Sneha', 'D04', 75000),
(109, 'Kiran', 'D05', 70000),
(110, 'Tanuja', 'D06', 68000);
CREATE DATABASE Department;
USE Department;

CREATE TABLE Department(
department_id VARCHAR(50),
department_name VARCHAR(50),
location VARCHAR(50)
);



INSERT INTO Department (department_id, department_name, location) VALUES
('D01', 'Sales', 'Mumbai'),
('D02', 'Marketing', 'Delhi'),
('D03', 'Finance', 'Pune'),
('D04', 'HR', 'Bengaluru'),
('D05', 'IT', 'Hyderabad');

CREATE DATABASE Sales;
USE Sales;

CREATE TABLE Sales(
sale_id INT PRIMARY KEY,
emp_id INT,
sale_amount DECIMAL(10,2),
sale_date DATE
);

SELECT name FROM EMPLOYEE WHERE salary>(SELECT AVG(salary)FROM EMPLOYEE);

SELECT name
FROM EMPLOYEE
WHERE department_id = (
SELECT "Top 1" department_id
FROM EMPLOYEE
GROUP BY department_id
ORDER BY AVG(salary)DESC
);



SELECT name FROM EMPLOYEE WHERE emp_id IN (SELECT DISTINCT emp_id FROM sales);
 
SELECT name
FROM EMPLOYEE
WHERE emp_id=(
SELECT emp_id
FROM sales
WHERE sale_amount = (SELECT MAX(sale_amount) FROM sales)
);

SELECT name
FROM EMPLOYEE
WHERE salary>(SELECT salary FROM EMPLOYEE WHERE name ='Shubham');

SELECT name
FROM EMPLOYEE
WHERE department_id = (SELECT department_id FROM EMPLOYEE WHERE name = 'Abhishek')
AND name <> 'Abhishek';

SELECT department_name
FROM Departments d
WHERE EXISTS (
SELECT 1
FROM EMPLOYEE  E
WHERE E.department_id = d.department_id
AND e.salary > 60000
);

SELECT d.department_name
FROM Departments d
JOIN EMPLOYEE E ON d.department_id = e.department_id
JOIN Sales s ON e.empl_id = s.empl_id
WHERE s.sale_amount = (SELECT MAX(sale_amount) FROM Sales);

SELECT e.name
FROM EMPLOYEE e
JOIN Sales s ON e.empl_id = s.empl_id
WHERE s.sale_amount > (SELECT AVG(sale_amount) FROM Sales);


SELECT SUM(s.sale_amount) AS total_sales
FROM Sales s
JOIN employee e ON s.empl_id = e.empl_id
WHERE e.salary > (SELECT AVG(salary) FROM employee);

SELECT name
FROM Employee e
WHERE NOT EXISTS (
SELECT 1
FROM Sales s
WHERE s.empl_id = e.empl_id
);

SELECT department_name
FROM Employee e
JOIN Departments d ON e.department_id = d.department_id
GROUP BY d.department_id, d.department_name
HAVING AVG(e.salary) > 55000;

SELECT d.department_name
FROM Departments d
JOIN Employees e ON d.department_id = e.department_id
JOIN Sales s ON e.employee_id = s.employee_id
GROUP BY d.department_id, d.department_name
HAVING SUM(s.sale_amount) > 10000;

WITH RankedSales AS (
SELECT
empl_id,
DENSE_RANK() OVER (ORDER BY sale_amount DESC) as rnk
FROM Sales
)
SELECT e.name
FROM Employees e
JOIN RankedSales rs ON e.empl_id = rs.empl_id
WHERE rs.rnk = 2;

SELECT name
FROM Employee
WHERE salary > (SELECT MAX(sale_amount) FROM Sales);







