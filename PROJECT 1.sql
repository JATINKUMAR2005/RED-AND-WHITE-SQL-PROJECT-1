-- Simple SQL Project: Data Digger
-- This project is for beginners to practice SQL CRUD and basic queries
-- It includes four tables: Customers, Orders, Products, and OrderDetails

-- Step 1: Create Database
CREATE DATABASE DataDigger;
USE DataDigger;

-- Step 2: Create Tables

-- Customers Table
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Address VARCHAR(200)
);

-- Orders Table
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- Products Table
CREATE TABLE Products (
    ProductID INT PRIMARY KEY AUTO_INCREMENT,
    ProductName VARCHAR(100),
    Price DECIMAL(10,2),
    Stock INT
);

-- OrderDetails Table
CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY AUTO_INCREMENT,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    SubTotal DECIMAL(10,2),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

-- Step 3: Insert Sample Data

-- Customers
INSERT INTO Customers (Name, Email, Address) VALUES
('Alice', 'alice@gmail.com', 'Mumbai'),
('Bob', 'bob@gmail.com', 'Delhi'),
('Charlie', 'charlie@gmail.com', 'Pune'),
('David', 'david@gmail.com', 'Chennai'),
('Eve', 'eve@gmail.com', 'Kolkata');

-- Products
INSERT INTO Products (ProductName, Price, Stock) VALUES
('Mouse', 500, 20),
('Keyboard', 1200, 15),
('Monitor', 8000, 10),
('Headphones', 1500, 25),
('USB Cable', 200, 50);

-- Orders
INSERT INTO Orders (CustomerID, OrderDate, TotalAmount) VALUES
(1, '2020-03-01', 0),
(2, '2020-03-05', 0),
(3, '2020-03-10', 0),
(4, '2020-03-15', 0),
(5, '2020-03-20', 0);

-- OrderDetails
INSERT INTO OrderDetails (OrderID, ProductID, Quantity, SubTotal) VALUES
(1, 1, 2, 1000),
(2, 2, 1, 1200),
(3, 3, 1, 8000),
(4, 4, 2, 3000),
(5, 5, 5, 1000);

-- Step 4: Queries to Perform

-- Customers Table Queries
SELECT * FROM Customers; -- Retrieve all customers
UPDATE Customers SET Address = 'New Delhi' WHERE Name = 'Bob'; -- Update address
DELETE FROM Customers WHERE CustomerID = 5; -- Delete customer Eve
SELECT * FROM Customers WHERE Name = 'Alice'; -- Show customers named Alice

-- Orders Table Queries
SELECT * FROM Orders; -- Retrieve all orders
SELECT * FROM Orders WHERE CustomerID = 1; -- Orders by Alice
UPDATE Orders SET TotalAmount = 2500 WHERE OrderID = 2; -- Update order amount
DELETE FROM Orders WHERE OrderID = 3; -- Delete an order
SELECT * FROM Orders WHERE OrderDate >= DATE_SUB(CURDATE(), INTERVAL 30 DAY); -- Orders in last 30 days
SELECT MAX(TotalAmount), MIN(TotalAmount), AVG(TotalAmount) FROM Orders; -- Aggregate values

-- Products Table Queries
SELECT * FROM Products ORDER BY Price DESC; -- Products by price
UPDATE Products SET Price = 1800 WHERE ProductName = 'Headphones'; -- Update price
DELETE FROM Products WHERE Stock = 0; -- Delete out of stock
SELECT * FROM Products WHERE Price BETWEEN 500 AND 2000; -- Price between 500-2000
SELECT MAX(Price), MIN(Price) FROM Products; -- Most & least expensive

-- OrderDetails Table Queries
SELECT * FROM OrderDetails; -- All order details
SELECT * FROM OrderDetails WHERE OrderID = 1; -- Order details for specific order
SELECT SUM(SubTotal) AS TotalRevenue FROM OrderDetails; -- Total revenue
SELECT ProductID, SUM(Quantity) AS TotalSold FROM OrderDetails GROUP BY ProductID ORDER BY TotalSold DESC LIMIT 3; -- Top 3 products
SELECT COUNT(*) AS TimesSold FROM OrderDetails WHERE ProductID = 1; -- How many times product 1 sold
