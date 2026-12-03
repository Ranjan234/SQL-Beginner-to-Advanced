USE Data_bara;

--- SQL RANKING WINDOW FUNCTIon ---
-- ROW_NUMBER() -- Assign a unique number to each row.
-- It doesn't handel ties.

-- RANK the order based on their sales from highest to lowest.
SELECT
     OrderID,
     ProductID,
     Sales,
     ROW_NUMBER() OVER(ORDER BY Sales DESC) as row_num,
     RANk() OVER(ORDER BY Sales DESC) as RAnked, -- it skip the rows
     DENSE_RANK() OVER(ORDER BY Sales DESC) as dense   --  it doesn't leaves gaps in ranking
FROM Orders;

-- Find the top highest sales for each product.
SELECT *
FROM (
      SELECT
         OrderID,
         ProductID,
         Sales,
         ROW_NUMBER() OVER(PARTITION BY ProductID ORDER BY Sales DESC) as rankbyprod
      FROM Orders
)t WHERE rankbyprod =1;

-- Find the lowest 2 customers based no their total sales.
SELECT *
FROM (
SELECT
    CustomerID,
    SUM(Sales)  total_sales,
    ROW_NUMBER() OVER(ORDER BY SUm(Sales) ASC) as rankcustomer
FROM Orders
GROUP BY CustomerID
)t WHERE rankcustomer <=2;

-- Assign unique ids to the  rows of the orderarchive table.
SELECT
   ROW_NUMBER() OVER(ORDER BY OrderID, OrderDate) as unique_id, 
  *
FROM OrdersArchive;


-- Identify duplicate rows in the table 'Orders Archive'
-- and return a clean result without any duplicate
SELECT * 
FROM (
      SELECT
         ROW_NUMBER() OVER(PARTITION BY OrderID ORDER BY CreationTime)as rm,
         *
      FROM OrdersArchive
) t WHERE rm = 1;

-- NTILE()
-- Divides the rows into a specified number of approximately equal group(buckets).
 SELECT 
   OrderID,
   Sales,
   NTILE(1) OVER(ORDER BY sales DESC) onebucket,
   NTILE(2) OVER(ORDER By Sales DESC) twobucket,
   NTILE(3) OVER(ORDER By Sales DESC) threebucket
 FROM Orders;

 -- Data Segmentation
 -- Segment all orders into 3 categories high, medium, amd low sales.
SELECT *,
     CASE 
        WHEN bucket = 1 THEN 'High'
        WHEN bucket = 2 THEN 'Medium'
        WHEN bucket = 3 THEN 'Low'
        END salesegmentation
FROM (

      SELECT 
         OrderID,
         Sales,
         NTILE(3) OVER(ORDER By Sales DESC) bucket
      FROM Orders
) t ;

--  In order to expert the data, divide the orders into 2 groups.
SELECT
  NTILE(4) OVER(ORDER BY OrderID) as bucket,
  * 
FROM Orders;

-- CUMEDIST()
-- Percentage of based ranking
-- Cumualtive distribution calculates the distribution of data points within a window.


 SELECT 
   OrderID,
   Sales,
   CUME_DIST() OVER(ORDER BY sales DESC) rnk,
   PERCENT_RANK() OVER(ORDER BY sales DESC) pct_rank
 FROM Orders;

 -- Find the products that fall within the highest 40% of the prices.
 SELECT *,
    CONCAT(distrank * 100, '%') distrankpct
 FROM (
   SELECT 
      product,
      price,
      PERCENT_RANK() OVER(ORDER BY price DESC) distrank
   FROM Products
 ) t
 WHERE distrank <= 0.4;