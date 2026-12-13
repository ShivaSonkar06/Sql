CREATE DATABASE DataDigger;

USE DataDigger;

SHOW DATABASES;

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(150) NOT NULL UNIQUE,
    Address VARCHAR(255)
);


CREATE TABLE Orders (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT NOT NULL,
    OrderDate DATE NOT NULL,
    TotalAmount DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);


CREATE TABLE Products (
    ProductID INT PRIMARY KEY AUTO_INCREMENT,
    ProductName VARCHAR(100) NOT NULL,
    Price DECIMAL(10, 2) NOT NULL,
    Stock INT NOT NULL
);


CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY AUTO_INCREMENT,
    OrderID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NOT NULL,
    SubTotal DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

INSERT INTO Customers (CustomerID, Name, Email, Address) VALUES
(1, 'Alice', 'alice@example.com', 'Delhi'),
(2, 'Rahul', 'rahul@example.com', 'Mumbai'),
(3, 'Priya', 'priya@example.com', 'Pune'),
(4, 'Amit', 'amit@example.com', 'Jaipur'),
(5, 'Neha', 'neha@example.com', 'Lucknow'),
(6, 'Rohan', 'rohan@example.com', 'Bhopal');

INSERT INTO Products (ProductID, ProductName, Price, Stock) VALUES
(1, 'Headphones', 1500.00, 20),
(2, 'Mouse', 500.00, 35),
(3, 'Keyboard', 1200.00, 15),
(4, 'Monitor', 8000.00, 10),
(5, 'USB Cable', 300.00, 50),
(6, 'Old Speaker', 900.00, 0);


INSERT INTO Orders (OrderID, CustomerID, OrderDate, TotalAmount) VALUES
(1, 1, CURDATE() - INTERVAL 5 DAY, 1500.00),
(2, 2, CURDATE() - INTERVAL 10 DAY, 1000.00),
(3, 3, CURDATE() - INTERVAL 20 DAY, 1200.00),
(4, 1, CURDATE() - INTERVAL 35 DAY, 8000.00),
(5, 4, CURDATE() - INTERVAL 2 DAY, 0.00);

INSERT INTO OrderDetails
    (OrderDetailID, OrderID, ProductID, Quantity, SubTotal)
VALUES
(1, 1, 1, 1, 1500.00),
(2, 2, 2, 1, 500.00),
(3, 2, 2, 1, 500.00),
(4, 3, 3, 1, 1200.00),
(5, 4, 4, 1, 8000.00);


SELECT * FROM Customers;

UPDATE Customers
SET Address = 'New Delhi'
WHERE CustomerID = 1;

DELETE FROM Customers
WHERE CustomerID = 6;

SELECT * FROM Customers
WHERE Name = 'Alice';

SELECT * FROM Orders
WHERE CustomerID = 1;

UPDATE Orders
SET TotalAmount = 1600.00
WHERE OrderID = 1;

UPDATE OrderDetails
SET SubTotal = 1600.00
WHERE OrderDetailID = 1;

DELETE FROM Orders
WHERE OrderID = 5;

SELECT * FROM Orders
WHERE OrderDate >= CURDATE() - INTERVAL 30 DAY
  AND OrderDate <= CURDATE();
  
  SELECT
    MAX(TotalAmount) AS HighestAmount,
    MIN(TotalAmount) AS LowestAmount,
    AVG(TotalAmount) AS AverageAmount
FROM Orders;


SELECT * FROM Products
ORDER BY Price DESC;

UPDATE Products
SET Price = 600.00
WHERE ProductID = 2;


DELETE FROM Products
WHERE ProductID = 6 AND Stock = 0;

SELECT * FROM Products
WHERE Price BETWEEN 500 AND 2000;

SELECT
    MAX(Price) AS HighestPrice,
    MIN(Price) AS LowestPrice
FROM Products;

SELECT * FROM Products
WHERE Price = (SELECT MAX(Price) FROM Products)
   OR Price = (SELECT MIN(Price) FROM Products);
   
SELECT * FROM OrderDetails
WHERE OrderID = 2;

SELECT SUM(SubTotal) AS TotalRevenue
FROM OrderDetails;

SELECT
    p.ProductID,
    p.ProductName,
    SUM(od.Quantity) AS TotalQuantityOrdered
FROM OrderDetails od
JOIN Products p ON od.ProductID = p.ProductID
GROUP BY p.ProductID, p.ProductName
ORDER BY TotalQuantityOrdered DESC, p.ProductID
LIMIT 3;

SELECT COUNT(*) AS TimesOrdered
FROM OrderDetails
WHERE ProductID = 2;

SELECT COALESCE(SUM(Quantity), 0) AS TotalUnitsSold
FROM OrderDetails
WHERE ProductID = 2;

