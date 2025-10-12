# SQL
# 🧩 **30+ SQL Practice Queries – Sales & Inventory Management System**

## 🧱 **1️⃣ Setup**

```sql
CREATE DATABASE SalesDB;
USE SalesDB;

-- Customers Table
CREATE TABLE IF NOT EXISTS Customers (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    City VARCHAR(50),
    Phone VARCHAR(15),
    CreatedDate DATE DEFAULT (CURDATE())
);

-- Orders Table
CREATE TABLE IF NOT EXISTS Orders (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT,
    OrderDate DATE DEFAULT (CURDATE()),
    TotalAmount DECIMAL(10,2),
    Status VARCHAR(20) DEFAULT 'Pending',
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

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
```

---

## 🧩 **2️⃣ CRUD Operations**

### ➕ **CREATE**

1. Add a new customer


```java
INSERT INTO Customers (CustomerName, Email, City, Phone)
VALUES ('Ravi Kumar', 'ravi@gmail.com', 'Chennai', '9090909090');
```

2. Add an order for Ravi Kumar


```java
INSERT INTO Orders (CustomerID, OrderDate, TotalAmount, Status)
VALUES (5, CURDATE(), 13500, 'Pending');
```

---

### 🔍 **READ**

3. Display all customers


```java
SELECT * FROM Customers;
```

4. Show all pending orders


```java
SELECT * FROM Orders WHERE Status='Pending';
```

5. Show total amount spent by each customer


```java
SELECT CustomerID, SUM(TotalAmount) AS TotalSpent
FROM Orders
GROUP BY CustomerID;
```

---

### ✏️ **UPDATE**

6. Update email of a customer


```java
UPDATE Customers SET Email='amit.sharma@gmail.com' WHERE CustomerID=1;
```

7. Mark all pending orders as ‘Completed’


```java
UPDATE Orders SET Status='Completed' WHERE Status='Pending';
```

---

### ❌ **DELETE**

8. Delete cancelled orders


```java
DELETE FROM Orders WHERE Status='Cancelled';
```

9. Delete customers who have no orders


```java
DELETE FROM Customers
WHERE CustomerID NOT IN (SELECT DISTINCT CustomerID FROM Orders);
```

---

## 🧩 **3️⃣ JOIN Queries**

10. Get all customers with their orders


```java
SELECT C.CustomerName, O.OrderID, O.TotalAmount, O.Status
FROM Customers C
JOIN Orders O ON C.CustomerID = O.CustomerID;
```

11. Show customers who haven’t placed any order


```java
SELECT C.CustomerName
FROM Customers C
LEFT JOIN Orders O ON C.CustomerID = O.CustomerID
WHERE O.CustomerID IS NULL;
```

12. Total amount per customer (with name)


```java
SELECT C.CustomerName, SUM(O.TotalAmount) AS Total
FROM Customers C
JOIN Orders O ON C.CustomerID = O.CustomerID
GROUP BY C.CustomerName;
```

---

## 🧩 **4️⃣ Aggregate & Grouping**

13. Find highest, lowest, and average order value


```java
SELECT MAX(TotalAmount) AS Highest, MIN(TotalAmount) AS Lowest, AVG(TotalAmount) AS Average
FROM Orders;
```

14. Count orders by status


```java
SELECT Status, COUNT(*) AS TotalOrders
FROM Orders
GROUP BY Status;
```

15. Customers having more than one order


```java
SELECT CustomerID, COUNT(OrderID) AS OrderCount
FROM Orders
GROUP BY CustomerID
HAVING COUNT(OrderID) > 1;
```

---

## 🧩 **5️⃣ Filtering & Sorting**

16. Orders above ₹15,000


```java
SELECT * FROM Orders WHERE TotalAmount > 15000;
```

17. Top 3 highest orders


```java
SELECT * FROM Orders ORDER BY TotalAmount DESC LIMIT 3;
```

18. Customers from ‘Delhi’ or ‘Pune’


```java
SELECT * FROM Customers WHERE City IN ('Delhi','Pune');
```

---

## 🧩 **6️⃣ Subqueries**

19. Customers who placed orders greater than ₹20,000


```java
SELECT CustomerName
FROM Customers
WHERE CustomerID IN (SELECT CustomerID FROM Orders WHERE TotalAmount > 20000);
```

20. Orders above the average total amount


```java
SELECT * FROM Orders
WHERE TotalAmount > (SELECT AVG(TotalAmount) FROM Orders);
```

21. Second-highest order amount


```java
SELECT MAX(TotalAmount) 
FROM Orders
WHERE TotalAmount < (SELECT MAX(TotalAmount) FROM Orders);
```

---

## 🧩 **7️⃣ Transaction Practice**

22. Start a transaction for placing an order


```java
START TRANSACTION;

UPDATE Customers SET City='Bangalore' WHERE CustomerID=1;
INSERT INTO Orders (CustomerID, OrderDate, TotalAmount, Status)
VALUES (1, CURDATE(), 17500, 'Pending');

COMMIT;
```

23. Rollback example


```java
START TRANSACTION;
DELETE FROM Orders WHERE CustomerID=2;
ROLLBACK;
```

---

## 🧩 **8️⃣ Constraint & Validation**

24. Add a NOT NULL constraint


```java
ALTER TABLE Orders MODIFY Status VARCHAR(20) NOT NULL;
```

25. Add a CHECK constraint


```java
ALTER TABLE Orders
ADD CONSTRAINT chk_total CHECK (TotalAmount > 0);
```

---

## 🧩 **9️⃣ View, Index & Alias**

26. Create a view for completed orders


```java
CREATE VIEW CompletedOrders AS
SELECT * FROM Orders WHERE Status='Completed';
```

27. Create an index on Email


```java
CREATE INDEX idx_email ON Customers(Email);
```

28. Use alias to simplify output


```java
SELECT C.CustomerName AS Name, O.TotalAmount AS Amount
FROM Customers C JOIN Orders O ON C.CustomerID = O.CustomerID;
```

---

## 🧩 **🔟 Advanced Queries**

29. Get the most spending customer


```java
SELECT C.CustomerName, SUM(O.TotalAmount) AS TotalSpent
FROM Customers C
JOIN Orders O ON C.CustomerID = O.CustomerID
GROUP BY C.CustomerName
ORDER BY TotalSpent DESC
LIMIT 1;
```

30. Find customers with no orders in the last 30 days


```java
SELECT CustomerName
FROM Customers
WHERE CustomerID NOT IN (
    SELECT CustomerID FROM Orders
    WHERE OrderDate >= CURDATE() - INTERVAL 30 DAY
);
```

31. Duplicate order check


```java
SELECT TotalAmount, COUNT(*) AS Occurrence
FROM Orders
GROUP BY TotalAmount
HAVING COUNT(*) > 1;
```

---

✅ **These 30+ queries** will help you practice:

* CRUD operations

* JOINs & subqueries

* GROUP BY & HAVING

* Transactions

* Constraints

* Views & indexes

* Real business scenarios