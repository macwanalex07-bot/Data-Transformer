CREATE DATABASE data_transformer;
USE data_transformer;

-- Customers
CREATE TABLE Customers (
  CustomerID INT PRIMARY KEY,
  FirstName VARCHAR(100) NOT NULL,
  LastName VARCHAR(100) NOT NULL,
  Email VARCHAR(150) UNIQUE NOT NULL,
  RegistrationDate DATE NOT NULL
);

-- Orders
CREATE TABLE Orders (
  OrderID INT PRIMARY KEY,
  CustomerID INT,
  OrderDate DATE NOT NULL,
  TotalAmount DECIMAL(10,2) NOT NULL,
  FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- Employees
CREATE TABLE Employees (
  EmployeeID INT PRIMARY KEY,
  FirstName VARCHAR(100) NOT NULL,
  LastName VARCHAR(100) NOT NULL,
  Department VARCHAR(100) NOT NULL,
  HireDate DATE NOT NULL,
  Salary DECIMAL(12,2) NOT NULL
);


INSERT INTO Customers VALUES
(1, 'John', 'Doe', 'john.doe@email.com', '2022-03-15'),
(2, 'Jane', 'Smith', 'jane.smith@email.com', '2021-11-02');


INSERT INTO Orders VALUES
(101, 1, '2023-07-01', 150.50),
(102, 2, '2023-07-03', 200.75);


INSERT INTO Employees VALUES
(1, 'Mark', 'Johnson', 'Sales', '2020-01-15', 50000.00),
(2, 'Susan', 'Lee', 'HR', '2021-03-20', 55000.00);


-- 1. INNER JOIN
SELECT o.OrderID, o.OrderDate, o.TotalAmount, c.FirstName, c.LastName, c.Email
FROM Orders o
INNER JOIN Customers c ON o.CustomerID = c.CustomerID;

-- 2. LEFT JOIN
SELECT c.CustomerID, c.FirstName, c.LastName, o.OrderID, o.TotalAmount
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID;

-- 3. RIGHT JOIN
SELECT o.OrderID, o.TotalAmount, c.FirstName, c.LastName
FROM Orders o
RIGHT JOIN Customers c ON o.CustomerID = c.CustomerID;

-- 4. FULL OUTER JOIN (simulate with UNION of LEFT + RIGHT)
SELECT c.CustomerID, c.FirstName, o.OrderID, o.TotalAmount
FROM Customers c LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
UNION
SELECT c.CustomerID, c.FirstName, o.OrderID, o.TotalAmount
FROM Customers c RIGHT JOIN Orders o ON c.CustomerID = o.CustomerID;

-- 5. Customers with orders > average
SELECT * FROM Customers
WHERE CustomerID IN (
  SELECT CustomerID FROM Orders
  WHERE TotalAmount > (SELECT AVG(TotalAmount) FROM Orders)
);

-- 6. Employees with salary > average
SELECT * FROM Employees
WHERE Salary > (SELECT AVG(Salary) FROM Employees);

-- 7. Extract year and month
SELECT OrderID, YEAR(OrderDate) AS Year, MONTH(OrderDate) AS Month FROM Orders;

-- 8. Days difference
SELECT OrderID, DATEDIFF(CURDATE(), OrderDate) AS DaysSinceOrder FROM Orders;

-- 9. Format date
SELECT OrderID, DATE_FORMAT(OrderDate, '%d-%b-%Y') AS FormattedDate FROM Orders;

-- 10. Full name
SELECT CONCAT(FirstName, ' ', LastName) AS FullName FROM Customers;

-- 11. Replace string
SELECT REPLACE(FirstName, 'John', 'Jonathan') AS UpdatedName FROM Customers;

-- 12. Upper/lower case
SELECT UPPER(FirstName) AS UpperFirst, LOWER(LastName) AS LowerLast FROM Customers;

-- 13. Trim spaces
SELECT TRIM(Email) AS CleanEmail FROM Customers;

-- 14. Running total
SELECT OrderID, OrderDate, TotalAmount,
       SUM(TotalAmount) OVER (ORDER BY OrderDate) AS RunningTotal
FROM Orders;

-- 15. Rank orders
SELECT OrderID, TotalAmount,
       RANK() OVER (ORDER BY TotalAmount DESC) AS RankByAmount
FROM Orders;
-- 16. Discount by amount
SELECT OrderID, TotalAmount,
       CASE
         WHEN TotalAmount > 1000 THEN '10% Discount'
         WHEN TotalAmount > 500 THEN '5% Discount'
         ELSE 'No Discount'
       END AS DiscountCategory
FROM Orders;

-- 17. Salary categories
SELECT EmployeeID, FirstName, Salary,
       CASE
         WHEN Salary > 60000 THEN 'High'
         WHEN Salary BETWEEN 40000 AND 60000 THEN 'Medium'
         ELSE 'Low'
       END AS SalaryCategory
FROM Employees;