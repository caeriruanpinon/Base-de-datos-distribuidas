USE covidHistorico;
GO

SELECT
    E.entidad AS Estado,
    COUNT(*) AS Total_Fallecidos
FROM dbo.datoscovid AS D
INNER JOIN dbo.cat_entidades AS E
    ON TRY_CONVERT(INT, D.ENTIDAD_RES) =
       TRY_CONVERT(INT, E.clave)
WHERE D.FECHA_DEF IS NOT NULL
  AND D.FECHA_DEF <> '9999-99-99'
GROUP BY E.entidad
ORDER BY Total_Fallecidos DESC;

-- ANALISIS DEL PLAN DE EJECUCION:
-- Hash Match agrupa los registros por entidad y
-- representa el 51% del costo estimado del plan.
-- Hash Match (Inner Join) relaciona las tablas.
-- Compute Scalar realiza las conversiones de datos.
-- Sort ordena los resultados.
-- Se obtuvieron 32 filas en aproximadamente 0.176 s.


USE covidHistorico;
GO

-- 2) Obtener los cinco estados con mayor cantidad
-- de casos positivos por laboratorio y su promedio de edad.

SELECT TOP 5
    E.entidad AS Estado,
    COUNT(*) AS Total_Casos,
    AVG(CAST(D.EDAD AS FLOAT)) AS Promedio_Edad
FROM dbo.datoscovid AS D
INNER JOIN dbo.cat_entidades AS E
    ON TRY_CONVERT(INT, D.ENTIDAD_RES) =
       TRY_CONVERT(INT, E.clave)
WHERE D.RESULTADO_LAB = 1
GROUP BY E.entidad
ORDER BY Total_Casos DESC;

-- ANALISIS DEL PLAN DE EJECUCION:
-- Hash Match agrupa los registros por entidad
-- con un costo estimado del 5%.
-- Hash Match (Inner Join) relaciona las tablas.
-- Stream Aggregate realiza la agrupacion final.
-- Compute Scalar realiza conversiones y calculos.
-- Sort (Top N Sort) ordena y selecciona los 5 estados.
-- Se obtuvieron 5 filas en aproximadamente 6.135 s.


USE covidHistorico;
GO

-- 3) Obtener los casos positivos y hospitalizados
-- por mes durante el año 2020.

SELECT
    MONTH(TRY_CONVERT(DATE, FECHA_SINTOMAS)) AS Mes,
    COUNT(*) AS Total_Confirmados,
    SUM(CASE
        WHEN TIPO_PACIENTE = 2 THEN 1
        ELSE 0
    END) AS Total_Hospitalizados
FROM dbo.datoscovid
WHERE RESULTADO_LAB = 1
  AND TRY_CONVERT(DATE, FECHA_SINTOMAS) >= '2020-01-01'
  AND TRY_CONVERT(DATE, FECHA_SINTOMAS) < '2021-01-01'
GROUP BY MONTH(TRY_CONVERT(DATE, FECHA_SINTOMAS))
ORDER BY Mes ASC;

-- ANALISIS DEL PLAN DE EJECUCION:
-- Table Scan realiza el recorrido de la tabla datoscovid
-- y representa el 95% del costo estimado.
-- Compute Scalar realiza las conversiones y calculos.
-- Hash Match agrupa los registros por mes
-- con un costo estimado del 5%.
-- Sort ordena los resultados cronologicamente.
-- Se obtuvieron 11 filas en aproximadamente 7.571 s.