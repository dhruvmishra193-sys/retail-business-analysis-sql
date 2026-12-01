-- Retail Database Analysis Queries
-- Database: retail_db
-- SQL dialect: MySQL
-- These queries use the Customers, Orders, and Employees tables.

USE retail_db;

-- Q1. Top 5 Highest-Value Orders
SELECT
    c.CustomerName,
    o.OrderID,
    o.OrderAmount
FROM Customers c
INNER JOIN Orders o
    ON c.CustomerID = o.CustomerID
ORDER BY o.OrderAmount DESC
LIMIT 5;


-- Q2. Names Starting With A, R, or S
SELECT *
FROM Customers
WHERE LEFT(CustomerName, 1) IN ('A', 'R', 'S');


-- Q3. Pending Orders Above ₹10,000
SELECT
    c.CustomerName,
    o.OrderID,
    o.OrderAmount,
    o.Status
FROM Customers c
INNER JOIN Orders o
    ON c.CustomerID = o.CustomerID
WHERE o.OrderAmount > 10000
  AND o.Status = 'Pending';


-- Q4. Customers Associated for More Than 365 Days
SELECT
    CustomerName,
    JoinDate,
    DATEDIFF(CURDATE(), JoinDate) AS Total_Days
FROM Customers
WHERE DATEDIFF(CURDATE(), JoinDate) > 365;


-- Q5. Revenue Report With 18% GST
SELECT
    OrderID,
    OrderAmount AS Current_Amount,
    ROUND(OrderAmount * 0.18, 2) AS GST,
    ROUND(OrderAmount * 1.18, 2) AS Total_Amount,
    DATE_ADD(OrderDate, INTERVAL 15 DAY) AS Expected_Collection_Date
FROM Orders;


-- Q6. 11th to 20th Highest Orders
SELECT
    c.CustomerName,
    o.OrderID,
    o.OrderAmount
FROM Customers c
INNER JOIN Orders o
    ON c.CustomerID = o.CustomerID
ORDER BY o.OrderAmount DESC
LIMIT 10 OFFSET 10;


-- Q7. Customers Who Never Placed an Order
SELECT
    c.CustomerID,
    c.CustomerName,
    c.JoinDate,
    DATEDIFF(CURDATE(), c.JoinDate) AS Days_Since_Registration
FROM Customers c
LEFT JOIN Orders o
    ON c.CustomerID = o.CustomerID
WHERE o.CustomerID IS NULL;


-- Q8. Employee and Manager Details
SELECT
    e.EmployeeName,
    m.EmployeeName AS ManagerName,
    e.Department
FROM Employees e
LEFT JOIN Employees m
    ON e.ManagerID = m.EmployeeID;


-- Q9. Orders Within 30 Days of Joining
SELECT
    c.CustomerName,
    c.JoinDate,
    o.FirstOrderDate AS OrderDate,
    DATEDIFF(o.FirstOrderDate, c.JoinDate)
        AS Days_Taken_To_Place_First_Order
FROM Customers c
INNER JOIN (
    SELECT
        CustomerID,
        MIN(OrderDate) AS FirstOrderDate
    FROM Orders
    GROUP BY CustomerID
) o
    ON c.CustomerID = o.CustomerID
WHERE DATEDIFF(o.FirstOrderDate, c.JoinDate)
BETWEEN 0 AND 30;


-- Q10. Customer Spending Category and Loyalty Status
SELECT
    c.CustomerName,
    COALESCE(SUM(o.OrderAmount), 0) AS Total_Purchase_Amount,
    CASE
        WHEN COALESCE(SUM(o.OrderAmount), 0) > 50000
            THEN 'Premium'
        WHEN COALESCE(SUM(o.OrderAmount), 0) >= 20000
            THEN 'Gold'
        ELSE 'Silver'
    END AS Spending_Category,
    CASE
        WHEN YEAR(c.JoinDate) < 2024
            THEN 'Loyal Customer'
        ELSE 'New Customer'
    END AS Loyalty_Status
FROM Customers c
LEFT JOIN Orders o
    ON c.CustomerID = o.CustomerID
GROUP BY
    c.CustomerID,
    c.CustomerName,
    c.JoinDate;


-- Q11. Orders Higher Than Average Order Amount
SELECT
    c.CustomerName,
    o.OrderID,
    o.OrderAmount
FROM Customers c
INNER JOIN Orders o
    ON c.CustomerID = o.CustomerID
WHERE o.OrderAmount > (
    SELECT AVG(OrderAmount)
    FROM Orders
)
ORDER BY o.OrderAmount DESC;


-- Q12. 2nd to 6th Highest Orders
SELECT
    c.CustomerName,
    o.OrderID,
    o.OrderAmount
FROM Customers c
INNER JOIN Orders o
    ON c.CustomerID = o.CustomerID
ORDER BY o.OrderAmount DESC
LIMIT 5 OFFSET 1;
