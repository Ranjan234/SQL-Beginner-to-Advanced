-- DATE AND TIME FUNCTION
SELECT *
FROM Orders;

SELECT
   OrderID,
   OrderDate,
   ShipDate,
   CreationTime
FROM Orders;

SELECT
   OrderID,
   CreationTime,
   '2025-08-20' hardcode,
   GETDATE() TODAY
FROM Orders;
-- YEAR, MONTH, DAY
SELECT
   OrderID,
   CreationTime,
   YEAR(CreationTime) YEAR,
   MONTH(CreationTime) MONTH,
   DAY(CreationTime) DAYs
FROM Orders;


SELECT
   DAY(GETDATE()) DAYS,
   YEAR(GETDATE()) Year,
   MONTH(GETDATE()) Mnoth

--- DATEPART

SELECT
   DATEPART(YEAR, CreationTime) year,
   DATEPART(MONTH, CreationTime) Month,
   DATEPART(QUARTER, CreationTime) Quarter,
   DATEPART(WEEKDAY, CreationTime) Weekday,
   DATEPART(WEEK, CreationTime) Weekno,
   DATEPART(HOUR, CreationTime)  HOURS
FROm Orders;
---  
SELECT
   DATEPART(YEAR, GETDATE()) year,
   DATEPART(MONTH, GETDATE()) MOnth,
   DATEPART(QUARTER, GETDATE()) Quarter,
   DATEPART(WEEKDAY, GETDATE()) Weekday

--====== DATENAME ======
SELECT
   DATEPART(YEAR, CreationTime) year,
   DATEPART(MONTH, CreationTime) Month,
   DATENAME(MONTH, CreationTime)  datename,
   DATENAME(WEEKDAY, CreationTime) DAy
FROm Orders;


-- DATETRUNC
SELECT
   DATETRUNC(YEAR, GETDATE()) year,
   DATETRUNC(MONTH, GETDATE()) MOnth,
   DATETRUNC(QUARTER, GETDATE()) Quarter,
   DATETRUNC(MINUTE, GETDATE()) minutes,
   DATETRUNC(DAY, GETDATE()) DAys


SELECT
   DATETRUNC(MONTH, CreationTime)  creation,
   COUNT(*)
FROM Orders
GROUP BY   DATETRUNC(MONTH, CreationTime)


-- EOMONTH
SELECT
   CreationTime,
   EOMONTH(CreationTime) lastday
FROM Orders


-- CAST
SELECT
   CreationTime,
   EOMONTH(CreationTime) lastday,
   CAST(DATETRUNC(MONTH, CreationTime) AS DATE) startofmonth
FROM Orders

-- How many orders were placed each year?
SELECT
   YEAR(OrderDate),
   COUNT(*) nooforders
FROM Orders
GROUP BY YEAR(OrderDate);

-- How many are placed each month?

SELECT
   DATENAME(MONTH, OrderDate) Monthly,
   COUNT(*) nooforders
FROM Orders
GROUP BY DATENAME(MONTH, OrderDate);

-- Show all orders that were placed during the month of february.
SELECT
   *
FROM Orders
WHERE DATEPART(MONTH, OrderDate) = 2;