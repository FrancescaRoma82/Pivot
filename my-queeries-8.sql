WITH vendite_pulite AS (
    SELECT
    Regione, 
    Categoria, 
    REPLACE(Importo, '€', '')::INT AS importo_num
    FROM '10-vendite-libreria.csv'
),
tabella_pivot AS (
    PIVOT vendite_pulite
    ON Categoria IN ('Cancelleria', 'Giochi', 'Libri')
    USING SUM (importo_num)
    GROUP BY Regione
)
SELECT 
COALESCE(Regione, 'Totale complessivo') AS Regione,
SUM(Cancelleria) AS Cancelleria,
SUM(Giochi) AS Giochi,
SUM(Libri) AS Libri,
SUM(Cancelleria + Giochi + Libri) AS "Totale Complessivo"
FROM tabella_pivot
GROUP BY ROLLUP (Regione)
ORDER BY GROUPING(Regione), Regione;
