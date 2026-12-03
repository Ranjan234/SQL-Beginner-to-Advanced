-- Retrieve all customers data;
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

-- Retireve customers name, country, score;
SELECT
   FirstName, LastName,
   Country, Score
FROM Customers;

-- Retrieve customers with a score not equal to 0;
SELECT *
FROM Customers
WHERE Score <>0;

-- Retrieve custoemrs from Germany.
SELECT FirstName,
   LastName, Country
FROM Customers
WHERE Country = 'Germany';

-- Using Like operator
SELECT *
FROM Customers
WHERE Country like 'Germany';

-- USing ORDER BY
-- Retrieve all customers and sort the results by the country and then highest score first.
SELECT *
FROM Customers
ORDER BY
     Country ASC,
     Score DESC;

-- GROUP BY 
-- Find the total score for each country.
SELECT
   Country,
   SUM(Score) AS Total_score
FROM Customers
GROUP BY Country
ORDER BY Total_score DESC;

SELECT
   Country, FirstName,
   SUM(Score) AS Total_score
FROM Customers
GROUP BY Country, FirstName
ORDER BY Total_score DESC;

-- Find the totalscore and the total number of customers for each country.
SELECT
   Country,
   COUNT(CustomerID) AS Total_Customers,
   SUM(Score) AS Total_score
FROM Customers
GROUP BY Country;

-- HAVING 
-- Find the average score for each coutry considering only customers 
-- with a score not equal to 0;
SELECT
   Country,
   AVG(Score) AS Average_score
FROM Customers
WHERE  Score <> 0
GROUP BY country
HAVING  AVG(Score) > 430;

-- DISTINCT
-- Return unique list of all counrtries
SELECT
   DISTINCT Country
FROM Customers;

-- Retreive only 3 customers
SELECT TOP 3
   *
FROM Customers;

-- Retrieve the highest 3 customers based on score.
SELECT TOP 3
   *
FROM Customers
ORDER BY Score DESC;

-- Retrieve the lowest 2 customers based on score.
 -- EXecution Order
 -- 1. FROM
  -- 2. WHERE
  -- 3. GROUP BY 
  -- 4. HAVING
  -- 5. SELECT DISTINCT
  -- 6. ORDER BY 
  -- 