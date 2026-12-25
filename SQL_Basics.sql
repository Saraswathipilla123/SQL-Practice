CREATE DATABASE SQLPractice;
GO

USE SQLPractice;
GO

-- Create Employees table
CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    Salary INT,
    City VARCHAR(50),
    Department VARCHAR(50)
);

-- Insert sample records
INSERT INTO Employees VALUES
(1, 'Ravi', 30000, 'Vizianagaram', 'IT'),
(2, 'Priya', 38000, 'Visakhapatnam', 'HR'),
(3, 'Arun', 28000, 'Srikakulam', 'IT'),
(4, 'Sneha', 45000, 'Vizianagaram', 'Finance'),
(5, 'Kiran', 40000, 'Visakhapatnam', 'HR');

-- 1. Display all employees
SELECT * FROM Employees;

-- 2. Display employee names and salaries
SELECT EmpName, Salary
FROM Employees;

-- 3. Employees earning more than 30000
SELECT *
FROM Employees
WHERE Salary > 30000;

-- 4. Sort employees by salary
SELECT *
FROM Employees
ORDER BY Salary DESC;

-- 5. Count total employees
SELECT COUNT(*) AS TotalEmployees
FROM Employees;

-- 6. Find maximum salary
SELECT MAX(Salary) AS HighestSalary
FROM Employees;

-- 7. Department-wise average salary
SELECT Department, AVG(Salary) AS AverageSalary
FROM Employees
GROUP BY Department;
