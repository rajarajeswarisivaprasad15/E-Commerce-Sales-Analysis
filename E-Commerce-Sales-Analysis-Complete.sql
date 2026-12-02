USE EcommerceDB;
GO
CREATE TABLE Customers(
CustomerID INT PRIMARY KEY,
CustomerName VARCHAR(100),
City VARCHAR(50),
Email VARCHAR(100)
);
CREATE  TABLE Products(
ProductID INT PRIMARY KEY,
ProductName VARCHAR(100),
Category VARCHAR(50),
Price DECIMAL (10,2)
);
CREATE TABLE Orders(
OrderID INT PRIMARY KEY,
CustomerID INT,
OrderDate DATE,
Quantity INT,
ProductID INT,
FOREIGN KEY(CustomerID)
REFERENCES Customers(CustomerID),
FOREIGN KEY(ProductID)
REFERENCES Products(ProductID)
);
USE EcommerceDB;
GO
SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE ='BASE TABLE';
SELECT * FROM Customers;
SELECT * FROM Products;
SELECT * FROM Orders;
INSERT INTO Customers
(CustomerID, CustomerName, City, Email)
VALUES
(1, 'Ravi', 'Chennai', 'ravi@gmail.com'),
(2, 'Priya', 'Bangalore', 'priya@gmail.com'),
(3, 'Kiran', 'Hyderabad', 'kiran@gmail.com'),
(4, 'Anu', 'Puttur', 'anu@gmail.com'),
(5, 'Rahul', 'Chennai', 'rahul@gmail.com');
INSERT INTO Products
(ProductID, ProductName, Category, Price)
VALUES
(101, 'Laptop', 'Electronics', 55000),
(102, 'Mobile', 'Electronics', 20000),
(103, 'Headphones', 'Accessories', 1500),
(104, 'Keyboard', 'Accessories', 1000),
(105, 'Tablet', 'Electronics', 25000);
INSERT INTO Orders
(OrderID, CustomerID, OrderDate, Quantity, ProductID)
VALUES
(1001, 1, '2026-01-05', 1, 101),
(1002, 2, '2026-01-06', 2, 103),
(1003, 3, '2026-01-07', 1, 102),
(1004, 1, '2026-01-08', 1, 104),
(1005, 4, '2026-01-09', 2, 105),
(1006, 5, '2026-01-10', 1, 103);
USE EcommerceDB;
GO
SELECT 
SUM(O.Quantity*P.Price) AS
Total_Revenue
FROM Orders O
INNER JOIN Products  P
ON O.ProductID = P.ProductID;
SELECT 
P.ProductName,
SUM(O.Quantity * P.Price) AS
Total_Sales
FROM Orders O
INNER JOIN Products P
ON O.ProductID = P.ProductID
GROUP BY P.ProductName
ORDER BY Total_Sales DESC;
SELECT 
C.CustomerName,
 SUM(O.Quantity  * P.Price ) AS
Total_Spending
FROM Customers C
INNER JOIN Orders O
ON C.CustomerID= O.CustomerID
INNER JOIN Products P
ON O.ProductID = P.ProductID
GROUP BY C.CustomerName
Order BY Total_Spending DESC;
SELECT 
C.City,
SUM(O.Quantity * P. Price) AS
Total_Revenue 
FROM Customers C 
INNER JOIN Orders O
ON C.CustomerID = O. CustomerID
INNER JOIN Products P
ON O.ProductID = P.ProductID
GROUP BY C.City
ORDER BY Total_Revenue DESC;
SELECT COUNT(*) AS Total_Orders 
FROM Orders;
SELECT DISTINCT City
FROM Customers;
SELECT 
ProductName,
Price,
CASE
WHEN Price >= 30000 THEN
'EXPENSIVE'
WHEN Price >= 10000 THEN 'MEDIUM'
ELSE 'AFFORDABLE'
END AS Price_Category
FROM Products;
SELECT 
C.CustomerName,
SUM(O.Quantity * P.Price) AS
Total_Spending 
FROM Customers C
JOIN Orders O
ON C. CustomerID = O.CustomerID
JOIN Products P
ON O.ProductID = P.ProductID
GROUP BY C.CustomerID,C.CustomerName
HAVING SUM(O.Quantity * P. Price) >10000
-- Total customers
SELECT COUNT(*) AS Total_Customers
FROM Customers;

