CREATE DATABASE Sales_Database;

USE Sales_Database;

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(30),
    City VARCHAR(30)
);

INSERT INTO Customers (CustomerID, CustomerName, City)
VALUES
(1, 'John Smith', 'New York'),
(2, 'Mary Johnson', 'Chicago'),
(3, 'Peter Adams', 'Los Angeles'),
(4, 'Nancy Miller', 'Houston'),
(5, 'Robert White', 'Miami');



CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    Amount INT
);

INSERT INTO Orders (OrderID, CustomerID, OrderDate, Amount)
VALUES
(101, 1, '2024-10-01', 250),
(102, 2, '2024-10-05', 300),
(103, 1, '2024-10-07', 150),
(104, 3, '2024-10-10', 450),
(105, 6, '2024-10-12', 400);



CREATE TABLE Payments (
    PaymentID VARCHAR(10) PRIMARY KEY,
    CustomerID INT,
    PaymentDate DATE,
    Amount INT
);


INSERT INTO Payments (PaymentID, CustomerID, PaymentDate, Amount)
VALUES
('P001', 1, '2024-10-02', 250),
('P002', 2, '2024-10-06', 300),
('P003', 3, '2024-10-11', 450),
('P004', 4, '2024-10-15', 200);


CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(50),
    ManagerID INT
);

INSERT INTO Employees (EmployeeID, EmployeeName, ManagerID)
VALUES
(1, 'Alex Green', NULL),
(2, 'Brian Lee', 1),
(3, 'Carol Ray', 1),
(4, 'David Kim', 2),
(5, 'Eva Smith', 2);



# Question 1. Retrieve all customers who have placed at least one order.
SELECT 
      C.CustomerID,
      C.CustomerName, 
      C.City,
      COUNT(O.OrderID) AS Total_Ord,
      SUM(O.Amount) AS Total_Amount
      FROM Customers C 
INNER JOIN Orders O ON
C.CustomerID = O.CustomerID 
GROUP BY C.CustomerID
;


# Question 2. Retrieve all customers and their orders, including customers who have not placed any orders. 
SELECT 
      C.CustomerID,
      C.CustomerName, 
      C.City,
      COUNT(O.OrderID) AS Total_Ord,
      SUM(O.Amount) AS Total_Amount
      FROM Customers C 
LEFT JOIN Orders O ON
C.CustomerID = O.CustomerID 
GROUP BY C.CustomerID
;

# Question 3. Retrieve all orders and their corresponding customers, including orders placed by unknown customers.
SELECT 
      C.CustomerID,
      C.CustomerName, 
      C.City,
      COUNT(O.OrderID) AS Total_Ord,
      SUM(O.Amount) AS Total_Amount
      FROM Customers C 
RIGHT JOIN Orders O ON
C.CustomerID = O.CustomerID 
GROUP BY C.CustomerID
;


# Question 4. Display all customers and orders, whether matched or not.
SELECT 
      C.CustomerID,
      C.CustomerName, 
      C.City,
      COUNT(O.OrderID) AS Total_Ord,
      SUM(O.Amount) AS Total_Amount
      FROM Customers C 
LEFT JOIN Orders O ON
C.CustomerID = O.CustomerID 
GROUP BY C.CustomerID

UNION

SELECT 
      C.CustomerID,
      C.CustomerName, 
      C.City,
      COUNT(O.OrderID) AS Total_Ord,
      SUM(O.Amount) AS Total_Amount
      FROM Customers C 
RIGHT JOIN Orders O ON
C.CustomerID = O.CustomerID 
GROUP BY C.CustomerID
;



# Question 5. Find customers who have not placed any orders.
SELECT C.CustomerID, 
       C.CustomerName,
       O.OrderID,
       C.City
       FROM Customers C 
LEFT JOIN Orders O ON
C.CustomerID = O.CustomerID
WHERE OrderID IS NULL;



#Question 6. Retrieve customers who made payments but did not place any orders.
SELECT 
      C.CustomerID,
      C.CustomerName,
      P.PaymentID,
      O.OrderID
FROM Customers C 
INNER JOIN Payments P ON
P.CustomerID = C.CustomerID
LEFT JOIN Orders O ON 
O.CustomerID = C.CustomerID 
WHERE O.OrderID IS NULL
;

 
 
 # Question 7. Generate a list of all possible combinations between Customers and Orders.
 
SELECT * FROM Customers C 
INNER JOIN Orders O ON 
C.customerID = O.CustomerID
;


#Question 8. Show all customers along with order and payment amounts in one table.
SELECT 
       C.CustomerID,
       C.CustomerName,
       O.OrderID,
       O.Amount AS OrderAmount,
       P.PaymentID,
       P.Amount AS PaymentAmount
FROM Customers C
LEFT JOIN Orders O
ON C.CustomerID = O.CustomerID
LEFT JOIN Payments P
ON C.CustomerID = P.CustomerID;




# Question 9. Retrieve all customers who have both placed orders and made payments.
SELECT 
      C.CustomerID,
      C.CustomerName,
      Count(O.OrderID) AS Total_Order,
      SUM(O.Amount) AS Total_OrderAmount,
      COUNT(P.PaymentID) AS No_of_payment,
      SUM(P.Amount) AS Total_PaymentAmount
FROM Customers C 
INNER JOIN Payments P ON
P.CustomerID = C.CustomerID
INNER JOIN Orders O ON 
O.CustomerID = C.CustomerID 
GROUP BY C.CustomerID
;