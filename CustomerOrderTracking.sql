

CREATE DATABASE OnlineRetailAssignmentDB;
GO

USE OnlineRetailAssignmentDB;
GO


CREATE TABLE Customers
(
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    City VARCHAR(50) NOT NULL
);
GO

INSERT INTO Customers VALUES
(1, 'Arjun', 'Salem'),
(2, 'Priya', 'Erode'),
(3, 'Karthik', 'Salem'),
(4, 'Divya', 'Rasipuram');
GO

-- Create Orders Table

CREATE TABLE Orders
(
    OrderID INT PRIMARY KEY,
    CustomerID INT NOT NULL,
    OrderDate DATE NOT NULL,
    Amount DECIMAL(10,2) NOT NULL,

    FOREIGN KEY (CustomerID)
    REFERENCES Customers(CustomerID)
);
GO

-- Insert Order Records

INSERT INTO Orders VALUES
(101, 1, '2026-11-10', 2500.00),
(102, 1, '2026-11-15', 1200.00),
(103, 2, '2026-11-18', 4500.00),
(104, 4, '2026-12-01', 800.00);
GO

-- TASK 1: ACTIVE ORDERS (INNER JOIN)

SELECT
    O.OrderID,
    C.CustomerName,
    C.City,
    O.Amount
FROM Customers C
INNER JOIN Orders O
    ON C.CustomerID = O.CustomerID;
GO

SELECT
    C.CustomerID,
    C.CustomerName,
    C.City
FROM Customers C
LEFT JOIN Orders O
    ON C.CustomerID = O.CustomerID
WHERE O.CustomerID IS NULL;
GO

SELECT
    C.CustomerName,
    COUNT(O.OrderID) AS TotalOrders,
    COALESCE(SUM(O.Amount), 0) AS TotalAmountSpent
FROM Customers C
LEFT JOIN Orders O
    ON C.CustomerID = O.CustomerID
GROUP BY
    C.CustomerID,
    C.CustomerName;
GO
