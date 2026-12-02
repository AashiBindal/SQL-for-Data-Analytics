--index
--clusterd and non clusterd index

--Create a new table dbcustomers same data as customer
SELECT*
INTO Sales.DBCustomers
FROM Sales.Customers
--heap structure (no index)
SELECT*
FROM Sales.DBCustomers
WHERE CustomerID = 1
--create index
CREATE CLUSTERED INDEX idx_DBCustomers_CustomerID
 ON Sales.DBCustomers (CustomerID)

 --DROP INDEX idx_DBCustomers_CustomerID ON Sales.DBCustomers

 CREATE NONCLUSTERED INDEX idx_DBCustomers_LastName
 ON Sales.DBCustomers(LastName)

 CREATE INDEX idx_DBCustomers_FirstName
 ON Sales.dBCustomers(FirstName)

 --composite index
 CREATE INDEX idx_DBCustomers_CountryScore
 ON Sales.DBCustomers(Country,Score)

 SELECT*
 FROM Sales.DBCustomers
 WHERE Country ='USA' AND Score > 500