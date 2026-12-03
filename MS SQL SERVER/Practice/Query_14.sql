USE Data_bara;

 -- Find the total no of customers
 -- find the total number of scores for the customers
 SELECT
     *,
     COUNT(*) OVER() totalcustomrs,
     COUNT(Score) OVER() Totalscore
 FROM Customers;

 -- Check whether the table orders contains any duplicate rows.
 SELECT *
 FROM (
         SELECT  OrderID,
                 COUNT(*) OVER(PARTITION BY OrderID) As Checkpk
         FROM OrdersArchive
 ) t
 WHERE checkpk >1;

 -- SUM()
 -- Find the total sales across all orders
 -- And the total sales for each product
 -- Additionaly provide details such orderID, Oredr date
 SELECT
    OrderId,
    OrderDate,
    Sales,
    SUM(Sales) OVER() as total_sale,
    SUM(Sales) OVER(PARTITION BY ProductID) As salesbyproduct
 FROM Orders;

 --- Find the percentage contribution of each product's sales to the total sales.
 SELECT
      OrderID,
      ProductID,
      Sales,
      SUM(Sales) OVER() AS totalsales,
           ROUND(CAST(Sales As Float )/ SUM(Sales) OVER() * 100,2) pcttotal
 FROM Orders;

 -- Find the highest and lowest sales across all orders and the highest and lowest sales for each product.
 -- Additionally provide details such orderID, Oredr date
 SELECT
       OrderID,
       OrderDate,
       ProductID,
       MAX(Sales) OVER() as highest_sales,
       MIN(Sales) OVER() as lowest_sales,
        MAX(Sales) OVER(PARTITION BY ProductID) as highest_salesbyproduct,
         MIN(Sales) OVER(PARTITION BY ProductID) as lowest_salesbyproduct
 FROM Orders;

 -- Show the employees who have the highest salaries.
 SELECT *
 FROM (
        SELECT
        *,
        MAX(Salary) OVER() highestsalary
        FROM Employees
 ) t 
 WHERE Salary = highestsalary;

 -- Calculate the moving average of sales for each product over time.
 SELECT
     OrderID,
     ProductID,
     OrderDate,
     Sales,
     AVG(Sales) OVER(PARTITION BY ProductID) avgbyproduct,
     AVG(Sales) OVER(PARTITION BY ProductID ORDER BY OrderDate) movingavg
 FROM Orders;

  -- Calculate the moving average of sales for each product over time.
-- Including only the next order.
 SELECT
     OrderID,
     ProductID,
     OrderDate,
     Sales,
     AVG(Sales) OVER(PARTITION BY ProductID) avgbyproduct,
     AVG(Sales) OVER(PARTITION BY ProductID ORDER BY OrderDate) movingavg, 
     AVG(Sales) OVER(PARTITION BY ProductID ORDER BY OrderDate 
                                      ROWs BETWEEN CURRENT ROW AND 1 FOLLOWING ) roliingavg

 FROM Orders;