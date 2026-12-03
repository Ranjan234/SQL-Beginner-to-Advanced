
-- JOINS 

SELECT *
FROM customers;

SELECT *
FROM Orders;

SELECT *
FROM Employees;

SELECT *
FROM Products;

SELECT *
FROM OrdersArchive;

-- Retrieve all  data from cusomters and orders in two disfferent results.
SELECT *
FROM Orders o
   JOIN Customers c
   ON  o.CustomerID = c.CustomerID;

-- INNER JOIN 
SELECT *
FROM Customers c
   INNER JOIN Orders o
   ON  c.CustomerID =  o.CustomerID;

-- Get all the customers along with their orders,
-- but only for customers who have placed an order.
SELECT c.CustomerID,
   c.FirstName,
   o.OrderID,
   o.Sales
FROM Customers c
   INNER JOIN Orders o
   ON  c.CustomerID =  o.CustomerID;

-- Get all customers along with their orders,
-- including those without orders.
SELECT c.CustomerID,
   c.FirstName,
   o.OrderID,
   o.Sales
FROM Customers c
   LEFT JOIN Orders o
   ON  c.CustomerID =  o.CustomerID;

-- 
SELECT c.CustomerID,
   c.FirstName,
   o.OrderID,
   o.Sales
FROM Customers c
   RIGHT JOIN Orders o
   ON  c.CustomerID =  o.CustomerID;
--
-- LEFT ANTI JOIN
-- Get all customers who haven't placed any orders.
SELECT *
FROM Customers c
   LEFT JOIN Orders o
   ON  c.CustomerID =  o.CustomerID
WHERE o.CustomerID IS NULL;

-- RIGHT ANTI JOIN 
--  Get all orders without matching customers.
SELECT *
FROM Customers c
   LEFT JOIN Orders o
   ON  c.CustomerID =  o.CustomerID
WHERE c.CustomerID IS NULL;

--    FULL JOIN
SELECT *
FROM Customers c
   FULL JOIN Orders o
   ON  c.CustomerID =  o.CustomerID
WHERE c.CustomerID IS NULL OR o.CustomerID IS NULL;

-- Generate all posible cobinations of customers and orders.
-- 
SELECT c.CustomerID,
   c.FirstName,
   o.OrderID,
   o.Sales
FROM Customers c
   CROSS JOIN Orders o;
-- ON c.CustomerID =  o.CustomerID;  

-- JOING Multiple table
-- USing sales db, retrieve a list of all orders, along with the ralated 
-- customer, product, and employee details.
-- fro each order, display;
-- Orderid ,Custoemrs name, product name, sales amount, product price, salesperson name

SELECT o.OrderID,
   c.FirstName AS CUstomer_firstname,
   c.LastName AS Customer_lastname,
   p.Product AS Prodcut_name,
   o.Sales, p.Price, e.FirstName AS Empfirstname, 
   e.LastName AS Emplastname
FROM Customers c
   LEFT JOIN Orders o ON  c.CustomerID =  o.CustomerID
   LEFT JOIN Products p ON p.ProductID = o.ProductID
   LEFT JOIN Employees e ON e.EmployeeID= o.SalesPersonID;     

--- Small practice
   CREATE TABLE A(id INT);
   INSERT INTO A (id)
   VALUES(1),
        (1),
        (2),
        (3),
        (4),
        (5),
        (6),
        (NULL);

  SELECT * FROM A;      
  
   CREATE TABLE B(id INT);
   INSERT INTO B (id)
   VALUES(1),
        (4),
        (6),
        (7),
        (NULL);

 SELECT * FROM B;       

 -- Self JOIN
 SELECT *
 FROM A JOIN B ON A.id = B.id;

 --- Self Join remove null values

 -- Right JOin
  SELECT *
 FROM A 
 RIGHT JOIN B ON A.id = B.id;

 -- Only maatching rows from the right table.
 -- If not match then add null

 -- LEFT JOIN
  SELECT *
 FROM A 
 LEFT JOIN B ON A.id = B.id;

 -- LEFT ANTI JOIn
  SELECT *
 FROM A 
 LEFT JOIN B ON A.id = B.id
 WHERE B.id IS NULL;

 -- Only non matching rowa and null values.

 -- RIGHT ANTI
  SELECT *
 FROM A 
 RIGHT JOIN B ON A.id = B.id
 WHERE A.id IS NULL;

 -- CROSS JOIN
  SELECT *
 FROM A 
 CROSS JOIN B  ;