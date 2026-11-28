USE [AdventureWorks2025];
GO

-- Consulta para Nested Loops sin forzar al operador 
SET STATISTICS IO ON;
SELECT 
    p.BusinessEntityID,
    p.FirstName,
    p.LastName,
    e.JobTitle
FROM Person.Person AS p
INNER JOIN HumanResources.Employee AS e
    ON p.BusinessEntityID = e.BusinessEntityID
WHERE e.BusinessEntityID <= 10


-- Consulta para Hash sin forzar al operador
SET STATISTICS IO ON;
SELECT 
    sod.SalesOrderID,
    sod.SalesOrderDetailID,
    p.ProductID,
    p.Name AS ProductName,
    p.ProductNumber,
    sod.OrderQty,
    sod.UnitPrice,
    sod.LineTotal
FROM Sales.SalesOrderDetail AS sod
INNER JOIN Production.Product AS p
    ON sod.ProductID = p.ProductID
WHERE sod.UnitPrice >= 500.00;


-- Conulta para merge sin forzar al operador
SET STATISTICS IO ON;
SELECT 
    soh.SalesOrderID,
    soh.OrderDate,
    sod.SalesOrderDetailID,
    sod.ProductID,
    sod.LineTotal
FROM Sales.SalesOrderHeader AS soh
INNER JOIN Sales.SalesOrderDetail AS sod
    ON soh.SalesOrderID = sod.SalesOrderID
WHERE soh.SalesOrderID BETWEEN 43659 AND 44000


-- Variantes de la primera consulta
SET STATISTICS IO, TIME ON;
SELECT 
    p.BusinessEntityID,
    p.FirstName,
    p.LastName,
    e.JobTitle
FROM Person.Person AS p
INNER JOIN HumanResources.Employee AS e
    ON p.BusinessEntityID = e.BusinessEntityID
WHERE e.BusinessEntityID <= 10
-- Variante A: Forzando HASH JOIN
SELECT 
    p.BusinessEntityID,
    p.FirstName,
    p.LastName,
    e.JobTitle
FROM Person.Person AS p
INNER JOIN HumanResources.Employee AS e
    ON p.BusinessEntityID = e.BusinessEntityID
WHERE e.BusinessEntityID <= 10
OPTION (HASH JOIN);

-- Variante B: Forzando MERGE JOIN
SELECT 
    p.BusinessEntityID,
    p.FirstName,
    p.LastName,
    e.JobTitle
FROM Person.Person AS p
INNER JOIN HumanResources.Employee AS e
    ON p.BusinessEntityID = e.BusinessEntityID
WHERE e.BusinessEntityID <= 10
OPTION (MERGE JOIN);

-- Variantes de la Segunda Consulta
SET STATISTICS IO, TIME ON;

-- Variante A: Forzando NESTED LOOPS
SELECT 
    sod.SalesOrderID,
    sod.SalesOrderDetailID,
    p.ProductID,
    p.Name AS ProductName,
    p.ProductNumber,
    sod.OrderQty,
    sod.UnitPrice,
    sod.LineTotal
FROM Sales.SalesOrderDetail AS sod
INNER JOIN Production.Product AS p
    ON sod.ProductID = p.ProductID
WHERE sod.UnitPrice >= 500.00
OPTION (LOOP JOIN);

-- Variante B: Forzando MERGE JOIN
SELECT 
    sod.SalesOrderID,
    sod.SalesOrderDetailID,
    p.ProductID,
    p.Name AS ProductName,
    p.ProductNumber,
    sod.OrderQty,
    sod.UnitPrice,
    sod.LineTotal
FROM Sales.SalesOrderDetail AS sod
INNER JOIN Production.Product AS p
    ON sod.ProductID = p.ProductID
WHERE sod.UnitPrice >= 500.00
OPTION (MERGE JOIN);

-- Variantes de la Tercera Join

SET STATISTICS IO ON;

-- Variante A: Forzando NESTED LOOPS
SELECT 
    soh.SalesOrderID,
    soh.OrderDate,
    sod.SalesOrderDetailID,
    sod.ProductID,
    sod.LineTotal
FROM Sales.SalesOrderHeader AS soh
INNER JOIN Sales.SalesOrderDetail AS sod
    ON soh.SalesOrderID = sod.SalesOrderID
WHERE soh.SalesOrderID BETWEEN 43659 AND 44000
OPTION (LOOP JOIN);

-- Variante B: Forzando HASH MATCH
SELECT 
    soh.SalesOrderID,
    soh.OrderDate,
    sod.SalesOrderDetailID,
    sod.ProductID,
    sod.LineTotal
FROM Sales.SalesOrderHeader AS soh
INNER JOIN Sales.SalesOrderDetail AS sod
    ON soh.SalesOrderID = sod.SalesOrderID
WHERE soh.SalesOrderID BETWEEN 43659 AND 44000
OPTION (HASH JOIN);

