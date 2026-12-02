--SQL_TRIGGERS 

CREATE TABLE Sales.EmployeeLogs (
    LogID INT IDENTITY(1,1) PRIMARY KEY,
    EmployeeID INT,
    LogMessage VARCHAR(225),
    LogDate DATETIME
);

CREATE TRIGGER Trg_AfterInsertEmployee
ON Sales.Employees
AFTER INSERT
AS
BEGIN
    INSERT INTO Sales.EmployeeLogs
        (EmployeeID, LogMessage, LogDate)
    SELECT
        EmployeeID,
        'New Employee Added = ' + CAST(EmployeeID AS VARCHAR),
        GETDATE()
    FROM INSERTED;
END;



INSERT INTO Sales.Employees
VALUES 
(6, 'maria', 'doe', 'hr', '1988-01-12', 'f', 800000, 3);

SELECT * 
FROM Sales.EmployeeLogs;
