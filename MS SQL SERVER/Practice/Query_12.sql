
USE Data_bara;
-- Case statement ----
-- 
SELECT
    *
FROM Customers;

-- Generate a report showing the total sales for each category.
-- High: if the sales higher then 50.
-- Medium : if the sales between  and 50.
-- Low : if the sales equal or lower than 20.

SELECT salescategory, SUM(Sales) as totalsales
FROM (

SELECT OrderID, 
       Sales,

      CASE 
          WHEN Sales > 50 THEN 'High'
          WHEN Sales BETWEEN 20 and 50 THEN 'Medium'
          ELSE 'Low'
           END AS 'salescategory'
FROM Orders
)t
GROUP BY salescategory
ORDER BY totalsales DESC;

--- Mapping Values
--  Retriev  employeee details with gender displayed as full test.
SELECT 
    EmployeeID,
    FirstName, LastName,
    Gender,
    CASE 
       WHEN Gender = 'M' THEN 'Male' 
        WHEN GENDER = 'F' THEN 'Female' 
        ELSE 'Not Available'
        END AS 'Gender_Catgory'
FROM Employees;

-- Update country uk to usa
UPDATE Customers
SET Country = 'USA'
WHERE CustomerID = 5;

-- Retreive customers details with abbreviated counry code.
SELECT
    CustomerID,
    FirstName, LastName, Country,
    CASE 
      WHEN Country = 'Germany' THEN 'DE'
      WHEN Country = 'USA' THEN 'US'
      ELSE 'N/A'
      END AS Country_code
FROM Customers;


--  QUICK FORM

SELECT
    CustomerID,
    FirstName, LastName, Country,
    CASE 
       Country
      WHEN 'Germany' THEN 'DE'
      WHEN 'USA' THEN 'US'
      ELSE 'N/A'
      END AS Country_code
FROM Customers;

-- Find average scores of customers and treat nulls as 0
-- Additionaly provide details such customerid and lastname.
UPDATE Customers
SET Score =  NULL
WHERE CustomerID = 5;

SELECT
  CustomerID,
   LastName,
   Score,
     CASE 
       WHEN Score IS NULL THEN 0
       ELSE Score
       END AS SCoreClean,
   AVG(
     CASE 
       WHEN Score IS NULL THEN 0
       ELSE Score
       END ) OVER() Avgcustoemrclean,
     AVG(Score) OVER() avgcustmer
FROM Customers;


--- Conditional aggregation 
-- Apply omly aggregate functions only on
--  subsets of data that full certain conditions.
-- Count how many times each custoemer has made an order wuth sales greater than 30.
SELECT
   CustomerID,
   SUM(CASE 
      WHEN Sales > 30 THEN 1 ELSE 0  END)  totalorders ,
      COUNT(*) AS TotalOrders
FROM Orders
GROUP BY CustomerID;