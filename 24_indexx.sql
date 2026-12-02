SELECT * FROM Sales.Products

--UNIQUE INDEX 
CREATE UNIQUE NONCLUSTERED INDEX idx_products_product
ON Sales.Products(Product)

--filtered index
SELECT*FROM Sales.Customers
WHERE Country ='USA'

CREATE NONCLUSTERED INDEX idx_Customers_Country
ON Sales.Customers(Country)
WHERE Country = 'USA'
----------------------------------------------
--list all indexes on a specefic table 

sp_helpindex'Sales.DBCustomers'
----------------------------------------------
--monitoring index usage

SELECT * FROM sys.indexes 
SELECT * FROM sys.tables 

SELECT 
tb1.name AS TableName ,
 idx.name AS index_name , idx.type_desc AS IndexType ,
idx.is_primary_key AS IsPrimaryKey ,idx.is_unique AS IsUnique   ,
idx.is_disabled AS IsDisabled ,
s.user_seeks ,
s.user_scans ,
s.user_lookups ,
s.user_updates ,
COALESCE(s.last_user_seek ,
s.last_user_scan) LastUpdate
FROM sys.indexes idx 
join sys.tables tb1 
on idx.object_id = tb1.object_id
left join sys.dm_db_index_usage_stats s
on s.object_id = idx.object_id AND 
s.index_id = idx.index_id
ORDER BY tb1.name , idx.name

SELECT*FROM Sales.Products
WHERE Product = 'Caps'
------------------------------------------
SELECT*FROM sys.dm_db_index_usage_stats
-----------------------------------------
--monitor missing index
/*SELECT
    fs.SalesOrderNumber,
    dp.EnglishProductName,
    dp.Color
FROM FactInternetSales fs
INNER JOIN DimProduct dp
    ON fs.ProductKey = dp.ProductKey
WHERE dp.Color = 'Black'
  AND fs.OrderDateKey BETWEEN 20101229 AND 20101231;*/

SELECT *
FROM sys.dm_db_missing_index_details;
-----------------------------------------------------
--monitor duplicate index
SELECT
    tbl.name AS TableName,
    col.name AS IndexColumn,
    idx.name AS IndexName,
    idx.type_desc AS IndexType ,
    COUNT(*) OVER(PARTITION BY   tbl.name ,col.name ) ColumnCount
FROM sys.indexes idx
JOIN sys.tables tbl
    ON idx.object_id = tbl.object_id
JOIN sys.index_columns ic
    ON idx.object_id = ic.object_id
    AND idx.index_id = ic.index_id
JOIN sys.columns col .object_id
    AND ic.column_id = col.column_id
ORDER BY ColumnCount desc;

---------------------------------------------
SELECT
    SCHEMA_NAME(t.schema_id) AS SchemaName,
    t.name AS TableName,
    s.name AS StatisticName,
    sp.last_updated AS LastUpdate,
    DATEDIFF(day, sp.last_updated, GETDATE()) AS LastUpdateDay,
    sp.rows AS 'Rows',
    sp.modification_counter AS ModificationsSinceLastUpdate
FROM sys.stats s
JOIN sys.tables t
    ON s.object_id = t.object_id
CROSS APPLY sys.dm_db_stats_properties(s.object_id, s.stats_id) AS sp
ORDER BY
    sp.modification_counter DESC;

UPDATE STATISTICS Sales.DBCustomers _WA_Sys_00000001_14270015

UPDATE STATISTICS Sales.DBCustomers
--update all simul. not one by one
UPDATE STATISTICS Sales.DBCustomers

EXEC sp_updatestats

----------------------------------------------------
SELECT * 
FROM sys.dm_db_index_physical_stats(DB_ID(), NULL ,NULL , NULL , 'LIMITED')

SELECT 
    tbl.name AS TableName ,
    idx.name AS IndexName ,
    s.avg_fragmentation_in_percent ,
    s.page_count
FROM sys.dm_db_index_physical_stats(DB_ID(), NULL ,NULL , NULL , 'LIMITED') AS s
inner join sys.tables tbl
ON s.object_id = tbl.object_id
inner join sys.indexes as idx
on idx.index_id = s.index_id 
order by s.avg_fragmentation_in_percent desc

    
