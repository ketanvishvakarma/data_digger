CREATE DATABASE IF NOT EXISTS Data_Digger;
USE Data_Digger;



CREATE TABLE if not EXISTS Customers(
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(30) NOT NULL,
    Email VARCHAR(30) NOT NULL,
    Address VARCHAR(50) NOT NULL);


INSERT INTO Customers (CustomerID, Name, Email, Address)
VALUES
(1, 'Rahul Sharma', 'rahul@gmail.com', '12 MG Road, Ahmedabad'),
(2, 'Priya Patel', 'priya@gmail.com', '45 Ring Road, Mumbai'),
(3, 'Amit Verma', 'amit@gmail.com', '78 FC Road, Pune'),
(4, 'Neha Singh', 'neha@gmail.com', '23 MI Road, Jaipur'),
(5, 'Riya Shah', 'riya@gmail.com', '90 CG Road, Surat'),
(6, 'Karan Mehta', 'karan@gmail.com', '11 Civil Lines, Delhi'),
(7, 'Arjun Desai', 'arjun@gmail.com', '56 Alkapuri, Vadodara'),
(8, 'Sneha Joshi', 'sneha@gmail.com', '34 Kalawad Road, Rajkot'),
(9, 'Vivek Kumar', 'vivek@gmail.com', '67 College Road, Nashik'),
(10, 'Pooja Solanki', 'pooja@gmail.com', '89 Vijay Nagar, Indore');

SELECT * FROM Customers;

UPDATE Customers SET Address ='99 New Street, Surat' WHERE CustomerID=5;

SELECT * FROM Customers WHERE Name='Alice';

DELETE FROM customers WHERE CustomerID=10;




CREATE TABLE IF NOT EXISTS Orders(
    OrderID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerID INT ,
    OrderDate DATE NOT NULL,
    TotalAmount INT NOT NULL,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID));


INSERT INTO Orders(OrderID, CustomerID, OrderDate, TotalAmount)
VALUES
(101, 1, '2026-11-01', 9600),
(102, 2, '2026-11-05', 6200),
(103, 3, '2026-11-07', 3200),
(104, 4, '2026-11-12', 950),
(105, 5, '2026-11-18', 4700),
(106, 6, '2026-11-21', 5400),
(107, 7, '2026-11-23', 2750),
(108, 8, '2026-11-25', 6800);

SELECT * FROM Orders;

SELECT * FROM Orders WHERE CustomerID=1;

UPDATE Orders SET TotalAmount=9800 WHERE OrderID=101;

DELETE FROM Orders WHERE OrderID=109;

SELECT * FROM Orders WHERE OrderDate BETWEEN '2026-11-01' AND '2026-11-30';

SELECT MAX(TotalAmount) AS HighestAmount FROM Orders;
SELECT MIN(TotalAmount) AS LowestAmount FROM Orders;
SELECT AVG(TotalAmount) AS AverageAmount FROM Orders;




CREATE TABLE IF NOT EXISTS Products(
    ProductID INT AUTO_INCREMENT PRIMARY KEY,
    ProductName VARCHAR(30) NOT NULL,
    Price DECIMAL(10,2) NOT NULL,
    Stock INT NOT NULL);


INSERT INTO Products (ProductName, Price, Stock)
VALUES
('Pen', 20.00, 15),
('Book', 180.00, 25),
('Bag', 1200.00, 35),
('Bottle', 450.00, 40),
('Laptop', 55000.00, 5),
('Mouse', 500.00, 30),
('Keyboard', 950.00, 20),
('Headphones', 1800.00, 10);

SELECT * FROM Products;

SELECT * FROM Products ORDER BY Price DESC;

UPDATE Products SET Price=2000.00 WHERE ProductName='Bag';

DELETE FROM Products WHERE Stock=0;

SELECT * FROM Products WHERE Price BETWEEN 500 AND 2000;

SELECT MAX(Price) AS MaximumPrice FROM Products;
SELECT MIN(Price) AS MinimumPrice FROM Products;


CREATE TABLE IF NOT EXISTS OrderDetails(
    OrderDetailID INT AUTO_INCREMENT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT NOT NULL,
    SubTotal DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID));

INSERT INTO OrderDetails (OrderID, ProductID, Quantity, SubTotal)
VALUES
(101, 1, 2, 1100.00),
(102, 2, 1, 250.00),
(103, 3, 1, 1500.00),
(104, 4, 3, 2400.00),
(105, 5, 1, 12000.00),
(106, 6, 2, 400.00),
(107, 7, 1, 45000.00),
(108, 8, 2, 1300.00); 

SELECT * FROM OrderDetails;

SELECT * FROM OrderDetails WHERE OrderID=105;

SELECT OrderID, SUM(SubTotal) AS TotalRevenue FROM OrderDetails GROUP BY OrderID;

SELECT ProductID, SUM(Quantity) AS TotalSold FROM OrderDetails
GROUP BY ProductID ORDER BY TotalSold DESC LIMIT 3;

SELECT ProductID, COUNT(*) AS TimesSold FROM OrderDetails GROUP BY ProductID;
 