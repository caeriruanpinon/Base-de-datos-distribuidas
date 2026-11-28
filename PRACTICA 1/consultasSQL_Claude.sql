USE AdventureWorks2025;
GO
SET STATISTICS IO ON;
SET STATISTICS TIME ON;
GO

/* =====================================================
   EJEMPLO 1: Nested Loop (con filtro)
   ===================================================== */
-- 1a. Original
SELECT H.SalesOrderID, H.OrderDate, H.CustomerID,
       D.ProductID, D.OrderQty, D.UnitPrice
FROM Sales.SalesOrderHeader AS H
INNER LOOP JOIN Sales.SalesOrderDetail AS D
    ON H.SalesOrderID = D.SalesOrderID
WHERE H.SalesOrderID BETWEEN 43659 AND 43670;

-- 1b. Mismo ejemplo con HASH
SELECT H.SalesOrderID, H.OrderDate, H.CustomerID,
       D.ProductID, D.OrderQty, D.UnitPrice
FROM Sales.SalesOrderHeader AS H
INNER JOIN Sales.SalesOrderDetail AS D
    ON H.SalesOrderID = D.SalesOrderID
WHERE H.SalesOrderID BETWEEN 43659 AND 43670
OPTION (HASH JOIN);

-- 1c. Mismo ejemplo con MERGE
SELECT H.SalesOrderID, H.OrderDate, H.CustomerID,
       D.ProductID, D.OrderQty, D.UnitPrice
FROM Sales.SalesOrderHeader AS H
INNER JOIN Sales.SalesOrderDetail AS D
    ON H.SalesOrderID = D.SalesOrderID
WHERE H.SalesOrderID BETWEEN 43659 AND 43670
OPTION (MERGE JOIN);
GO

/* =====================================================
   EJEMPLO 2: Hash Match (tablas completas)
   ===================================================== */
-- 2a. Original
SELECT H.SalesOrderID, H.OrderDate, H.CustomerID,
       D.ProductID, D.OrderQty, D.UnitPrice
FROM Sales.SalesOrderHeader AS H
INNER HASH JOIN Sales.SalesOrderDetail AS D
    ON H.SalesOrderID = D.SalesOrderID;

-- 2b. Mismo ejemplo con LOOP
SELECT H.SalesOrderID, H.OrderDate, H.CustomerID,
       D.ProductID, D.OrderQty, D.UnitPrice
FROM Sales.SalesOrderHeader AS H
INNER JOIN Sales.SalesOrderDetail AS D
    ON H.SalesOrderID = D.SalesOrderID
OPTION (LOOP JOIN);

-- 2c. Mismo ejemplo con MERGE
SELECT H.SalesOrderID, H.OrderDate, H.CustomerID,
       D.ProductID, D.OrderQty, D.UnitPrice
FROM Sales.SalesOrderHeader AS H
INNER JOIN Sales.SalesOrderDetail AS D
    ON H.SalesOrderID = D.SalesOrderID
OPTION (MERGE JOIN);
GO

/* =====================================================
   EJEMPLO 3: Merge Join (tablas completas)
   ===================================================== */
-- 3a. Original
SELECT H.SalesOrderID, H.OrderDate, H.CustomerID,
       D.ProductID, D.OrderQty, D.UnitPrice
FROM Sales.SalesOrderHeader AS H
INNER MERGE JOIN Sales.SalesOrderDetail AS D
    ON H.SalesOrderID = D.SalesOrderID;

-- 3b. Mismo ejemplo con LOOP
SELECT H.SalesOrderID, H.OrderDate, H.CustomerID,
       D.ProductID, D.OrderQty, D.UnitPrice
FROM Sales.SalesOrderHeader AS H
INNER JOIN Sales.SalesOrderDetail AS D
    ON H.SalesOrderID = D.SalesOrderID
OPTION (LOOP JOIN);

-- 3c. Mismo ejemplo con HASH
SELECT H.SalesOrderID, H.OrderDate, H.CustomerID,
       D.ProductID, D.OrderQty, D.UnitPrice
FROM Sales.SalesOrderHeader AS H
INNER JOIN Sales.SalesOrderDetail AS D
    ON H.SalesOrderID = D.SalesOrderID
OPTION (HASH JOIN);
GO

SET STATISTICS IO OFF;
SET STATISTICS TIME OFF;
GO