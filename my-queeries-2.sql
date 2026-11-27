
SELECT
Categoria,
SUM(
    CAST(
        TRIM(
            REPLACE(REPLACE(Importo, '€', ''), ',', '.')
        )
        AS DECIMAL (10, 2)
    )
 ) AS Somma_Importi
FROM '4-tabella-gita.csv'
GROUP BY Categoria
ORDER BY Categoria;

SELECT 
Categoria,
COUNT(
    CAST(
        TRIM(
            REPLACE(REPLACE(Importo, '€', ''), ',', '.')
        )
        AS DECIMAL (10, 2)
    )
) AS Conta_Importi
FROM '4-tabella-gita.csv'
GROUP BY Categoria
ORDER BY Conta_Importi DESC;

SELECT
Categoria,
AVG(
    CAST(
        TRIM(
            REPLACE(REPLACE(Importo,'€', ''), ',','.')
        )
        AS DECIMAL (10, 2)
    )
) AS Media_Importi
FROM '4-tabella-gita.csv'
GROUP BY Categoria
ORDER BY Media_Importi DESC;

SELECT
Categoria,
MAX(
    CAST(
        TRIM(
            REPLACE(REPLACE(Importo,'€', ''), ',','.')
        )
        AS DECIMAL (10, 2)
    )
) AS Massimo_Importo
FROM '4-tabella-gita.csv'
GROUP BY Categoria
ORDER BY Massimo_Importo DESC;