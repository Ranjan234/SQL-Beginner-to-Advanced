
USE Data_bara;
-- AGGREGATE FUNCTIOn:
--  Find the total no of orders
SELECT
  CustomerID,
    COUNT(OrderID) AS total_orders,
  
  Sum(sales) as toal_sales,
  AVG(sales) AS avg_sales,
  MAX(sales)  as highest_sales,
  MIN(sales) AS lowest_sale
FROM  Orders
GROUP BY CustomerID;

-- Window Functions
-- Find the total sales for each product.
SELECT
    ProductID,
    SUM(Sales)  As total_sales
FROM Orders
GROUP BY ProductID;

-- Find the total sales for each product.
-- Addtionaly provide details such order id, order date
SELECT
    OrderID,
    OrderDate,
    ProductID,
    SUM(Sales)  As total_sales
FROM Orders
GROUP BY  OrderID,
    OrderDate,
    ProductID;

--  USing Window Function
SELECT
    OrderID,
    OrderDate,
    ProductID,
    SUM(Sales) OVER(PARTITION BY ProductID ) As total_sales
FROM Orders;

-- Find the total sales across all orders
-- Find the total sales for each product.
-- Addtionaly provide details such order id, order date.
--  USing Window Function
SELECT
    OrderID,
    OrderDate,
    ProductID,
    Sales,
    SUM(Sales) OVER() totalsales,
    SUM(Sales) OVER(PARTITION BY ProductID ) As total_salesbvyproductid
FROM Orders;

-- Find the total sales across all orders
-- Find the total sales for each product.
--  Find the total sales for each combination of product and order status.
-- Addtionaly provide details such order id, order date.
--  USing Window Function

--  USing Window Function
SELECT
    OrderID,
    OrderDate,
    ProductID,
    Sales,
    OrderStatus,
    SUM(Sales) OVER() totalsales,
    SUM(Sales) OVER(PARTITION BY ProductID ) As total_salesbvyproductid,
    SUM(Sales) OVER(PARTITION BY ProductID, OrderStatus) Salesbyorderstatus
FROM Orders;

--  WINDOW FUNCTIOn ORDER BY
-- Rank each order based on thier sales from highest to lowest
--- Additionaly provide details such order id and order date
SELECT
     OrderID,
     OrderDate,
     Sales,
     RANK() OVER( ORDER BY Sales DESC)  As Sales_rank
FROM Orders;

 -- ROWS BETWEEN CURRENT ROW AND UNBOUNDED PRECEDING
 -- ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
 -- ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
 -- ROWS BETWEEN 1 PRECEDING AND 1 FOLLWOING
 -- ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING 
 
 SELECT 
     OrderID,
     OrderDate,
     OrderStatus,
     Sales,
     SUM(Sales) OVER(PARTITION BY OrderStatus ORDER BY OrderDate
                                       ROWS BETWEEN CURRENT ROW AND 2 FOLLOWING)  totalsales
 FROM Orders;

 -- TWO PRECEDING AND CURRENT ROW
  SELECT 
     OrderID,
     OrderDate,
     OrderStatus,
     Sales,
     SUM(Sales) OVER(PARTITION BY OrderStatus ORDER BY OrderDate
                                       ROWS BETWEEN 2 PRECEDING AND CURRENT ROW )  totalsales
 FROM Orders;

 -- SAME AS 2 PRECEDING 
   SELECT 
     OrderID,
     OrderDate,
     OrderStatus,
     Sales,
     SUM(Sales) OVER(PARTITION BY OrderStatus ORDER BY OrderDate
                                       ROWS 2 PRECEDING )  totalsales
 FROM Orders;

 -- DEFAULT FRAME
 -- 
   SELECT 
     OrderID,
     OrderDate,
     OrderStatus,
     Sales,
     SUM(Sales) OVER(PARTITION BY OrderStatus ORDER BY OrderDate
                                       ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW )  totalsales
 FROM Orders;

 -- Find the total sales for each order status, only for two products 101 and 102.
    SELECT 
     OrderID,
     OrderDate,
     OrderStatus,
     ProductID,
     Sales,
     SUM(Sales) OVER(PARTITION BY OrderStatus)  totalsales
 FROM Orders
 WHERE 
     ProductID IN (101, 102);

-- Rank Cuastomer based on their total sales
SELECT
    CustomerID,
    SUM(Sales) totalsales,
    RANK() OVER(ORDER BY SUM(Sales) DESC) rankcustomers
FROM Orders
GROUP BY CustomerID;
