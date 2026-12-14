
-- Data Digger Project
-- E-Commerce Store Database

CREATE DATABASE DataDigger;
USE DataDigger;


-- 1. CUSTOMERS TABLE

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(50),
    Email VARCHAR(100),
    Address VARCHAR(100)
);

-- Insert customers
INSERT INTO Customers VALUES
(1, 'Alice', 'alice@gmail.com', 'Ahmedabad'),
(2, 'Rahul', 'rahul@gmail.com', 'Surat'),
(3, 'Priya', 'priya@gmail.com', 'Mumbai'),
(4, 'Amit', 'amit@gmail.com', 'Delhi'),
(5, 'Neha', 'neha@gmail.com', 'Jaipur');

-- Show all customers
SELECT * FROM Customers;

-- Update address
UPDATE Customers
SET Address = 'Rajkot'
WHERE CustomerID = 2;

-- Find Alice
SELECT * FROM Customers
WHERE Name = 'Alice';

-- Delete a customer
DELETE FROM Customers
WHERE CustomerID = 5;


-- 2. ORDERS TABLE

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- Insert orders
INSERT INTO Orders VALUES
(101, 1, CURDATE(), 50000),
(102, 2, CURDATE() - INTERVAL 5 DAY, 30000),
(103, 3, CURDATE() - INTERVAL 10 DAY, 3000),
(104, 1, CURDATE() - INTERVAL 15 DAY, 1000),
(105, 4, CURDATE() - INTERVAL 40 DAY, 4000);

-- Show all orders
SELECT * FROM Orders;

-- Find orders of customer 1
SELECT * FROM Orders
WHERE CustomerID = 1;

-- Update order amount
UPDATE Orders
SET TotalAmount = 55000
WHERE OrderID = 101;

-- Delete order details before deleting order 105
-- (This will be executed after creating OrderDetails)


-- Find orders from last 30 days
SELECT * FROM Orders
WHERE OrderDate >= CURDATE() - INTERVAL 30 DAY;

-- Highest, lowest and average order amount
SELECT
MAX(TotalAmount) AS Highest,
MIN(TotalAmount) AS Lowest,
AVG(TotalAmount) AS Average
FROM Orders;


-- 3. PRODUCTS TABLE

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    Price DECIMAL(10,2),
    Stock INT
);

-- Insert products
INSERT INTO Products VALUES
(1, 'Laptop', 50000, 10),
(2, 'Mobile', 15000, 20),
(3, 'Keyboard', 1000, 15),
(4, 'Mouse', 500, 0),
(5, 'Headphones', 2000, 8);

-- Show all products
SELECT * FROM Products;

-- Products in descending price order
SELECT * FROM Products
ORDER BY Price DESC;

-- Update product price
UPDATE Products
SET Price = 18000
WHERE ProductID = 2;

-- Products between 500 and 2000
SELECT * FROM Products
WHERE Price BETWEEN 500 AND 2000;

-- Highest and lowest product price
SELECT MAX(Price) AS Highest,
MIN(Price) AS Lowest
FROM Products;


-- 4. ORDERDETAILS TABLE

CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    SubTotal DECIMAL(10,2),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

-- Insert order details
INSERT INTO OrderDetails VALUES
(1, 101, 1, 1, 50000),
(2, 102, 2, 2, 30000),
(3, 103, 3, 3, 3000),
(4, 104, 4, 2, 1000),
(5, 105, 5, 2, 4000);

-- Show all order details
SELECT * FROM OrderDetails;

-- Find details of order 101
SELECT * FROM OrderDetails
WHERE OrderID = 101;

-- Calculate total revenue
SELECT SUM(SubTotal) AS TotalRevenue
FROM OrderDetails;

-- Top 3 most ordered products
SELECT ProductID, SUM(Quantity) AS TotalQuantity
FROM OrderDetails
GROUP BY ProductID
ORDER BY TotalQuantity DESC
LIMIT 3;

-- Count product sales
SELECT ProductID, COUNT(*) AS TotalSales
FROM OrderDetails
WHERE ProductID = 1
GROUP BY ProductID;


-- DELETE QUERIES

-- Delete details of order 105 first
DELETE FROM OrderDetails
WHERE OrderID = 105;

-- Delete order 105
DELETE FROM Orders
WHERE OrderID = 105;

-- Delete out of stock product
DELETE FROM OrderDetails
WHERE ProductID = 4;

DELETE FROM Products
WHERE Stock = 0;

-- Delete a customer
DELETE FROM Customers
WHERE CustomerID = 5;


-- FINAL OUTPUT

SELECT * FROM Customers;
SELECT * FROM Orders;
SELECT * FROM Products;
SELECT * FROM OrderDetails;