-- Highest product price
SELECT MAX(Price) AS Highest_Price
FROM Products;

-- Average product price
SELECT AVG(Price) AS Average_Price
FROM Products;
SELECT MIN(Price) AS Lowest_Price 
From Products;
SELECT Category,
COUNT(*) AS Total_Products 
FROM Products 
GROUP BY Category;
SELECT Category,
SUM(Price) AS Total_Category_Value
FROM Products 
Group BY Category;
SELECT Category,
AVG(Price) AS Average_Price
FROM Products 
GROUP BY Category;
SELECT Category,
COUNT(*) AS Total_Products 
FROM Products 
GROUP BY Category
HAVING COUNT(*) >2;
SELECT Category,
SUM(Price) AS Total_Category_Value
FROM Products 
GROUP BY Category
HAVING SUM(Price) > 10000;
SELECT C.CustomerName,
COUNT(O.OrderID) AS Total_Orders
FROM Customers C
INNER JOIN Orders O
ON C.CustomerID = O.CustomerID
GROUP BY C.CustomerID,C.CustomerName
HAVING COUNT(O.OrderID)>1;
SELECT C.CustomerName,
SUM(O.Quantity *Price) AS
Total_Spending
FROM Customers C
INNER JOIN Orders O 
ON C.CustomerID = O.CustomerID
INNER JOIN Products P
 ON O.ProductID = P.ProductID
 GROUP BY C.CustomerID,C.CustomerName
 HAVING SUM(O.Quantity * Price)> 10000
 ORDER BY Total_Spending DESC;
 SELECT 
 C.City,
 SUM(O.Quantity * P.Price) AS
 Total_Revenue
 FROM Customers C
 INNER JOIN Orders O 
 ON C.CustomerID = O. CustomerID
 INNER JOIN Products P
 ON O.ProductID = P.ProductID
 GROUP BY C.City
 ORDER BY Total_Revenue DESC;
 SELECT P.ProductName,
 SUM(O.Quantity) AS
 Total_Quantity_Sold,
 SUM(O.Quantity * Price) AS
 Total_Revenue 
 FROM Products P 
 INNER JOIN Orders O 
 ON P.ProductID = O.ProductID
 GROUP BY P.ProductID,P.ProductName
 ORDER BY Total_Revenue DESC;
 SELECT TOP 3
 P.ProductName,
 SUM(O.Quantity) AS
 Total_Quantity_Sold,
 SUM(O.Quantity *P. Price) AS
 Total_Revenue
 FROM Products P
 INNER JOIN Orders O
 ON P.ProductID = O.ProductID
 GROUP BY P.ProductID, P.ProductName
 ORDER BY Total_Revenue ASC;
 SELECT C.City ,
 COUNT(O.OrderID) AS Total_Orders
 FROM Customers C
 INNER JOIN Orders O 
 ON C. CustomerID = O.CustomerID
 GROUP BY C.City
 ORDER BY Total_Orders DESC;
 SELECT TOP 1
 P.ProductName,
 COUNT(O.OrderID) AS Purchase_Count
 FROM Products P
 INNER JOIN Orders O
 ON P.ProductID = O.ProductID
 GROUP BY P.ProductID,P.ProductName
 ORDER BY  Purchase_Count DESC;
 SELECT 
 SUM(O.Quantity * P.Price) /
 COUNT(DISTINCT O.OrderID)
 AS Average_Order_Value
 FROM Orders O 
 INNER JOIN Products P
 ON O. ProductID = P.ProductID;
 SELECT TOP 1
 C.CustomerName,
 SUM(O.Quantity * P.Price) AS
 Total_Spending
 FROM Customers C
 INNER JOIN Orders O 
 ON C.CustomerID = O.CustomerID
 INNER JOIN Products P
 ON O.ProductID = P.ProductID
 GROUP BY C.CustomerID,C.CustomerName
 ORDER BY Total_Spending DESC;
 SELECT C.CustomerID,
 C.CustomerName,
 C.City
 FROM Customers C
 LEFT JOIN Orders O
 ON C.CustomerID = O.CustomerID
 WHERE O.OrderID IS NULL;
 SELECT 
 YEAR(O.OrderDate) AS Sales_Year,
 MONTH(O.OrderDate) AS Sales_Month,
 SUM(O.Quantity * Price) AS
 Monthly_Revenue
 FROM Orders O
 INNER JOIN Products P 
 ON O.ProductID = P.ProductID
 GROUP BY
 YEAR(O.OrderDate),
 MONTH(O.OrderDate)
 ORDER BY 
 Sales_Year,
 Sales_Month;
 SELECT 
 YEAR(OrderDate) AS Sales_Year,
 MONTH(OrderDate) AS Sales_Month,
 COUNT(OrderID) AS Total_Orders
 FROM Orders 
 GROUP BY
 YEAR(OrderDate),
 Month(OrderDate)
 ORDER BY 
 Sales_Year,
 Sales_Month;
 SELECT 
 P.Category,
 SUM(O.Quantity * Price) AS
 Total_Revenue 
 FROM Products P
 INNER JOIN Orders O
 ON P.ProductID = O.ProductID
 GROUP BY P. Category
 ORDER BY Total_Revenue DESC;
 WITH Customer_Spending AS
 (SELECT
 C.CustomerName,
 SUM(O.Quantity * P.Price) AS
 Total_Spending
 FROM Customers C
 INNER JOIN Orders O
 ON C.CustomerID = O.CustomerID
 INNER JOIN Products P
 ON O.ProductID = P.ProductID
 GROUP BY C.CustomerID,
 C.CustomerName
 )
 SELECT 
 CustomerName,SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE ='BASE TABLE';
