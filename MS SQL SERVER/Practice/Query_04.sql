
-- WHERE CLAUSE
SELECT *
FROM Customers;

-- CPMARISION OPERATOR
-- Select all customer from germany.
SELECT *
FROM Customers
WHERE Country = 'Germany';

-- Retrieve all customers not in germany.
SELECT *
FROM Customers
WHERE Country != 'Germany';

-- retrieve all customes with score greater than 500,
SELECT *
FROM Customers
WHERE score > 500;

-- 
-- retrieve all customes with score 500 or less,
SELECT *
FROM Customers
WHERE score <= 500;

-- Retrieve all csutomers who are from the USA AND have a score greater than 500.
-- retrieve all customes with score 500 or less,
SELECT *
FROM Customers
WHERE country = 'USA' AND
   score > 500;

-- LOGICAL OPERATOR -----
-- find all Customes with score not less than 500;
SELECT *
FROM Customers
WHERE 
     NOT Score < 500;

UPDATE Customers
SET country = 'UK'
WHERE CustomerID = 5;

-- Retrieve all customers whose score falls in the range between 100 and 500;
SELECT *
FROM Customers
WHERE
   Score BETWEEN 100 AND 500;

SELECT *
FROM Customers
WHERE
   Score >= 100 AND Score <= 500;

-- Retrieve all customers either Germany or USA.
SELECT *
FROM Customers
WHERE 
   Country = 'Germany' OR Country = 'USA';

SELECT *
FROM Customers
WHERE 
   Country IN ('Germany', 'USA');

-- Find all customers whose first name starts with m.
SELECT *
FROM Customers
WHERE 
    FirstName LIKE 'M%';


-- Find all customers whose first name ends with n.
SELECT *
FROM Customers
WHERE FirstName LIKE '%n';

-- 
-- Find all customers whose first name conain r.
SELECT *
FROM Customers
WHERE FirstName LIKE '%r%';

-- Find all Customers whose first name has 'r' in the thierd position.
SELECT *
FROM Customers
WHERE FirstName LIKE '__r%';