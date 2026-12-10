-- primary key 
--A Primary Key is a column that uniquely identifies each record in a table.
CREATE TABLE customer
(
  customerID INT PRIMARY KEY ,
  firstName VARCHAR(50) ,
  lastName VARCHAR(50)
  );
 -- Duplicate values are not allowed.
-- NULL values are not allowed.
-- Only one Primary Key is allowed per table

------------------------------------------------------------------------------------

-- Foreign Key (FK)
--A Foreign Key is a column that creates a relationship between two tables by referencing a Primary Key or a Unique Key.
CREATE TABLE orders(
    orderId INT primary key ,
    customerID int ,
    FOREIGN KEY (customerID) 
    REFERENCES customer(customerID)
)

------------------------------------------------------------------------------------

--Unique Key
--A Unique Key ensures that all values in a column are unique.
CREATE TABLE Students
(
    StudentID INT PRIMARY KEY,
    Email VARCHAR(100) UNIQUE
);

------------------------------------------------------------------------------------

--Composite Key
--A Composite Key is a key made using two or more columns together to uniquely identify a record.

CREATE TABLE Sales.OrderDetails
(
    OrderID INT,
    ProductID INT,
    Quantity INT,

    CONSTRAINT PK_OrderDetails
    PRIMARY KEY (OrderID, ProductID)
);

------------------------------------------------------------------------------------

--Candidate Key
--A Candidate Key is a column or combination of columns that can uniquely identify each record.

------------------------------------------------------------------------------------

-- Alternate Key
-- Candidate Keys that are not selected as the Primary Key are called Alternate Keys.