SELECT * FROM Customers;
SELECT * FROM Products;
SELECT * FROM Orders;
INSERT INTO Customers
(CustomerID, CustomerName, City, Email)
VALUES
(1, 'Ravi', 'Chennai', 'ravi@gmail.com'),
(2, 'Priya', 'Bangalore', 'priya@gmail.com'),
(3, 'Kiran', 'Hyderabad', 'kiran@gmail.com'),
(4, 'Anu', 'Puttur', 'anu@gmail.com'),
(5, 'Rahul', 'Chennai', 'rahul@gmail.com');
INSERT INTO Products
(ProductID, ProductName, Category, Price)
VALUES
(101, 'Laptop', 'Electronics', 55000),
(102, 'Mobile', 'Electronics', 20000),
(103, 'Headphones', 'Accessories', 1500),
(104, 'Keyboard', 'Accessories', 1000),
(105, 'Tablet', 'Electronics', 25000);
INSERT INTO Orders
(OrderID, CustomerID, OrderDate, Quantity, ProductID)
VALUES
(1001, 1, '2026-01-05', 1, 101),
(1002, 2, '2026-01-06', 2, 103),
(1003, 3, '2026-01-07', 1, 102),
(1004, 1, '2026-01-08', 1, 104),
(1005, 4, '2026-01-09', 2, 105),
(1006, 5, '2026-01-10', 1, 103);
 Total_Spending,
 RANK() OVER(Order BY
 Total_Spending DESC) AS Custome_Rank
 FROM Customer_Spending;
 SELECT C.CustomerName,
 COUNT(O.OrderID) AS Total_Orders
 FROM Customers C
 LEFT JOIN Orders O
 ON C.CustomerID = O.CustomerID
 GROUP BY
 C.CustomerID,
 C.CustomerName
 ORDER BY Total_Orders desc;
 SELECT 
 COUNT(DISTINCT O.OrderID) AS
 Total_Orders,
 SUM(O.Quantity) AS
 Total_Quantity_Sold,
 SUM(O.Quantity* P.Price) AS
 Total_Revenue 
 FROM Orders O
 INNER JOIN Products P
 ON O.ProductID = P.ProductID;






