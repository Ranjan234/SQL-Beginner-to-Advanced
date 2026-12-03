--- DATE FORMAT----
-- CASTING , CONVERT
---- CAST can change the data type one another.

-- FORMAT
SELECT 
  OrderID,
  CreationTime,
  FORMAT(CAST(CreationTime AS DATE), 'dd') dd,
  FORMAT(CAST(CreationTime AS DATE), 'ddd') day,
  FORMAT(CAST(CreationTime AS DATE), 'dddd') dayname,
   FORMAT(CAST(CreationTime AS DATE), 'MM') month,
   FORMAT(CAST(CreationTime AS DATE), 'MMM') monthname,
   FORMAT(CAST(CreationTime AS DATE), 'MMMM') monthfullname,
   FORMAT(CAST(CreationTime AS DATE), 'yy') year,
   FORMAT(CAST(CreationTime AS DATE), 'yyyy') year,
   FORMAT(CAST(CreationTime AS DATE), 'dd/MM/yyyy') ddmmyyyy,
   FORMAT(CAST(CreationTime AS DATE), 'MM/dd/yyyy') mmddyyyy,
   FORMAT(CAST(CreationTime AS DATE), 'yyyy-MM') yearmonth
FROM Orders;


-- Show creation time using  the following format:
-- Day wed Jan Q1 2025 12:34:56 PM

SELECT OrderID,
      creationtime,
      'Day ' + FORMAT(CAST(CreationTime AS DATE), 'ddd  MMM') + 
      'Q' + DATENAME(QUARTER, CreationTime) +
       FORMAT(CAST(CreationTime AS DATE), 'yyyy hh:mm:ss tt') AS formatteddate 
FROM Orders;


SELECT
   FORMAT(CAST(Orderdate As DATE), 'MMM yy') AS Orderdate,
    COUNT(*) AS nooforders
FROM Orders
GROUP BY FORMAT(CAST(Orderdate As DATE), 'MMM yy');

-- CONVERT =====
-- ==== CONVERT() -- One data type to another data type.
SELECT
  CONVERT(INT, '123') AS [String to Int]