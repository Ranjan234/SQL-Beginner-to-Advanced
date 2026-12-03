-- CONVERT =====
-- ==== CONVERT() -- One data type to another data type.

SELECT
  CONVERT(INT, '123') AS [String to Int]

SELECT
   CONVERT(DATE, CreationTime) AS [Creation Time as Date],
   CONVERT(VARCHAR, CreationTime, 32) AS [USA std. Style:32],
CONVERT(VARCHAR, CreationTime, 34) AS [EURO std. Style:34]
 FROM Orders;   


--- DATE ADD() ====
SELECT
   OrderID,
   OrderDate,
   DATEADD(YEAR, 2, OrderDate) AS Twoyr,
   DATEADD(MONTH, 2, OrderDate) AS TwoMon,
    DATEADD(MONTH, -2, OrderDate) AS TwoMon,
    DATEADD(DAY, -5, OrderDate) AS Fiveday
FROM Orders;


-- DATEDIFF() ======
SELECT
   OrderID,
   OrderDate,
   DATEDIFF(YEAR, OrderDate, GETDATE()) AS YearDiff,
   DATEDIFF(MONTH, OrderDate, GETDATE()) AS MonthDiff,
   DATEDIFF(DAY, OrderDate, GETDATE()) AS DayDiff
   FROM Orders;

   -- Find the average shipping duration  in days for each month;
   SELECT
      DATENAME(Month, OrderDate) AS Month,
      AVG(DATEDIFF(Day, OrderDate, ShipDate)) AS AvgShip
   FROM Orders
   GROUP BY DATENAME(Month, OrderDate);
  
SELECT
    *
FROM Orders;

-- Find the number of days between each orders and previous orders.
SELECT
  OrderID,
   OrderDate,
   LAG(OrderDate) OVER(ORDER BY OrderDate) AS PreviousOrder,
   DATEDIFF(DAY, LAG(OrderDate) OVER(ORDER BY OrderDate), OrderDate) AS DaysDiff
FROM Orders;


-- == ISDATE ==
SELECT
   ISDATE('2025-01-01') AS IsDate1,
   ISDATE('123') AS IsDate2


SELECT 
   OrderDate,
   ISDATE(OrderDate),
   CASE WHEN  ISDATE(OrderDate) = 1 THEN CAST(OrderDate AS DATE)
   END NeworderDate
 FROM (  

      SELECT
         '2025-08-20' AS OrderDate UNION
         SELECT '2025-08-21' UNION
         SELECT '2020-08-14' UNION
         SELECT '2025-06'
 )t

