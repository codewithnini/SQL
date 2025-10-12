
-- After opening workspace use below 2 statement as

-- 1)  Write a Query to Display show all databases below.
show databases;
-- 2)  Write a Query to use perticular database as below.
use SalesDB;

-- SalesDB Practice Script
CREATE DATABASE IF NOT EXISTS SalesDB;
USE SalesDB;


-- SalesDB Practice Script
CREATE DATABASE IF NOT EXISTS SalesDB;
USE salesdb;

-- lets see is there any table is there or not
show tables;

--  Create the Customers table
-- create table if there is no table .

-- Drop old tables (optional for re-run)
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Customers;

-- Customers Table
CREATE TABLE IF NOT EXISTS Customers (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    City VARCHAR(50),
    Phone VARCHAR(15),
    CreatedDate DATE DEFAULT (CURDATE())
);

--  Create the Orders table
-- create table if there is no table .

-- Orders Table
CREATE TABLE IF NOT EXISTS Orders (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT,
    OrderDate DATE DEFAULT (CURDATE()),
    TotalAmount DECIMAL(10,2),
    Status VARCHAR(20) DEFAULT 'Pending',
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- Insert Data
INSERT INTO Customers (CustomerName, Email, City, Phone) VALUES
('Amit Sharma', 'amit@gmail.com', 'Delhi', '9988776655'),
('Priya Das', 'priya@gmail.com', 'Kolkata', '9876543210'),
('Rahul Mehta', 'rahul@gmail.com', 'Mumbai', '9999999999'),
('Sneha Rao', 'sneha@gmail.com', 'Pune', '9123456789');

INSERT INTO Orders (CustomerID, OrderDate, TotalAmount, Status) VALUES
(1, '2025-09-20', 15000, 'Completed'),
(2, '2025-09-21', 22000, 'Pending'),
(3, '2025-09-22', 18000, 'Completed'),
(1, '2025-09-25', 12000, 'Pending'),
(4, '2025-09-30', 8000, 'Cancelled');

-- Practice Queries Section

-- 1. Select all customers
SELECT * FROM Customers;

-- 2. Join customers and orders
SELECT C.CustomerName, O.OrderID, O.TotalAmount, O.Status
FROM Customers C
JOIN Orders O ON C.CustomerID = O.CustomerID;

-- 3. Aggregate example
SELECT CustomerID, SUM(TotalAmount) AS TotalSpent
FROM Orders
GROUP BY CustomerID;

-- 4. Update example
UPDATE Orders SET Status='Completed' WHERE Status='Pending';

-- 5. Subquery example
SELECT CustomerName FROM Customers
WHERE CustomerID IN (SELECT CustomerID FROM Orders WHERE TotalAmount > 20000);

-- 6. Transaction Example
START TRANSACTION;
UPDATE Customers SET City='Bangalore' WHERE CustomerID=1;
INSERT INTO Orders (CustomerID, OrderDate, TotalAmount, Status)
VALUES (1, CURDATE(), 17500, 'Pending');
COMMIT;

-- 7. View Example
CREATE VIEW CompletedOrders AS
SELECT * FROM Orders WHERE Status='Completed';
