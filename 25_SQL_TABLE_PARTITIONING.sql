-- STEP1 : create partition function 

CREATE PARTITION FUNCTION PartitionByYear(DATE)
AS RANGE LEFT FOR VALUES ('2023-12-31' , '2024-12-31' , '2025-12-31')

--query lists all existing partition function 

SELECT 
name ,
function_id ,
type ,
type_desc ,
boundary_value_on_right
FROM sys.partition_functions
---------------------------------------------
--STEP2 : CREATE FILEGROUPS

ALTER DATABASE SalesDB ADD FILEGROUP FG_2023 ;
ALTER DATABASE SalesDB ADD FILEGROUP FG_2024 ;
ALTER DATABASE SalesDB ADD FILEGROUP FG_2025 ;
ALTER DATABASE SalesDB ADD FILEGROUP FG_2026 ;

--ALTER DATABASE SalesDB REMOVE FILEGROUP FG_2026 ;

--Query lists all existing filegroups 

SELECT*
FROM sys.filegroups 
WHERE type = 'FG'

--default filegroup where all objects of database is stored
-----------------------------------------------------------
--STEP3 : ADD .ndf Files to each filegroup

ALTER DATABASE SalesDB ADD FILE 
(
NAME =  P_2023 , --Logical name 
FILENAME = ' ' --file 
) TO FILEGROUP FG_2023 ; 
-------------------------------
ALTER DATABASE SalesDB ADD FILE 
(
NAME = P_2024 , -- LOGICAL NAME 
FILENAME = ' ' --file 
) TO FILEGROUP FG_2024 ; 
-------------------------------
ALTER DATABASE SalesDB ADD FILE 
(
NAME = P_2025 , -- LOGICAL NAME 
FILENAME = ' ' --file 
) TO FILEGROUP FG_2025 ; 
-------------------------------
ALTER DATABASE SalesDB ADD FILE 
(
NAME = P_2026 , -- LOGICAL NAME 
FILENAME = ' ' --file 
) TO FILEGROUP FG_2026; 
-------------------------------
--sys.master_files
-------------------------------
-- STEP4 : CREATE PARTITION SCHEME 

CREATE PARTITION SCHEME SchemePartitionByYear 
AS PARTITION PartitionByYear 
to (FG_2023 , FG_2024 , FG_2025 , FG_2026)

----------------------------------
--STEP5 : CREATE THE PARTITIONED TABLE

CREATE TABLE Sales.Orders_Partitioned 
(
OrderID INT ,
OrderDate DATE ,
Sales INT 
) ON SchemePartitionByYear (OrderDate)

--STEP6 : INSERT DATA INTO THE PARTITIONED TABLE
 
 INSERT INTO Sales.Orders_Partitioned VALUES(1 , '2023-05-15' , 100) ;
 INSERT INTO Sales.Orders_Partitioned VALUES(2 , '2024-07-20' , 50) ;

 SELECT * FROM Sales.Orders_Partitioned 











