--- NULL --

--- Replaces 'NULL' with a specified value
   --  Find the average score of the customers
   SELECT
       CustomerID,
       Score,
       AVG(Score) OVER() as avescore,
       COALESCE(Score, 0, 500) as score2
   from Customers;

-- Display the full name of customers in a single field.
-- by merging their first and last name,
--  and add 10 bonus points to each customers score.

   SELECT
     CustomerID,
     FirstName,
     LastName,
     FirstName + ' ' + COALESCE(LastName, '') AS Fullname,
     Score,
     Score + 10 as Scorebonus
   FROM Customers;

   -- Sort the customers from lowest to highest scores.
   -- with nulls appearing last
   SELECT
     CustomerID,
     Score,
     CASE WHEN Score IS  NULL THEN  1 ELSE 0  END flag
   FROM Orders
   ORDER By flag, Score;

   -- NULLIF() 
   -- Find the sales price for each order by dividing the sales by the quantity.
   SELECT
      OrderID,
      Sales,
      Quantity,
      Sales / NULLIF(Quantity,0) as Price
 
   FROM Orders;

   -- IDentify the customers who have no scoree
   SELECT
        *
   FROM Customers
   WHERE  Score IS NOT NULL;

   -- List all tdetails for customers who have not placed any orders.
   SELECT c.*,
          o.OrderID
   FROM Customers c  
   LEFT JOIN Orders o ON c.CustomerID = c.CustomerID
   WHERE o.CustomerID IS NULL;