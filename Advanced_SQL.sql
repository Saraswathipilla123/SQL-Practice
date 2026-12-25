USE SQLPractice;
GO

-- 1. INNER JOIN (Self Join)
SELECT
    E1.Name AS Employee1,
    E2.Name AS Employee2,
    E1.Department
FROM Employees E1
INNER JOIN Employees E2
ON E1.Department = E2.Department
AND E1.EmployeeID < E2.EmployeeID;

-- 2. GROUP BY and HAVING
SELECT Department, AVG(Salary) AS AverageSalary
FROM Employees
GROUP BY Department
HAVING AVG(Salary) > 30000;

-- 3. CASE Statement
SELECT Name, Salary,
CASE
    WHEN Salary >= 40000 THEN 'High Salary'
    WHEN Salary >= 30000 THEN 'Medium Salary'
    ELSE 'Low Salary'
END AS SalaryCategory
FROM Employees;

-- 4. ISNULL
SELECT Name, ISNULL(Salary, 0) AS Salary
FROM Employees;

-- 5. UNION
SELECT Name FROM Employees
WHERE Department = 'IT'
UNION
SELECT Name FROM Employees
WHERE Department = 'HR';

-- 6. LEFT JOIN
SELECT E1.Name, E1.Department, E2.Name AS OtherEmployee
FROM Employees E1
LEFT JOIN Employees E2
ON E1.Department = E2.Department
AND E1.EmployeeID <> E2.EmployeeID;


-- 7. RIGHT JOIN
SELECT E1.Name, E1.Department, E2.Name AS OtherEmployee
FROM Employees E1
RIGHT JOIN Employees E2
ON E1.Department = E2.Department
AND E1.EmployeeID <> E2.EmployeeID;


-- 8. FULL OUTER JOIN
SELECT E1.Name, E1.Department, E2.Name AS OtherEmployee
FROM Employees E1
FULL OUTER JOIN Employees E2
ON E1.Department = E2.Department
AND E1.EmployeeID <> E2.EmployeeID;


-- 9. Subquery
SELECT Name, Salary
FROM Employees
WHERE Salary > (
    SELECT AVG(Salary)
    FROM Employees
);


-- 10. EXISTS
SELECT Name, Department
FROM Employees E
WHERE EXISTS (
    SELECT 1
    FROM Employees
    WHERE Department = E.Department
    GROUP BY Department
    HAVING COUNT(*) > 1
);


-- 11. ANY
SELECT Name, Salary
FROM Employees
WHERE Salary > ANY (
    SELECT Salary
    FROM Employees
    WHERE Department = 'HR'
);


-- 12. ALL
SELECT Name, Salary
FROM Employees
WHERE Salary > ALL (
    SELECT Salary
    FROM Employees
    WHERE Department = 'HR'
);


-- 13. COALESCE
SELECT Name, COALESCE(Salary, 0) AS Salary
FROM Employees;
