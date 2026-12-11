CREATE DATABASE CustomerOrderDB;
GO

USE CustomerOrderDB;
GO

CREATE TABLE OrderTrackingCustomers
(
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(50),
    City VARCHAR(50)
);

CREATE TABLE OrderTrackingOrders
(
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    Amount DECIMAL(10,2),
    FOREIGN KEY (CustomerID)
        REFERENCES OrderTrackingCustomers(CustomerID)
);

INSERT INTO OrderTrackingCustomers
    (CustomerID, CustomerName, City)
VALUES
    (1, 'Arjun', 'Salem'),
    (2, 'Priya', 'Erode'),
    (3, 'Karthik', 'Salem'),
    (4, 'Divya', 'Rasipuram');


INSERT INTO OrderTrackingOrders
(OrderID, CustomerID, OrderDate, Amount)
VALUES
    (101, 1, '2026-11-10', 2500.00),
    (102, 1, '2026-11-15', 1200.00),
    (103, 2, '2026-11-18', 4500.00),
    (104, 4, '2026-12-01', 800.00);

SELECT * FROM OrderTrackingCustomers;

SELECT * FROM OrderTrackingOrders;

SELECT
    o.OrderID,
    c.CustomerName,
    c.City,
    o.Amount
FROM OrderTrackingCustomers c

INNER JOIN OrderTrackingOrders o
    ON c.CustomerID = o.CustomerID;

SELECT
    c.CustomerID,
    c.CustomerName,
    c.City
FROM OrderTrackingCustomers c
LEFT JOIN OrderTrackingOrders o

    ON c.CustomerID = o.CustomerID
WHERE o.OrderID IS NULL;

SELECT
    c.CustomerName,
    COUNT(o.OrderID) AS TotalOrders,
    COALESCE(SUM(o.Amount), 0) AS TotalAmountSpent

FROM OrderTrackingCustomers c
LEFT JOIN OrderTrackingOrders o
    ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, c.CustomerName;

