USE Data_bara;

-- LAG - Retrun the value from a subsequent row
-- LEAD - Returns the value from a preview row
--- FIRST_VALUE - Returns the first value in a window
-- LAST_VALUE - Returns the last value in a window

-- Analyze the month-over-month performance by finding the percentage change in sales
-- between the current and previous month.

SELECT *,
    Current_sales - previou_sales AS Mom_change,
   ROUND( CAST((Current_sales - previou_sales)  AS FLOAT)/previou_sales * 100,1) AS Mom_perc
FROM (
      SELECT
         DATENAME(MONTH, OrderDate) as Order_month,
         SUM(Sales) As Current_sales,
         LAG(SUM(Sales)) OVER(ORDER BY  DATENAME(MONTH, OrderDate)) AS previou_sales
      FROM Orders
      GROUP BY  DATENAME(MONTH, OrderDate)
) t;

-- Customer Retention Analysis
-- Measure customer's behavior and loyaly to help business build strong relationship with custoemrs.
-- Analyze customer loyalty by ranking customers based on the average number of days between orders.
SELECT
    CustomerID,
    AVG(DaysUnitnextorder) AsAvgdays,
    RANK() OVER(ORDER BY COALESCE(AVG(DaysUnitnextorder), 99999) RAnking
FROM(

      SELECT
         OrderID,
         CustomerID,
         OrderDate Current_order,
         LEAD(OrderDate) OVER(PARTITION BY CustomerID ORDER BY OrderDate) NexttOrder,
         DATEDIFF(DAY, OrderDate, LEAD(OrderDate) OVER(PARTITION BY CustomerID ORDER BY OrderDate)) AS DaysUnitnextorder
      FROM Orders
) t  
GROUP BY CustomerID;

 --  FIRST_VALUE 
 -- LAST_VALUE
 -- Find the lowest and highest sales each product
 SELECT
    OrderID,
    ProductID,
    Sales,
    FIRST_VALUE(Sales) OVER(PARTITION BY ProductID ORDER BY Sales ) Lowest_sales,
    LAST_VALUE(Sales) OVER(PARTITION BY ProductID ORDER BY Sales
     ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING ) Highest_sales,
     FIRST_VALUE(Sales) OVER(PARTITION BY ProductID ORDER BY Sales DESC) High_sales
 FROM Orders;

 