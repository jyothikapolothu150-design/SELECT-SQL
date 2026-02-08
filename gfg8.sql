-- DQL : DATA QUERY LANGUAGE select 
CREATE TABLE Room (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(50),
    LastName VARCHAR(50),
    Country VARCHAR(50),
    Age INT(2),
    Phone VARCHAR(10) );

INSERT INTO Room (CustomerID, CustomerName, LastName, Country, Age, Phone)
VALUES   (1, 'Liam', 'Smith', 'USA', 23, 'xxxxxxxxxx'),
                (2, 'Sophia', 'Miller', 'USA', 21, 'xxxxxxxxxx'),
                (3, 'Akira', 'Tanaka', 'Japan', 24, 'xxxxxxxxxx'),
                (4, 'Carlos', 'Hernandez', 'USA', 21, 'xxxxxxxxxx'),
                (5, 'Isabella', 'Rossi', 'Italy', 22, 'xxxxxxxxxx');

-- selecting all
select * from Room;

--selecting specific columns
SELECT CustomerName, LastName 
FROM Room;

--SELECT Statement with WHERE Clause
SELECT CustomerName 
FROM Room 
where Age = '21'; 

--SELECT with GROUP BY Clause
SELECT Country, COUNT(*) AS customer_count
FROM Room
GROUP BY Country;

--SELECT with DISTINCT Clause
SELECT DISTINCT Country
FROM Room;

-- SELECT Statement with HAVING Clause
SELECT Country, COUNT(*) AS customer_count
FROM Room
GROUP BY Country
HAVING COUNT(*) >= 2;
