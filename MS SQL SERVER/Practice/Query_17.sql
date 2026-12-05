USE Data_bara;

--- SUB QUERY -
--- A subquery in SQL is a query nested inside another query, used to filter, compare, or 
-- compute values dynamically—commonly placed in SELECT, WHERE, FROM, or HAVING clauses and executed before the outer query.


-- FInd the products that have a price higher than the average price of all products.
-- Main Query
SELECT *
FROM 
-- Subquuery
    (
   SELECT
      ProductID,
      Price,
      AVG(Price) OVER() AVg_price
   FROM Products) t
   WHERE Price > AVg_price;

-- Rank customers based their total amount of sales.
-- Mainquery

SELECT *,
    RANK() OVER(ORDER BY total_sales DESC) Customer_rank
FROm (
-- Subquery
SELECT
   CustomerID,
   SUM(Sales) total_sales
FROM Orders
GROUP BY CustomerID
) t

-- Show the productIDs, product names, prices, and the total number of orders.
SELECT ProductID,
      Product,
      Price,
      -- subquery
      (SELECT COUNT(*) FROM Orders) As total_orders
FROM  Products;

-- subquery
SELECT COUNT(*) FROM Orders


--- Show all customer details and find the total orders for each custoemr.
SELECT
  *
  FROM Customers c
  LEFT JOIN (
   SELECT 
   CustomerID,
   COUNT(*) totalorders
   FROM Orders 
   GROUP BY CustomerID) O  
  ON  c.CustomerID = o.CustomerID;

  -- Find the products that have a price higher than the average price of all products.

-- Main Query
  SELECT
     ProductID,
     Price
  FROM Products
  WHERE price > (
         SELECT 
            AVG(Price)
         FROM Products);

--  Show the details of orders made by customers in germany.
SELECT
    *
FROM Orders
WHERE CustomerID IN (
            SELECT CustomerID
            FROM Customers
            WHERE Country = 'Germany'
       );


-- Show the details of orders made by customers not in germany.

SELECT *
FROM Orders
WHERE CustomerID NOT IN (   
        SELECT CustomerID
        FROM Customers
        WHERE Country = 'Germany'
 );

 --- ANY, ALL ---===
 -- Find female employees whose salaries are greater that the salaries of any male employees.
-- Main Query
 SELECT EmployeeID,
       FirstName,
       Salary
FROM Employees
WHERE Gender='F' AND Salary > ANY
         (
      SELECT salary
      FROM Employees
      WHERE Gender= 'M'
);

-- Find female employees whose salaries are greater that the salaries of all male employees.
 SELECT EmployeeID,
       FirstName,
       Salary
FROM Employees
WHERE Gender='F' AND Salary > ALL
         (
      SELECT salary
      FROM Employees
      WHERE Gender= 'M'
);

-- Non - Corelated Subquery.
-- Show all customers details and find the total ordera for each customers.
--Main Query

SELECT *,
    (SELECT 
          COUNT(*)
     FROM Orders o
     WHERE o.CustomerID = c.CustomerID) total_sales
FROM Customers c;


-- EXiSTS
-- SHow all details of orders made by customers in Germany.
SELECT
  *
FROM Orders
WHERE EXISTS (

         SELECT  *
         FROm Customers
         WHERE Country = 'Germany'
);