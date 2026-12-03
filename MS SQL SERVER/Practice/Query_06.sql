
USE Data_Bara;
-- UNION AND UNION ALL 
-- SET OPERATORS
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

-- UNION
--IN this case order by using only once at the end.
-- Union remove duplicate.

   SELECT FirstName,
      LastName
   FROM customers

UNION

   SELECT FirstName, LastName
   FROM Employees;

-- Combine the data from employees and customers into one table. including duplicate.
   SELECT FirstName,
      LastName
   FROM Customers

UNION ALL

   SELECT FirstName,
      LastName
   FROM Employees;

-- Find the employees who are not the customers at the same time.

   SELECT FirstName,
      LastName
   FROM Customers

EXCEPT

   SELECT FirstName,
      LastName
   FROM Employees;


-- Find the customers who are also customers
   SELECT FirstName,
      LastName
   FROM Customers

INTERSECT

   SELECT FirstName,
      LastName
   FROM Employees;

   -- Orders are stores in separate tables (Orders and OrderaArchive).
   -- Combine all orders into one report without duplicates.
   SELECT 
   'Orders' As SourceTable,
       [OrderID]
      ,[ProductID]
      ,[CustomerID]
      ,[SalesPersonID]
      ,[OrderDate]
      ,[ShipDate]
      ,[OrderStatus]
      ,[ShipAddress]
      ,[BillAddress]
      ,[Quantity]
      ,[Sales]
      ,[CreationTime]
   FROM Orders
   UNION
   SELECT 
    'OrdersArchive' AS SourceTable,
    [OrderID]
      ,[ProductID]
      ,[CustomerID]
      ,[SalesPersonID]
      ,[OrderDate]
      ,[ShipDate]
      ,[OrderStatus]
      ,[ShipAddress]
      ,[BillAddress]
      ,[Quantity]
      ,[Sales]
      ,[CreationTime]
   FROM OrdersArchive
   ORDER BY OrderID;
   