                                                                                                                                                              
--- SQL FUNCTIONS
SELECT * 
FROM Customers;

--SHOW A LIST OF CUSTOMER FIRST NAMES TOGETHER WITH THIER COUNTRY IN ONE COLUMN.
-- USE CONCATE
SELECT
   FirstName,
   Country,
   CONCAT(FirstName,' ', Country) AS NAME_COUNTRY
FROM Customers;

-- UPPER AND LOWER
SELECT
    UPPER(FirstName) as Uppername,
    LOWER(LastName) as lowername
FROM Customers;


-- USE TRIM
-- Find customers whose first name contains leading or trailing.
SELECT
    FirstName,
    LEN(FirstName) as len_name,
    LEN(TRIM(FirstName)) AS len_trim_name
FROM Customers
-- WHERE FirstName <> TRIM(FirstName);

SELECT
  '  soumya',
  TRIM('  soumya') AS trim,
  LEN('  soumya'),
  LEN(TRIM('  soumya'))


-- USE REPLACE

SELECT
  '124-454-4578' as Numb,
  REPLACE('124-454-4578', '-', '') as Phone_no

 SELECT
   'reprt.txt' AS Plain_text,
   REPLACE( 'reprt.txt' , '.txt', '.csv') as new_txt

 -- LEN
 SELECT
    'SOUMYA-RANJAN-SAHU' as Name,
    LEN('SOUMYA-RANJAN-SAHU') AS total_lenght

 -- LEFT
 -- First character of each first name.
 SELECT
       'SOUMYA-RANJAN-SAHU'  AS Name,
       LEFT('SOUMYA-RANJAN-SAHU' , 6)  AS left_name

-- RIGHT
-- Last charachter of each last name.
 SELECT
       'SOUMYA-RANJAN-SAHU'  AS Name,
       RIGHT('SOUMYA-RANJAN-SAHU' , 4)  AS RIGHT_name

-- SUBSTRING (VALUE, start, length)
-- Retrieve a list of customer firstt names removing the first charachter.
SELECT
    FirstName,
    SUBSTRING(FirstName, 2, 4) sub_name
FROM Customers;


SELECT
    FirstName,
    SUBSTRING(FirstName, 2, 3) sub_name
FROM Customers;

SELECT
    FirstName,
    SUBSTRING(FirstName, 2, LEN(FirstName)) sub_name
FROM Customers;

-- NUMBER FUNCTION ------

SELECT
    3.516,
    ROUND(3.516, 2) as round2,
    ROUND(3.516, 1)as round1,
    ABS(-456)