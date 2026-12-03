SELECT *
FROM Orders;
-- DDL - Data Defination Language
-- CREATE , ALTER , DROP 
-- Create a new table person.
-- id, person_name, birth_date, phone

CREATE TABLE persons
(
   id INT NOT NULL,
   person_name VARCHAR(50) NOT NULL,
   birth_date DATE,
   phone VARCHAR(15) NOT NULL,
   CONSTRAINT pk_persons PRIMARY KEY(id)
);

SELECT *
FROM persons;

-- ALTER 
-- Add a new column called email to the persons table
ALTER TABLE persons 
ADD email VARCHAR(50) NOT NULL;

ALTER TABLE persons 
DROP COLUMN phone;

-- Delete the table persons from the database.
DROP TABLE persons;

ALTER TABLE Employees
ADD Email VARCHAR(20);

ALTER TABLE Employees
DROP COLUMN Email;

SELECT * 
FROM Employees;

UPDATE Employees
SET Department = 'HR' 
WHERE EmployeeID = 4;