SELECT 
    "Attività preferita",
    COUNT(*) AS num_studenti,
    ROUND((COUNT(*) * 100.0) / SUM(COUNT(*)) OVER (), 2) AS quota_perc
FROM '9-quota-studenti.csv'
GROUP BY "Attività preferita"
ORDER BY num_studenti DESC;