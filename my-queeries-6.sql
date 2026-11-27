WITH dati_puliti AS (
    SELECT 
        Categoria,
        REPLACE(Ricavi, '€', '')::DECIMAL(10, 2) AS ricavi_num,
        REPLACE(Costi, '€', '')::DECIMAL(10, 2) AS costi_num
    FROM '8-vendite-negozio.csv'
)
SELECT
Categoria,
SUM(ricavi_num) AS ricavi_totali,
SUM(costi_num) AS costi_totali,
(SUM(ricavi_num) - SUM(costi_num)) AS margine,
ROUND(((SUM(ricavi_num) - SUM(costi_num)) / NULLIF(SUM(ricavi_num), 0)) * 100, 2) AS margine_perc
FROM dati_puliti
GROUP BY Categoria
ORDER BY margine DESC;
