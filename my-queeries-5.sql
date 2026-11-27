SELECT
DATE_TRUNC('month', Data)::date AS Mese,
SUM(
    CAST(
        TRIM(
            REPLACE(REPLACE(Incasso,'€' , ''),',' , '.')
    )
    AS DECIMAL (10, 2)
    )
    ) AS Somma_Incassi
FROM '7-incasso-bar.csv'
GROUP BY Mese
ORDER BY Somma_Incassi DESC;
