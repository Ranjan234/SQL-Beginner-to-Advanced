-- DML - Data MAnipulation Language
-- INSERT,UPDATE,DELETE, TRUNCATE

-- INSERT 
INSERT INTO Customers
   (CustomerID, FirstName, Country, Score)
VALUES(6, 'Anna', 'USA', NULL),
   (7, 'Sam', 'UK', 100);
   
   SELECT *
   FROM Customers;


-- INSERT data from customers into persons.
INSERT INTO persons
   (id, person_name, birth_date, phone)
SELECT
   CustomerID,
   FirstName, NULL, 'Unknown'
FROM Customers;

SELECT *
FROM persons;

-- Update 
-- Change the score of customer 6 to 0.
UPDATE Customers
SET Score = 0
WHERE CustomerID = 6;

-- Change customer lastname where customer id6/
UPDATE Customers
SET LastName = 'Marrie'
WHERE CustomerID = 6;

SELECT *
FROM Customers;

UPDATE Customers
SET Score = 0
WHERE Score IS NULL;

-- DELETE 
-- Delete all the customers where customer id greater than 5;
DELETE FROM Customers
WHERE CustomerID > 5;

-- Delete all data from persons table
DELETE FROM persons;
-- Use TRUNCATE
TRUNCATE TABLE persons;